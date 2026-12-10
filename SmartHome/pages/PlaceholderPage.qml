import QtQuick

Item {
    id: page
    property string title          // set by whoever uses it: "Lighting", "Climate", ...
    property string iconName

    Column {
        anchors.centerIn: parent   // in the middle of the page area
        spacing: 12

        Icon {
            anchors.horizontalCenter: parent.horizontalCenter
            name: page.iconName
            size: 48
            color: Theme.accent
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: page.title
            color: Theme.text
            font.pixelSize: Theme.fontHeader
            font.bold: true
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: qsTr("This page is coming soon.")
            color: Theme.textMuted
            font.pixelSize: Theme.fontBody
        }
    }
}
