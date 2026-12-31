import QtQuick
import QtQuick.Shapes

Item {
    id: dial

    property real value: 24
    property real from: 16
    property real to: 30
    property int thickness: 12
    property int fontSize: 60
    property color ringColor: Theme.colorAccent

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
    implicitHeight: implicitWidth

    Shape {
        anchors.fill: parent
        preferredRendererType: Shape.CurveRenderer

        ShapePath {                                //gray full ring
            strokeColor: Theme.colorDivider
            strokeWidth: dial.thickness
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            PathAngleArc {
                centerX: dial.width / 2
                centerY: dial.width / 2
                radiusX: dial.width / 2 - dial.thickness
                radiusY: dial.width / 2 - dial.thickness
                startAngle: 135
                sweepAngle: 270
            }
        }

        ShapePath {                                //colored part
            strokeColor: dial.ringColor
            strokeWidth: dial.thickness
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            PathAngleArc {
                centerX: dial.width / 2
                centerY: dial.width / 2
                radiusX: dial.width / 2 - dial.thickness
                radiusY: dial.width / 2 - dial.thickness
                startAngle: 135
                sweepAngle: dial.sweep
            }
        }
    }

    Text {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -10
        text: dial.value + "°"
        color: Theme.colorText
        font.pixelSize: dial.fontSize
        font.bold: true
    }
}