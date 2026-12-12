import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import SmartHome

Item {
    id: home
    readonly property var scenes: [
        {
            name: "Morning",
            icon: "sunrise"
        },
        {
            name: "Away",
            icon: "car"
        },
        {
            name: "Movie",
            icon: "tv"
        },
        {
            name: "Night",
            icon: "moon"
        }
    ]
    ButtonGroup {
        id: sceneGroup
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.margin
        spacing: Theme.spacing

        HeaderBar {
            Layout.fillWidth: true
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.spacing
            Repeater {
                model: home.scenes
                delegate: SceneButton {
                    id: sceneItem
                    required property var modelData
                    Layout.fillWidth: true                               // 4 equal-width chips
                    text: sceneItem.modelData.name
                    iconName: sceneItem.modelData.icon
                    ButtonGroup.group: sceneGroup
                    checked: AppState.scene === sceneItem.modelData.name
                    onClicked: AppState.applyScene(sceneItem.modelData.name)
                }
            }
        }
        Card {
            Layout.preferredWidth: 400
            Layout.preferredHeight: 220
            title: "Living room"
            iconName: "lightbulb"

            DeviceTile {
                Layout.fillWidth: true
                name: "Ceiling light"
                iconName: "lightbulb"
                detail: "80%"
                active: true
            }
            DeviceTile {
                Layout.fillWidth: true
                name: "TV"
                iconName: "tv"
                detail: "On"
                active: false
            }
        }
        Item {
            Layout.fillHeight: true
        }
    }
}
