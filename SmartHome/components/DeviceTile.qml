import QtQuick
import QtQuick.Layouts
import SmartHome

Rectangle {
    id: tile

    property string name
    property string iconName
    property bool active
    property string detail                      // e.g. "80%" or "22°C"

    signal toggleRequested(bool on)

    implicitHeight: 64
    radius: Theme.radiusSmall
    color: Theme.surfaceHigh
    border.color: tile.active ? Qt.alpha(Theme.accent, 0.5) : Theme.border

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 14
        anchors.rightMargin: 14
        spacing: 12

        Rectangle {                              // icon square
            Layout.preferredWidth: 36
            Layout.preferredHeight: 36
            radius: 10
            color: tile.active ? Qt.alpha(Theme.accent, 0.18) : Theme.surface
            Icon {
                anchors.centerIn: parent
                name: tile.iconName
                size: 18
                color: tile.active ? Theme.accent : Theme.textMuted
            }
        }

        ColumnLayout {                           // name + status
            Layout.fillWidth: true
            spacing: 2
            Text {
                Layout.fillWidth: true
                text: tile.name
                color: Theme.text
                font.pixelSize: Theme.fontBody
                font.bold: true
            }
            Text {
                Layout.fillWidth: true
                text: tile.active ? tile.detail : "Off"
                color: Theme.textMuted
                font.pixelSize: Theme.fontSmall
            }
        }

        ToggleSwitch {
            checked: tile.active
            onToggled: {
                tile.toggleRequested(checked);                 // fire the cbf
                checked = Qt.binding(() => tile.active);        // re-attach the binding
            }
        }
    }
}
