import QtQuick

// Face-down draw pile. Click to draw one card (or recycle).
Item {
    id: root

    required property var    cards
    required property real   cardWidth
    required property real   cardHeight
    required property string backStyle

    signal clicked()

    width:  cardWidth
    height: cardHeight

    // ── Empty placeholder with recycle arrows ──────────────────────────
    Rectangle {
        visible: root.cards.length === 0
        width:  root.cardWidth
        height: root.cardHeight
        radius: root.cardWidth * 0.05
        color: "transparent"
        border.color: "#22AA22"
        border.width: 2

        Text {
            anchors.centerIn: parent
            text: "↻"   // ↻
            font.pixelSize: root.cardWidth * 0.55
            color: "#22AA22"
        }
    }

    // ── Top card (face-down) ───────────────────────────────────────────
    Card {
        visible:   root.cards.length > 0
        suit:      root.cards.length > 0 ? root.cards[root.cards.length - 1].suit : "S"
        rank:      root.cards.length > 0 ? root.cards[root.cards.length - 1].rank : 1
        faceUp:    false
        backStyle: root.backStyle
        cardWidth: root.cardWidth
        cardHeight: root.cardHeight
    }

    // Slight stack illusion: show offset card behind when 2+ cards remain
    Rectangle {
        visible: root.cards.length > 1
        x: 2; y: -2
        z: -1
        width:  root.cardWidth
        height: root.cardHeight
        radius: root.cardWidth * 0.05
        color: "white"
        border.color: "#AAAAAA"
        border.width: 1
    }

    Rectangle {
        visible: root.cards.length > 4
        x: 4; y: -4
        z: -2
        width:  root.cardWidth
        height: root.cardHeight
        radius: root.cardWidth * 0.05
        color: "white"
        border.color: "#BBBBBB"
        border.width: 1
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.clicked()
    }
}
