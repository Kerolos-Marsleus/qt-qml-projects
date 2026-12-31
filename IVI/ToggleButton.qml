import QtQuick
import QtQuick.Controls.Basic

Button {
    id: button
    checkable: true
    display: AbstractButton.TextUnderIcon
    padding: 6
    spacing: 4
    font.pixelSize: 12
    icon.width: 20
    icon.height: 20
    icon.color: checked ? Theme.colorAccent : Theme.colorTextMuted
    palette.buttonText: Theme.colorTextMuted
    palette.brightText: Theme.colorText

    background: Rectangle {
        radius: 12
        color: button.checked ? Theme.colorDivider : "transparent"
        border.color: Theme.colorDivider
        border.width: 1
    }
}
