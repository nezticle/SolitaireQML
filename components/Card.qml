import QtQuick

// Single playing card with flip animation.
Item {
    id: root

    required property string suit
    required property int    rank
    required property bool   faceUp
    required property real   cardWidth
    required property real   cardHeight

    property bool highlighted: false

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
    Rectangle {
        width:  root.cardWidth
        height: root.cardHeight
        radius: root.cardWidth * 0.05
        color: "white"
        border.color: root.highlighted ? "#FFD700" : "#AAAAAA"
        border.width: root.highlighted ? 2 : 1
        clip: true
        visible: root.flipAngle <= 90 || root.flipAngle >= 270

        Image {
            anchors.fill: parent
            anchors.margins: 2
            source: Qt.resolvedUrl("../cards/" + root.cardId + ".svg")
            fillMode: Image.PreserveAspectFit
            sourceSize.width:  root.cardWidth  * 2
            sourceSize.height: root.cardHeight * 2
            smooth: true
            asynchronous: true
        }

        transform: Rotation {
            origin.x: root.cardWidth  / 2
            origin.y: root.cardHeight / 2
            axis { x: 0; y: 1; z: 0 }
            angle: root.flipAngle
        }
    }

    // ── Back face ─────────────────────────────────────────────────────────
    Rectangle {
        width:  root.cardWidth
        height: root.cardHeight
        radius: root.cardWidth * 0.05
        color: "white"
        border.color: "#AAAAAA"
        border.width: 1
        clip: true
        visible: root.flipAngle > 90 && root.flipAngle < 270

        Image {
            anchors.fill: parent
            anchors.margins: 2
            source: Qt.resolvedUrl("../cards/back.svg")
            fillMode: Image.PreserveAspectFit
            sourceSize.width:  root.cardWidth  * 2
            sourceSize.height: root.cardHeight * 2
            smooth: true
            asynchronous: true
        }

        // Counter-rotate so the back image renders un-mirrored
        transform: Rotation {
            origin.x: root.cardWidth  / 2
            origin.y: root.cardHeight / 2
            axis { x: 0; y: 1; z: 0 }
            angle: root.flipAngle - 180
        }
    }
}
