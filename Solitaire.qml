pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "logic/GameLogic.js" as Logic
import "logic/UndoStack.js" as Undo
import "components"

ApplicationWindow {
    id: root
    title: "Solitaire"
    width:  900
    height: 650
    minimumWidth:  480
    minimumHeight: 360
    visible: true

    // ── Layout constants ─────────────────────────────────────────────────
    readonly property real cardWidth:      Math.min(width  / 9.5, height / 6.8)
    readonly property real cardHeight:     cardWidth * 1.4
    readonly property real pileSpacing:    cardWidth * 0.15
    readonly property real faceDownOffset: cardHeight * 0.22
    readonly property real faceUpOffset:   cardHeight * 0.33

    // ── Settings ──────────────────────────────────────────────────────────
    property int    drawMode:      1        // 1 or 3
    property bool   soundEnabled:  true
    property string cardBackStyle: "blue"   // "blue" | "red" | "green" | "purple"

    // ── Game state (refreshed after every move) ──────────────────────────
    property var stockCards:  []
    property var wasteCards:  []
    property var foundCards0: []
    property var foundCards1: []
    property var foundCards2: []
    property var foundCards3: []
    property var tabCards0:   []
    property var tabCards1:   []
    property var tabCards2:   []
    property var tabCards3:   []
    property var tabCards4:   []
    property var tabCards5:   []
    property var tabCards6:   []
    property int score:       0
    property bool canUndo:    false
    property bool gameWon:    false

    function tabCards(i) {
        switch(i) {
            case 0: return root.tabCards0; case 1: return root.tabCards1
            case 2: return root.tabCards2; case 3: return root.tabCards3
            case 4: return root.tabCards4; case 5: return root.tabCards5
            default: return root.tabCards6
        }
    }
    function foundCards(i) {
        switch(i) {
            case 0: return root.foundCards0; case 1: return root.foundCards1
            case 2: return root.foundCards2; default: return root.foundCards3
        }
    }

    function refreshGameState() {
        root.stockCards  = Logic.state.stock.slice()
        root.wasteCards  = Logic.state.waste.slice()
        root.foundCards0 = Logic.state.foundations[0].slice()
        root.foundCards1 = Logic.state.foundations[1].slice()
        root.foundCards2 = Logic.state.foundations[2].slice()
        root.foundCards3 = Logic.state.foundations[3].slice()
        root.tabCards0   = Logic.state.tableau[0].slice()
        root.tabCards1   = Logic.state.tableau[1].slice()
        root.tabCards2   = Logic.state.tableau[2].slice()
        root.tabCards3   = Logic.state.tableau[3].slice()
        root.tabCards4   = Logic.state.tableau[4].slice()
        root.tabCards5   = Logic.state.tableau[5].slice()
        root.tabCards6   = Logic.state.tableau[6].slice()
        root.score   = Logic.state.score
        root.canUndo = Undo.canUndo()
        root.gameWon = Logic.checkWin()
        if (root.gameWon) {
            sounds.playWin()
            winAnim.startAnimation()
        }
    }

    function startNewGame() {
        winAnim.stopAnimation()
        Undo.clear()
        Logic.drawCount = root.drawMode
        Logic.newGame()
        refreshGameState()
    }

    function undoMove() {
        let snap = Undo.pop()
        if (snap) {
            Logic.applySnapshot(snap)
            refreshGameState()
        }
    }

    // ── Drop dispatcher ──────────────────────────────────────────────────
    function handleDrop(fromPileId, fromCardIndex, toPileId, toPileIndex) {
        Undo.push(Logic.getSnapshot())
        let result = null

        if (fromPileId === "waste") {
            if (toPileId === "tableau")
                result = Logic.moveWasteToTableau(toPileIndex)
            else if (toPileId === "foundation")
                result = Logic.moveWasteToFoundation(toPileIndex)
        } else if (fromPileId.indexOf("tableau") === 0) {
            let fromCol = parseInt(fromPileId.substring(7))
            if (toPileId === "tableau")
                result = Logic.moveTableauToTableau(fromCol, fromCardIndex, toPileIndex)
            else if (toPileId === "foundation")
                result = Logic.moveTableauToFoundation(fromCol, toPileIndex)
        } else if (fromPileId.indexOf("foundation") === 0) {
            let foundIdx = parseInt(fromPileId.substring(10))
            if (toPileId === "tableau")
                result = Logic.moveFoundationToTableau(foundIdx, toPileIndex)
        }

        if (!result || !result.ok) {
            Undo.pop()
            return false
        }
        if (result.cardFlipped) sounds.playCardFlip()
        else                    sounds.playCardPlace()
        refreshGameState()
        if (Logic.allFaceUp()) Qt.callLater(root.runAutoComplete)
        return true
    }

    // ── Auto-complete ────────────────────────────────────────────────────
    function runAutoComplete() {
        let snapshots = Logic.autoComplete()
        autoCompleteTimer.snapshots = snapshots
        autoCompleteTimer.idx = 0
        if (snapshots.length > 0) autoCompleteTimer.start()
    }

    Timer {
        id: autoCompleteTimer
        interval: 140; repeat: true
        property var snapshots: []
        property int idx: 0
        onTriggered: {
            if (idx >= snapshots.length) { stop(); return }
            Logic.applySnapshot(snapshots[idx])
            root.refreshGameState()
            sounds.playCardPlace()
            idx++
        }
    }

    // ── Double-click: auto-move to foundation ────────────────────────────
    function autoMoveToFoundation(fromPileId, fromCardIndex) {
        Undo.push(Logic.getSnapshot())
        let result = null
        if (fromPileId === "waste") {
            result = Logic.moveWasteToFoundation(-1)
        } else if (fromPileId.indexOf("tableau") === 0) {
            let fromCol = parseInt(fromPileId.substring(7))
            result = Logic.moveTableauToFoundation(fromCol, -1)
        }
        if (!result || !result.ok) { Undo.pop(); return }
        sounds.playCardPlace()
        refreshGameState()
        if (Logic.allFaceUp()) Qt.callLater(root.runAutoComplete)
    }

    // ── Score timer ───────────────────────────────────────────────────────
    Timer {
        id: scoreTimer
        interval: 1000; repeat: true
        running: !root.gameWon
        onTriggered: {
            Logic.tickSecond()
            root.score = Logic.state.score
            timerLabel.secs = Logic.state.elapsedSeconds
        }
    }

    Component.onCompleted: startNewGame()

    // ── Toolbar ───────────────────────────────────────────────────────────
    header: ToolBar {
        background: Rectangle { color: "#1a5c1a" }
        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 8; anchors.rightMargin: 8

            Button {
                id: gameMenuBtn
                text: "Game"
                flat: true
                onClicked: gameMenu.open()
                Menu {
                    id: gameMenu
                    MenuItem { text: "New Game"; onTriggered: root.startNewGame() }
                    MenuSeparator {}
                    MenuItem {
                        text: "Draw 1"
                        checkable: true
                        checked: root.drawMode === 1
                        onTriggered: { if (root.drawMode !== 1) { root.drawMode = 1; root.startNewGame() } }
                    }
                    MenuItem {
                        text: "Draw 3"
                        checkable: true
                        checked: root.drawMode === 3
                        onTriggered: { if (root.drawMode !== 3) { root.drawMode = 3; root.startNewGame() } }
                    }
                    MenuSeparator {}
                    MenuItem { text: "Undo"; enabled: root.canUndo; onTriggered: root.undoMove() }
                    MenuSeparator {}
                    MenuSeparator {}
                    Menu {
                        title: "Card Back"
                        MenuItem {
                            text: "Blue";   checkable: true
                            checked: root.cardBackStyle === "blue"
                            onTriggered: root.cardBackStyle = "blue"
                        }
                        MenuItem {
                            text: "Red";    checkable: true
                            checked: root.cardBackStyle === "red"
                            onTriggered: root.cardBackStyle = "red"
                        }
                        MenuItem {
                            text: "Green";  checkable: true
                            checked: root.cardBackStyle === "green"
                            onTriggered: root.cardBackStyle = "green"
                        }
                        MenuItem {
                            text: "Purple"; checkable: true
                            checked: root.cardBackStyle === "purple"
                            onTriggered: root.cardBackStyle = "purple"
                        }
                    }
                    MenuSeparator {}
                    MenuItem { text: "Quit"; onTriggered: Qt.quit() }
                }
            }

            Button {
                text: "Undo"
                flat: true
                enabled: root.canUndo
                onClicked: root.undoMove()
            }

            Button {
                text: root.soundEnabled ? "🔊" : "🔇"
                flat: true
                onClicked: root.soundEnabled = !root.soundEnabled
                font.pixelSize: 16
                ToolTip.visible: hovered
                ToolTip.text: root.soundEnabled ? "Sound on (click to mute)" : "Sound off (click to unmute)"
            }

            Item { Layout.fillWidth: true }

            Text {
                text: (root.drawMode === 3 ? "Draw 3 · " : "") + "Score: " + root.score
                color: "white"; font.pixelSize: 14
            }

            Text {
                id: timerLabel
                color: "#aaffaa"; font.pixelSize: 14
                property int secs: 0
                text: {
                    let m = Math.floor(secs / 60)
                    let s = secs % 60
                    return (m < 10 ? "0" : "") + m + ":" + (s < 10 ? "0" : "") + s
                }
            }

            Item { implicitWidth: 8 }
        }
    }

    background: Rectangle { color: "#035E02" }

    // ── Game area ─────────────────────────────────────────────────────────
    Item {
        id: gameArea
        anchors.fill: parent
        anchors.margins: root.pileSpacing

        Item {
            id: theDragLayer
            anchors.fill: parent
            z: 100
        }

        // ── Top row ──────────────────────────────────────────────────────
        Row {
            id: topRow
            spacing: root.pileSpacing
            x: 0; y: 0
            height: root.cardHeight

            StockPile {
                cards:      root.stockCards
                cardWidth:  root.cardWidth
                cardHeight: root.cardHeight
                backStyle:  root.cardBackStyle
                onClicked: {
                    Undo.push(Logic.getSnapshot())
                    let r = Logic.clickStock()
                    if (r.ok) {
                        sounds.playCardFlip()
                        root.refreshGameState()
                    } else {
                        Undo.pop()
                    }
                }
            }

            WastePile {
                id: wastePile
                cards:      root.wasteCards
                cardWidth:  root.cardWidth
                cardHeight: root.cardHeight
                dragLayer:  theDragLayer
                drawMode:   root.drawMode
                onDoubleClicked: {
                    root.autoMoveToFoundation("waste", root.wasteCards.length - 1)
                }
            }

            // Spacer shrinks to compensate when waste pile fans wider in draw-3
            Item {
                width:  Math.max(root.cardWidth * 0.25, root.cardWidth * 2 - wastePile.width)
                height: root.cardHeight
            }

            Repeater {
                model: [0, 1, 2, 3]
                FoundationPile {
                    required property int modelData
                    pileIndex:   modelData
                    cards:       root.foundCards(modelData)
                    cardWidth:   root.cardWidth
                    cardHeight:  root.cardHeight
                    dragLayer:   theDragLayer
                    dropHandler: function(fromPileId, fromCardIndex, toFoundIdx) {
                        return root.handleDrop(fromPileId, fromCardIndex, "foundation", toFoundIdx)
                    }
                }
            }
        }

        // ── Tableau ───────────────────────────────────────────────────────
        Row {
            id: tableauRow
            spacing: root.pileSpacing
            x: 0
            anchors.top: topRow.bottom
            anchors.topMargin: root.pileSpacing * 2

            Repeater {
                model: [0, 1, 2, 3, 4, 5, 6]
                TableauPile {
                    required property int modelData
                    pileIndex:      modelData
                    cards:          root.tabCards(modelData)
                    cardWidth:      root.cardWidth
                    cardHeight:     root.cardHeight
                    faceDownOffset: root.faceDownOffset
                    faceUpOffset:   root.faceUpOffset
                    dragLayer:      theDragLayer
                    maxHeight:      gameArea.height - topRow.height - root.pileSpacing * 3
                    backStyle:      root.cardBackStyle
                    dropHandler: function(fromPileId, fromCardIndex, toPileIndex) {
                        return root.handleDrop(fromPileId, fromCardIndex, "tableau", toPileIndex)
                    }
                    onDoubleClickedCard: function(cardIndex) {
                        root.autoMoveToFoundation("tableau" + modelData, cardIndex)
                    }
                }
            }
        }
    }

    // ── Win animation ─────────────────────────────────────────────────────
    WinAnimation {
        id: winAnim
        anchors.fill: gameArea
        cardWidth:  root.cardWidth
        cardHeight: root.cardHeight
        onDismissed: root.startNewGame()
    }

    Sounds {
        id: sounds
        soundEnabled: root.soundEnabled
    }
}
