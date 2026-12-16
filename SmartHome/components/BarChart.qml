pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import SmartHome

RowLayout {
    id: chart
    property var values: []
    property var labels: []
    property real maxValue: 15
    property int highlightIndex: -1

    spacing: 8

    Repeater {
        model: chart.values

        delegate: ColumnLayout {
            id: column
            required property real modelData
            required property int index
            readonly property bool isToday: column.index === chart.highlightIndex

            Layout.fillWidth: true
            Layout.preferredWidth: 1
            Layout.fillHeight: true
            spacing: 6

            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true

                Rectangle {
                    anchors.bottom: parent.bottom
                    width: parent.width
                    height: parent.height * (column.modelData / chart.maxValue)
                    radius: 6
                    color: column.isToday ? Theme.accent : Qt.alpha(Theme.accent, 0.3)
                }
            }

            Text {
                Layout.alignment: Qt.AlignHCenter
                text: chart.labels[column.index]
                color: column.isToday ? Theme.text : Theme.textMuted                 // label
                font.pixelSize: Theme.fontSmall
            }
        }
    }
}
