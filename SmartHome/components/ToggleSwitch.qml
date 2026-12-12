import QtQuick
import QtQuick.Controls.Basic
import SmartHome

Switch {
    id: toggle
    padding: 0

    indicator: Rectangle {
        implicitWidth: 44
        implicitHeight: 24
        x: toggle.leftPadding
        y: (toggle.height - height) / 2
        radius: height / 2
        color: toggle.checked ? Theme.accent : Theme.surfaceHigh
        border.color: toggle.checked ? Theme.accent : Theme.border
        Behavior on color { ColorAnimation { duration: 150 } }

        Rectangle {                              // the knob
            width: 18
            height: 18
            radius: 9
            y: 3
            x: toggle.checked ? parent.width - width - 3 : 3
            color: "white"
            Behavior on x { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
        }
    }
}