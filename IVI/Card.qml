import QtQuick
import QtQuick.Layouts

Rectangle {
    id: card

    property string title
    property url iconSource
    default property alias content: body.data
    signal headerClicked()

    radius: Theme.radius
    color: Theme.colorSurface

    RowLayout {
        id: header
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: Theme.margin
        anchors.rightMargin: Theme.margin
        height: 60
        spacing: 12

        Image {
            source: card.iconSource
            sourceSize.width: 20
            sourceSize.height: 20
        }

        Text {
            text: card.title
            color: Theme.colorText
            font.pixelSize: 20
            Layout.fillWidth: true
        }
        Image {
            source: "icons/chevron-right.svg"
            sourceSize.width: 20
            sourceSize.height: 20
        }

        TapHandler {
            onTapped: card.headerClicked()
        }
    }

    Rectangle {
        id: divider
        anchors.top: header.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        height: 1
        color: Theme.colorDivider
    }

    Item {
        id: body
        anchors.top: divider.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: Theme.margin
    }
}
