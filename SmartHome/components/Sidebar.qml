import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

Rectangle {
    id: sidebar
    color: Theme.sidebar

    // only one button in this group can be checked at a time
    ButtonGroup {
        id: navGroup
    }
    readonly property var pages: [
        {
            label: qsTr("Home"),
            icon: "house"
        },
        {
            label: qsTr("Lighting"),
            icon: "lightbulb"
        },
        {
            label: qsTr("Climate"),
            icon: "thermometer"
        },
        {
            label: qsTr("Security"),
            icon: "shield"
        },
        {
            label: qsTr("Energy"),
            icon: "zap"
        },
        {
            label: qsTr("Settings"),
            icon: "settings"
        }
    ]

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 18
        spacing: 6

        // ── App title ──
        Text {
            text: qsTr("Smart Home")
            color: Theme.text
            font.pixelSize: Theme.fontTitle
            font.bold: true
            Layout.bottomMargin: 22
        }

        // ── One row per page ──
        Repeater {
            model: sidebar.pages
            delegate: NavButton {
                id: navItem
                required property var modelData
                required property int index
                Layout.fillWidth: true
                text: navItem.modelData.label
                iconName: navItem.modelData.icon
                checked: AppState.page === navItem.index    // highlighted if it's the current page
                onClicked: AppState.page = navItem.index    // clicking selects this page
            }
        }

        Item {
            Layout.fillHeight: true
        }       // spacer: pushes the next item to the bottom

        Text {
            text: qsTr("Hub connected")
            color: Theme.textMuted
            font.pixelSize: Theme.fontSmall
        }
    }
}
