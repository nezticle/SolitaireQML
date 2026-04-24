import QtQuick

// One of the four foundation piles (top-right). Accepts drops, top card draggable.
Item {
    id: root

    required property int  pileIndex   // 0=C, 1=D, 2=H, 3=S
    required property var  cards
    required property real cardWidth
    required property real cardHeight
    required property Item dragLayer
    // handleDrop(fromPileId, fromCardIndex, pileIndex) → bool
    required property var  dropHandler

    width:  cardWidth
    height: cardHeight

    readonly property string suitSymbol: ["♣", "♦", "♥", "♠"][pileIndex]
    readonly property bool   isRed: pileIndex === 1 || pileIndex === 2
    readonly property var    topCard: cards.length > 0 ? cards[cards.length - 1] : null

    // ── Placeholder ──────────────────────────────────────────────────────
    Rectangle {
        width:  root.cardWidth
        height: root.cardHeight
        radius: root.cardWidth * 0.05
        color: "transparent"
        border.color: dropArea.containsDrag ? "#FFD700" : "#22AA22"
        border.width: dropArea.containsDrag ? 2 : 2

        Text {
            anchors.centerIn: parent
            text: root.suitSymbol
            font.pixelSize: root.cardWidth * 0.5
            color: root.isRed ? "#880000" : "#003300"
            opacity: 0.5
        }
    }

    // ── Top card ─────────────────────────────────────────────────────────
    Card {
        id: topCardVisual
        visible: root.topCard !== null
        suit:      root.topCard ? root.topCard.suit : "S"
        rank:      root.topCard ? root.topCard.rank : 1
        faceUp:    true
        highlighted: dropArea.containsDrag
        cardWidth: root.cardWidth
        cardHeight: root.cardHeight
        property bool dragging: false
        opacity: dragging ? 0.3 : 1.0
    }

    // ── Drag top card back to tableau ────────────────────────────────────
    MouseArea {
        id: ma
        anchors.fill: parent
        enabled: root.topCard !== null
        property DragProxy currentProxy: null
        property real origX: 0; property real origY: 0

        onPressed: function(mouse) {
            if (!root.topCard) return
            var proxy = dragProxyComp.createObject(root.dragLayer, {
                "cards": [root.topCard],
                "cardWidth": root.cardWidth,
                "cardHeight": root.cardHeight,
                "fanOffset": 0,
                "sourcePileId": "foundation" + root.pileIndex,
                "sourceCardIndex": root.cards.length - 1
            })
            var pos = root.mapToItem(root.dragLayer, 0, 0)
            proxy.x = pos.x; proxy.y = pos.y
            origX = pos.x;   origY = pos.y
            proxy.Drag.active = true
            currentProxy = proxy
            topCardVisual.dragging = true
        }

        onPositionChanged: function(mouse) {
            if (currentProxy) {
                var pos = root.mapToItem(root.dragLayer, mouse.x, mouse.y)
                currentProxy.x = pos.x - root.cardWidth / 2
                currentProxy.y = pos.y - root.cardHeight / 2
            }
        }

        onReleased: function(mouse) {
            if (!currentProxy) return
            topCardVisual.dragging = false
            let result = currentProxy.Drag.drop()
            if (result !== Qt.MoveAction) {
                let p = currentProxy
                p.snapBack(origX, origY)
                p.snapDone.connect(function() { p.destroy() })
            } else {
                currentProxy.destroy()
            }
            currentProxy = null
        }
    }

    // ── Accept incoming drops ─────────────────────────────────────────────
    DropArea {
        id: dropArea
        anchors.fill: parent
        keys: ["card"]

        onDropped: function(drop) {
            let ok = root.dropHandler(
                drop.source["sourcePileId"],
                drop.source["sourceCardIndex"],
                root.pileIndex
            )
            if (ok) drop.accept(Qt.MoveAction)
        }
    }

    Component { id: dragProxyComp; DragProxy {} }
}
