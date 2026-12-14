import QtQuick
import QtQuick.Layouts
import SmartHome

Rectangle {
    id: stat
    property string label            // small text on top, e.g. "Humidity"
    property string value            // big text, e.g. "45%"
    property color valueColor: Theme.text

    implicitHeight: 64
    radius: Theme.radiusSmall
    color: Theme.surfaceHigh

    Column {
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.leftMargin: 14
        spacing: 2

        Text {
            text: stat.label
            color: Theme.textMuted
            font.pixelSize: Theme.fontSmall
        }
        Text {
            text: stat.value
            color: stat.valueColor
            font.pixelSize: Theme.fontTitle
            font.bold: true
        }
    }
}
