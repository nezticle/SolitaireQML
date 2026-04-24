pragma ComponentBehavior: Bound
import QtQuick

// Face-up discard pile. Shows 1 card (draw-1) or up to 3 fanned cards (draw-3).
Item {
    id: root

    required property var  cards
    required property real cardWidth
    required property real cardHeight
    required property Item dragLayer
    required property int  drawMode    // 1 or 3

    signal doubleClicked()

    readonly property real fanOffset: cardWidth * 0.22
    readonly property int  visibleCount: {
        if (cards.length === 0) return 0
        if (drawMode === 1) return 1
        return Math.min(3, cards.length)
    }

    width:  visibleCount > 1 ? cardWidth + (visibleCount - 1) * fanOffset : cardWidth
    height: cardHeight

    readonly property var topCard: cards.length > 0 ? cards[cards.length - 1] : null

    // ── Empty placeholder ────────────────────────────────────────────────
    Rectangle {
        visible: root.topCard === null
        width:  root.cardWidth
        height: root.cardHeight
        radius: root.cardWidth * 0.05
        color: "transparent"
        border.color: "#22AA22"
        border.width: 2
    }

    // ── Fanned cards (non-top, non-draggable) ────────────────────────────
    Repeater {
        model: root.visibleCount > 1 ? root.visibleCount - 1 : 0
        delegate: Item {
            id: fanDelegate
            required property int index
            readonly property int cardIdx: root.cards.length - root.visibleCount + fanDelegate.index
            x: fanDelegate.index * root.fanOffset
            y: 0
            z: fanDelegate.index
            width:  root.cardWidth
            height: root.cardHeight
            Card {
                suit:      root.cards[fanDelegate.cardIdx] ? root.cards[fanDelegate.cardIdx].suit : "S"
                rank:      root.cards[fanDelegate.cardIdx] ? root.cards[fanDelegate.cardIdx].rank : 1
                faceUp:    true
                cardWidth: root.cardWidth
                cardHeight: root.cardHeight
            }
        }
    }

    // ── Top (playable) card ──────────────────────────────────────────────
    Card {
        id: topCardVisual
        x: (root.visibleCount - 1) * root.fanOffset
        y: 0
        z: root.visibleCount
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

    // ── Drop area (waste can receive drops? No — but keep for highlight) ─
    DropArea { id: dropArea; x: topCardVisual.x; y: 0; width: root.cardWidth; height: root.cardHeight; keys: ["card"] }

    // ── Drag / double-click on top card ──────────────────────────────────
    MouseArea {
        id: ma
        x: (root.visibleCount - 1) * root.fanOffset
        y: 0
        width:  root.cardWidth
        height: root.cardHeight
        enabled: root.topCard !== null

        property var  currentProxy: null
        property real origX: 0
        property real origY: 0

        onDoubleClicked: {
            if (ma.currentProxy) {
                ma.currentProxy.Drag.active = false
                ma.currentProxy.destroy()
                ma.currentProxy = null
            }
            topCardVisual.dragging = false
            root.doubleClicked()
        }

        onPressed: function(mouse) {
            if (!root.topCard) return
            let proxy = dragProxyComponent.createObject(root.dragLayer, {
                "cards": [root.topCard],
                "cardWidth": root.cardWidth,
                "cardHeight": root.cardHeight,
                "fanOffset": 0,
                "sourcePileId": "waste",
                "sourceCardIndex": root.cards.length - 1
            })
            let pos = root.mapToItem(root.dragLayer, topCardVisual.x, 0)
            proxy.x = pos.x
            proxy.y = pos.y
            ma.origX = pos.x
            ma.origY = pos.y
            proxy.Drag.active = true
            ma.currentProxy = proxy
            topCardVisual.dragging = true
        }

        onPositionChanged: function(mouse) {
            if (ma.currentProxy) {
                let pos = root.mapToItem(root.dragLayer, topCardVisual.x + mouse.x, mouse.y)
                ma.currentProxy.x = pos.x - root.cardWidth  / 2
                ma.currentProxy.y = pos.y - root.cardHeight / 2
            }
        }

        onReleased: function(mouse) {
            if (!ma.currentProxy) return
            topCardVisual.dragging = false
            let result = ma.currentProxy.Drag.drop()
            if (result !== Qt.MoveAction) {
                let p = ma.currentProxy
                p.snapBack(ma.origX, ma.origY)
                p.snapDone.connect(function() { p.destroy() })
            } else {
                ma.currentProxy.destroy()
            }
            ma.currentProxy = null
        }
    }

    Component {
        id: dragProxyComponent
        DragProxy {}
    }
}
