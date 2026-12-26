import QtQuick
import QtQuick.Controls.Basic
import MediaPlayer

AbstractButton {
    id: control
    property string iconName
    property bool solid: false
    property int iconSize: 20

    implicitWidth: Theme.touch
    implicitHeight: Theme.touch

    background: Rectangle {
        radius: Theme.radius
        color: control.hovered ? Theme.hover : "transparent"
    }

    contentItem: Icon {
        name: control.iconName
        solid: control.solid
        size: control.iconSize
    }
}
