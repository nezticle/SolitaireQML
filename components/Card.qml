import QtQuick

// Single playing card with flip animation.
// Front face rendered via hardware-accelerated QML Shape (from shapes/<cardId>.qml).
// Back face rendered by CardBack with selectable color style.
Item {
    id: root

    required property string suit
    required property int    rank
    required property bool   faceUp
    required property real   cardWidth
    required property real   cardHeight

    property bool   highlighted: false
    property string backStyle:   "blue"   // passed through from root window

    width:  cardWidth
    height: cardHeight

    readonly property string rankStr: {
        if (rank === 1)  return "A"
        if (rank === 11) return "J"
        if (rank === 12) return "Q"
        if (rank === 13) return "K"
        return rank.toString()
    }
    readonly property string cardId: rankStr + suit

    // flipAngle: 0 = face-up (front visible), 180 = face-down (back visible)
    property real flipAngle: 0
    property bool _initialized: false

    Component.onCompleted: {
        root.flipAngle = root.faceUp ? 0 : 180
        root._initialized = true
    }

    onFaceUpChanged: {
        if (!root._initialized) return
        flipAnim.from = faceUp ? 180 : 0
        flipAnim.to   = faceUp ? 0   : 180
        flipAnim.restart()
    }

    NumberAnimation {
        id: flipAnim
        target: root
        property: "flipAngle"
        duration: 200
        easing.type: Easing.InOutSine
    }

    // ── Front face ────────────────────────────────────────────────────────
    Item {
        id: frontFace
        width:  root.cardWidth
        height: root.cardHeight
        visible: root.flipAngle <= 90 || root.flipAngle >= 270

        // Hardware-accelerated shape from svgtoqml-converted QML
        Loader {
            id: faceLoader
            source: Qt.resolvedUrl("../shapes/" + root.cardId + ".qml")
            onLoaded: {
                item.width  = Qt.binding(function() { return root.cardWidth  })
                item.height = Qt.binding(function() { return root.cardHeight })
            }
        }

        // Transparent overlay for drop-target highlight
        Rectangle {
            anchors.fill: parent
            color: "transparent"
            radius: root.cardWidth * 0.05
            border.color: root.highlighted ? "#FFD700" : "transparent"
            border.width: root.highlighted ? 2 : 0
        }

        transform: Rotation {
            origin.x: root.cardWidth  / 2
            origin.y: root.cardHeight / 2
            axis { x: 0; y: 1; z: 0 }
            angle: root.flipAngle
        }
    }

    // ── Back face ─────────────────────────────────────────────────────────
    Item {
        id: backFace
        width:  root.cardWidth
        height: root.cardHeight
        visible: root.flipAngle > 90 && root.flipAngle < 270

        CardBack {
            anchors.fill: parent
            backStyle: root.backStyle
        }

        // Counter-rotate so back renders un-mirrored
        transform: Rotation {
            origin.x: root.cardWidth  / 2
            origin.y: root.cardHeight / 2
            axis { x: 0; y: 1; z: 0 }
            angle: root.flipAngle - 180
        }
    }
}
