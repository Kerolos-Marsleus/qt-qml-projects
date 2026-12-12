import QtQuick
import QtQuick.Controls.Basic
import SmartHome

Button {
    id: btn
    property string iconName
    property int iconSize: 18

    hoverEnabled: true
    implicitWidth: 40
    implicitHeight: 40

    contentItem: Item {
        Icon {
            anchors.centerIn: parent
            name: btn.iconName
            size: btn.iconSize
            color: Theme.text
        }
    }

    background: Rectangle {
        radius: width / 2                          // full circle
        color: btn.pressed ? Theme.border
             : btn.hovered ? Theme.surfaceHigh
             : Theme.surface
        border.color: Theme.border
        scale: btn.pressed ? 0.92 : 1.0
        Behavior on scale { NumberAnimation { duration: 80 } }
        Behavior on color { ColorAnimation { duration: 120 } }
    }
}