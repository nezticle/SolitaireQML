import QtQuick

// Card back face with selectable color style.
Item {
    id: root

    property string backStyle: "blue"   // "blue" | "red" | "green" | "purple"

    readonly property color mainColor: ({
        "blue":   "#0D47A1",
        "red":    "#B71C1C",
        "green":  "#1B5E20",
        "purple": "#4A148C"
    })[backStyle] ?? "#0D47A1"

    Rectangle {
        id: bg
        anchors.fill: parent
        radius: root.width * 0.07
        color: root.mainColor
        border.color: "white"
        border.width: Math.max(1, root.width * 0.028)

        // Crosshatch pattern (drawn inside the border)
        Canvas {
            id: patCanvas
            anchors.fill: parent
            anchors.margins: bg.border.width

            onWidthChanged:  requestPaint()
            onHeightChanged: requestPaint()

            onPaint: {
                var ctx = getContext("2d")
                ctx.clearRect(0, 0, width, height)
                var step = Math.max(5, root.width * 0.13)
                ctx.strokeStyle = Qt.rgba(1, 1, 1, 0.18)
                ctx.lineWidth = 0.9
                // Two sets of diagonal lines form a diamond lattice
                for (var i = -height; i < width + height; i += step) {
                    ctx.beginPath(); ctx.moveTo(i, 0);      ctx.lineTo(i + height, height); ctx.stroke()
                    ctx.beginPath(); ctx.moveTo(i + height, 0); ctx.lineTo(i, height);      ctx.stroke()
                }
            }
        }

        // Inner border rectangle
        Rectangle {
            anchors.fill: parent
            anchors.margins: root.width * 0.07
            color: "transparent"
            radius: root.width * 0.04
            border.color: Qt.rgba(1, 1, 1, 0.38)
            border.width: 1
        }
    }
}
