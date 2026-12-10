import QtQuick
import QtQuick.Controls.Basic

Button {
    id: nav
    property string iconName           // our own extra property: which icon

    checkable: true                    // the button remembers on/off → "checked"
    hoverEnabled: true                 // so 'hovered' works with the mouse
    implicitHeight: 44

    // what is drawn INSIDE the button
    contentItem: Row {
        spacing: 14
        leftPadding: 6
        Icon {
            name: nav.iconName
            size: 18
            color: nav.checked ? Theme.accent : Theme.textMuted
            anchors.verticalCenter: parent.verticalCenter
        }
        Text {
            text: nav.text             // 'text' already exists on every Button
            color: nav.checked ? Theme.text : Theme.textMuted
            font.pixelSize: Theme.fontBody
            font.bold: nav.checked
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    // the shape BEHIND the content
    background: Rectangle {
        radius: Theme.radiusSmall
        color: nav.checked ? Theme.surfaceHigh : nav.hovered ? Qt.rgba(1, 1, 1, 0.04) : "transparent"
    }
}
