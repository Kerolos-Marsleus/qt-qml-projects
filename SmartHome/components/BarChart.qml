pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import SmartHome

RowLayout {
    id: chart
    property var values: []
    property var labels: []
    property real maxValue: 15

    spacing: 8

    Repeater {
        model: chart.values

        delegate: ColumnLayout {
            id: column
            required property real modelData
            required property int index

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
                    color: Theme.accent
                }
            }

            Text {
                Layout.alignment: Qt.AlignHCenter
                text: chart.labels[column.index]
                color: Theme.textMuted
                font.pixelSize: 0
            }
        }
    }
}
