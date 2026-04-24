import QtQuick

// Classic bouncing-card win animation. Call startAnimation() when the game is won.
// Click anywhere on the overlay to dismiss.
Item {
    id: root

    required property real cardWidth
    required property real cardHeight

    signal dismissed()

    visible: false
    z: 200

    property var flyingCards: []
    property var flyingAnims: []

    function startAnimation() {
        root.visible = true
        flyingCards = []
        flyingAnims = []
        var suits = ["C","D","H","S"]
        var delay = 0
        for (var rank = 1; rank <= 13; rank++) {
            for (var si = 0; si < 4; si++) {
                _launchCard(rank, suits[si], delay)
                delay += 45
            }
        }
    }

    function stopAnimation() {
        // Stop all animations before destroying anything they reference
        for (var j = 0; j < flyingAnims.length; j++) {
            if (flyingAnims[j]) flyingAnims[j].stop()
        }
        for (var i = 0; i < flyingCards.length; i++) {
            if (flyingCards[i]) flyingCards[i].destroy()
        }
        for (var k = 0; k < flyingAnims.length; k++) {
            if (flyingAnims[k]) flyingAnims[k].destroy()
        }
        flyingCards = []
        flyingAnims = []
        root.visible = false
    }

    function _launchCard(rank, suit, delayMs) {
        var startX = Math.random() * Math.max(1, root.width - root.cardWidth)
        var card = cardComp.createObject(root, {
            "suit": suit,
            "rank": rank,
            "faceUp": true,
            "cardWidth": root.cardWidth,
            "cardHeight": root.cardHeight,
            "x": startX,
            "y": -root.cardHeight - Math.random() * root.height * 0.6,
            "z": 201
        })
        flyingCards.push(card)

        var hv = (Math.random() - 0.5) * root.cardWidth * 2.5
        var anim = bounceComp.createObject(root, {
            "cardItem": card,
            "areaWidth":  root.width,
            "areaHeight": root.height,
            "cWidth":  root.cardWidth,
            "cHeight": root.cardHeight,
            "startDelay": delayMs,
            "hVel": hv
        })
        flyingAnims.push(anim)
        anim["start"]()
    }

    MouseArea {
        anchors.fill: parent
        onClicked: {
            root.stopAnimation()
            root.dismissed()
        }
    }

    Component {
        id: cardComp
        Card { }
    }

    Component {
        id: bounceComp
        SequentialAnimation {
            id: self
            property Item cardItem
            property real areaWidth:  800
            property real areaHeight: 600
            property real cWidth:  56
            property real cHeight: 80
            property int  startDelay: 0
            property real hVel: 0

            // Randomise bounce heights once at creation
            readonly property real bounceH1: areaHeight * (0.38 + Math.random() * 0.18)
            readonly property real bounceH2: bounceH1 * (0.55 + Math.random() * 0.1)
            readonly property real bounceH3: bounceH2 * (0.55 + Math.random() * 0.1)

            readonly property real fallDuration: Math.round(400 + Math.random() * 250)

            PauseAnimation { duration: self.startDelay }

            // Fall to floor
            NumberAnimation {
                target: self.cardItem; property: "y"
                to: self.areaHeight - self.cHeight
                duration: self.fallDuration
                easing.type: Easing.InQuad
            }
            // Bounce 1 up
            ParallelAnimation {
                NumberAnimation {
                    target: self.cardItem; property: "y"
                    to: self.areaHeight - self.bounceH1 - self.cHeight
                    duration: Math.round(self.bounceH1 / self.areaHeight * 480)
                    easing.type: Easing.OutQuad
                }
                NumberAnimation {
                    target: self.cardItem; property: "x"
                    to: self.cardItem ? Math.min(Math.max(0, self.cardItem.x + self.hVel),
                                                 self.areaWidth - self.cWidth) : 0
                    duration: Math.round(self.bounceH1 / self.areaHeight * 480)
                    easing.type: Easing.Linear
                }
            }
            // Bounce 1 down
            NumberAnimation {
                target: self.cardItem; property: "y"
                to: self.areaHeight - self.cHeight
                duration: Math.round(self.bounceH1 / self.areaHeight * 480)
                easing.type: Easing.InQuad
            }
            // Bounce 2 up
            ParallelAnimation {
                NumberAnimation {
                    target: self.cardItem; property: "y"
                    to: self.areaHeight - self.bounceH2 - self.cHeight
                    duration: Math.round(self.bounceH2 / self.areaHeight * 480)
                    easing.type: Easing.OutQuad
                }
                NumberAnimation {
                    target: self.cardItem; property: "x"
                    to: self.cardItem ? Math.min(Math.max(0, self.cardItem.x - self.hVel * 0.5),
                                                 self.areaWidth - self.cWidth) : 0
                    duration: Math.round(self.bounceH2 / self.areaHeight * 480)
                    easing.type: Easing.Linear
                }
            }
            // Bounce 2 down
            NumberAnimation {
                target: self.cardItem; property: "y"
                to: self.areaHeight - self.cHeight
                duration: Math.round(self.bounceH2 / self.areaHeight * 480)
                easing.type: Easing.InQuad
            }
            // Bounce 3 up
            NumberAnimation {
                target: self.cardItem; property: "y"
                to: self.areaHeight - self.bounceH3 - self.cHeight
                duration: Math.round(self.bounceH3 / self.areaHeight * 480)
                easing.type: Easing.OutQuad
            }
            // Infinite gentle bounce at floor level
            SequentialAnimation {
                loops: Animation.Infinite
                NumberAnimation {
                    target: self.cardItem; property: "y"
                    to: self.areaHeight - self.cHeight
                    duration: Math.round(self.bounceH3 / self.areaHeight * 480)
                    easing.type: Easing.InQuad
                }
                NumberAnimation {
                    target: self.cardItem; property: "y"
                    to: self.areaHeight - self.bounceH3 - self.cHeight
                    duration: Math.round(self.bounceH3 / self.areaHeight * 480)
                    easing.type: Easing.OutQuad
                }
            }
        }
    }
}
