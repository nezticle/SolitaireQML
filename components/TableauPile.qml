pragma ComponentBehavior: Bound
import QtQuick

// One tableau column. Renders a fan of face-down then face-up cards.
Item {
    id: root

    required property int    pileIndex
    required property var    cards
    required property real   cardWidth
    required property real   cardHeight
    required property real   faceDownOffset
    required property real   faceUpOffset
    required property Item   dragLayer
    required property real   maxHeight
    required property string backStyle
    // handleDrop(fromPileId, fromCardIndex, toPileIndex) → bool
    required property var    dropHandler

    signal doubleClickedCard(int cardIndex)

    width: cardWidth

    readonly property int faceDownCount: {
        let n = 0
        for (let i = 0; i < root.cards.length; i++) { if (!root.cards[i].faceUp) n++ }
        return n
    }
    readonly property int faceUpCount: root.cards.length - root.faceDownCount

    readonly property real effectiveFaceUpOffset: {
        if (root.faceUpCount <= 1) return root.faceUpOffset
        let available = root.maxHeight - root.faceDownCount * root.faceDownOffset - root.cardHeight
        return Math.max(root.cardHeight * 0.15,
                        Math.min(root.faceUpOffset, available / (root.faceUpCount - 1)))
    }

    height: {
        if (root.cards.length === 0) return root.cardHeight
        let fd = root.faceDownCount * root.faceDownOffset
        let fu = root.faceUpCount   * root.effectiveFaceUpOffset
        return Math.max(root.cardHeight, fd + fu + root.cardHeight)
    }

    Rectangle {
        visible: root.cards.length === 0
        width:  root.cardWidth
        height: root.cardHeight
        radius: root.cardWidth * 0.05
        color: "transparent"
        border.color: outerDrop.containsDrag ? "#FFD700" : "#22AA22"
        border.width: 2
    }

    property int draggingFromIndex: -1

    Repeater {
        model: root.cards.length

        delegate: Item {
            id: cardDelegate
            required property int index

            readonly property real cardY: {
                let fd = 0, fu = 0
                for (let i = 0; i < cardDelegate.index; i++) {
                    if (root.cards[i].faceUp) fu++; else fd++
                }
                return fd * root.faceDownOffset + fu * root.effectiveFaceUpOffset
            }

            x: 0; y: cardY; z: cardDelegate.index
            width:  root.cardWidth
            height: root.cardHeight

            opacity: (root.draggingFromIndex >= 0
                      && cardDelegate.index >= root.draggingFromIndex) ? 0.3 : 1.0

            Card {
                id: theCard
                width:     root.cardWidth
                height:    root.cardHeight
                suit:      root.cards[cardDelegate.index].suit
                rank:      root.cards[cardDelegate.index].rank
                faceUp:    root.cards[cardDelegate.index].faceUp
                backStyle: root.backStyle
                cardWidth: root.cardWidth
                cardHeight: root.cardHeight
            }

            MouseArea {
                id: cardMa
                anchors.fill: parent
                enabled: root.cards[cardDelegate.index].faceUp
                propagateComposedEvents: false

                property var  currentProxy: null
                property real origX: 0
                property real origY: 0

                onDoubleClicked: {
                    // The second press of a double-click already created a proxy.
                    // Destroy it now — the delegate will be gone after refreshGameState()
                    // so onReleased will never fire to clean it up.
                    if (cardMa.currentProxy) {
                        cardMa.currentProxy.Drag.active = false
                        cardMa.currentProxy.destroy()
                        cardMa.currentProxy = null
                    }
                    root.draggingFromIndex = -1
                    root.doubleClickedCard(cardDelegate.index)
                }

                onPressed: function(mouse) {
                    let groupCards = root.cards.slice(cardDelegate.index)
                    let pos = cardDelegate.mapToItem(root.dragLayer, 0, 0)
                    let proxy = dragProxyComp.createObject(root.dragLayer, {
                        "cards": groupCards,
                        "cardWidth": root.cardWidth,
                        "cardHeight": root.cardHeight,
                        "fanOffset": root.effectiveFaceUpOffset,
                        "sourcePileId": "tableau" + root.pileIndex,
                        "sourceCardIndex": cardDelegate.index
                    })
                    proxy.x = pos.x
                    proxy.y = pos.y
                    cardMa.origX = pos.x
                    cardMa.origY = pos.y
                    proxy.Drag.active = true
                    cardMa.currentProxy = proxy
                    root.draggingFromIndex = cardDelegate.index
                    mouse.accepted = true
                }

                onPositionChanged: function(mouse) {
                    if (cardMa.currentProxy) {
                        let pos = cardDelegate.mapToItem(root.dragLayer, mouse.x, mouse.y)
                        cardMa.currentProxy.x = pos.x - root.cardWidth  / 2
                        cardMa.currentProxy.y = pos.y - root.cardHeight / 2
                    }
                }

                onReleased: function(mouse) {
                    if (!cardMa.currentProxy) return
                    let result = cardMa.currentProxy.Drag.drop()
                    root.draggingFromIndex = -1
                    if (result !== Qt.MoveAction) {
                        let p = cardMa.currentProxy
                        p.snapBack(cardMa.origX, cardMa.origY)
                        p.snapDone.connect(function() { p.destroy() })
                    } else {
                        cardMa.currentProxy.destroy()
                    }
                    cardMa.currentProxy = null
                }
            }
        }
    }

    DropArea {
        id: outerDrop
        anchors.fill: parent
        width: root.cardWidth
        height: Math.max(root.height, root.cardHeight)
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
