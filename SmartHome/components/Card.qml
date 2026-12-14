import QtQuick
import QtQuick.Layouts
import SmartHome

Rectangle {
    id: card
    property string title
    property string iconName
    property string badge
    property color badgeColor: Theme.success
    default property alias content: body.data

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
            Rectangle {                                  // the badge
                visible: card.badge !== ""
                implicitWidth: badgeText.implicitWidth + 20
                implicitHeight: 24
                radius: height / 2
                color: Qt.alpha(card.badgeColor, 0.15)

                Text {
                    id: badgeText
                    anchors.centerIn: parent
                    text: card.badge
                    color: card.badgeColor
                    font.pixelSize: Theme.fontSmall
                    font.bold: true
                }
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
