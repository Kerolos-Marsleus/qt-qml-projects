import QtQuick
import QtQuick.Layouts
import SmartHome

Rectangle {
    id: card
    property string title
    property string iconName
    default property alias content: body.data     // children go into the body

    color: Theme.surface
    radius: Theme.radius
    border.color: Theme.border

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 18
        spacing: 14

        RowLayout {                                // header
            visible: card.title !== ""
            spacing: 10
            Icon {
                visible: card.iconName !== ""
                name: card.iconName
                size: 18
                color: Theme.accent
            }
            Text {
                text: card.title
                color: Theme.text
                font.pixelSize: Theme.fontTitle
                font.bold: true
                Layout.fillWidth: true
            }
        }

        ColumnLayout {                             // body: the slot
            id: body
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 10
        }
    }
}
