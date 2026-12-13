import QtQuick
import QtQuick.Shapes
import SmartHome

Item {
    id: dial

    property real value: 24
    property real current: 25.5
    property real from: 16
    property real to: 30

    property real degreesPerCelsius: 270 / (to - from)

    property real sweep: {
        let t = value;
        if (t < from)
            t = from;
        if (t > to)
            t = to;
        return (t - from) * degreesPerCelsius;
    }
    Behavior on sweep {
        NumberAnimation {
            duration: 300
        }
    }

    implicitWidth: 220
    implicitHeight: 220

    Shape {
        anchors.fill: parent

        ShapePath {                                // pen 1: gray full ring
            strokeColor: Theme.border
            strokeWidth: 14
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            PathAngleArc {
                centerX: 110
                centerY: 110
                radiusX: 96
                radiusY: 96
                startAngle: 135
                sweepAngle: 270
            }
        }

        ShapePath {                                // pen 2: colored part
            strokeColor: Theme.accent
            strokeWidth: 14
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            PathAngleArc {
                centerX: 110
                centerY: 110
                radiusX: 96
                radiusY: 96
                startAngle: 135
                sweepAngle: dial.sweep
            }
        }
    }

    Column {
        anchors.centerIn: parent

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: dial.value.toFixed(1) + "°"
            color: Theme.text
            font.pixelSize: 44
            font.bold: true
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Now " + dial.current.toFixed(1) + "°C"
            color: Theme.textMuted
            font.pixelSize: Theme.fontSmall
        }
    }
}
