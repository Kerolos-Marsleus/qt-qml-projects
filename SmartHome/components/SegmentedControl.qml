pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import SmartHome

Rectangle {
    id: seg
    property var options: []             // ["Cool", "Heat", "Auto", "Off"]
    property string current              // which one is selected
    signal picked(string value)          // the user chose one

    implicitHeight: 40
    radius: Theme.radiusSmall
    color: Theme.surfaceHigh

    RowLayout {
        anchors.fill: parent
        anchors.margins: 4
        spacing: 4

        Repeater {
            model: seg.options

            delegate: Rectangle {
                id: opt
                required property string modelData
                readonly property bool selected: opt.modelData === seg.current

                Layout.fillWidth: true
                Layout.preferredWidth: 1
                Layout.fillHeight: true
                radius: Theme.radiusSmall - 4
                color: opt.selected ? Theme.accent : "transparent"
                Behavior on color {
                    ColorAnimation {
                        duration: 150
                    }
                }

                Text {
                    anchors.centerIn: parent
                    text: opt.modelData
                    color: opt.selected ? "white" : Theme.textMuted
                    font.pixelSize: Theme.fontSmall
                    font.bold: true
                }
                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: seg.picked(opt.modelData)
                }
            }
        }
    }
}
