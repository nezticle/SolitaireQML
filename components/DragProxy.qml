pragma ComponentBehavior: Bound
import QtQuick

// Drag proxy: visual copy of cards being dragged, lives in dragLayer.
Item {
    id: root

    required property var  cards
    required property real cardWidth
    required property real cardHeight
    required property real fanOffset

    property string sourcePileId: ""
    property int    sourceCardIndex: 0

    signal snapDone()

    width:  root.cardWidth
    height: root.cardHeight + Math.max(0, root.cards.length - 1) * root.fanOffset

    Drag.keys:      ["card"]
    Drag.hotSpot.x: root.cardWidth  / 2
    Drag.hotSpot.y: root.cardHeight / 2

    Repeater {
        model: root.cards.length
        delegate: Card {
            id: proxyCard
            required property int index
            x: 0
            y: proxyCard.index * root.fanOffset
            z: proxyCard.index
            suit:       root.cards[proxyCard.index].suit
            rank:       root.cards[proxyCard.index].rank
            faceUp:     true
            cardWidth:  root.cardWidth
            cardHeight: root.cardHeight
        }
    }

    function snapBack(origX, origY) {
        snapAnim.fromX = root.x
        snapAnim.fromY = root.y
        snapAnim.toX   = origX
        snapAnim.toY   = origY
        snapAnim.start()
    }

    SequentialAnimation {
        id: snapAnim
        property real fromX: 0; property real fromY: 0
        property real toX:   0; property real toY:   0

        ParallelAnimation {
            NumberAnimation {
                target: root; property: "x"
                from: snapAnim.fromX; to: snapAnim.toX
                duration: 180; easing.type: Easing.OutCubic
            }
            NumberAnimation {
                target: root; property: "y"
                from: snapAnim.fromY; to: snapAnim.toY
                duration: 180; easing.type: Easing.OutCubic
            }
        }
        ScriptAction { script: root.snapDone() }
    }
}
