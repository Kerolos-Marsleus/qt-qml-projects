import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
import SmartHome

Button {
    id: scene
    property string iconName
    readonly property color sceneColor: Theme.sceneColor(scene.text)   // "Movie" → purple, etc.

    checkable: true
    hoverEnabled: true
    implicitHeight: 56
    leftPadding: 14

    contentItem: RowLayout {
        spacing: 12
        Rectangle {
            Layout.preferredWidth: 32
            Layout.preferredHeight: 32
            radius: 9
            color: scene.checked ? Qt.rgba(1, 1, 1, 0.18) : Qt.alpha(scene.sceneColor, 0.15)
            Icon {
                anchors.centerIn: parent
                name: scene.iconName
                size: 17
                color: scene.checked ? "white" : scene.sceneColor
            }
        }
        Text {
            text: scene.text
            color: scene.checked ? "white" : Theme.text
            font.pixelSize: 0
            font.bold: true
            Layout.fillWidth: true
        }
    }

    background: Rectangle {
        radius: Theme.radiusSmall
        color: scene.checked ? scene.sceneColor : Theme.surface
        border.color: scene.checked ? Qt.lighter(scene.sceneColor, 1.3) : (scene.hovered ? Theme.textMuted : Theme.border)
        Behavior on color {
            ColorAnimation {
                duration: 250
            }
        }
        scale: scene.pressed ? 0.97 : 1.0
        Behavior on scale {
            NumberAnimation {
                duration: 100
            }
        }
    }
}
