pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import SmartHome

RowLayout {
    id: chart
    property var values: []
    property real maxValue: 15

    spacing: 8

    Repeater {
        model: chart.values

        delegate: Item {
            id: column
            required property real modelData

            Layout.fillWidth: true
            Layout.preferredWidth: 1
            Layout.fillHeight: true

            Rectangle {
                anchors.bottom: parent.bottom
                width: parent.width
                height: parent.height * (column.modelData / chart.maxValue)
                radius: 6
                color: Theme.accent
            }
        }
    }
}
