pragma ComponentBehavior: Bound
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

        RowLayout {                                  // scene chips
            Layout.fillWidth: true
            spacing: Theme.spacing

            Repeater {
                model: home.scenes

                delegate: SceneButton {
                    id: sceneItem
                    required property var modelData

                    Layout.fillWidth: true
                    Layout.preferredWidth: 1         // all 4 chips equal width
                    text: sceneItem.modelData.name
                    iconName: sceneItem.modelData.icon
                    ButtonGroup.group: sceneGroup
                    checked: AppState.scene === sceneItem.modelData.name
                    onClicked: AppState.applyScene(sceneItem.modelData.name)
                }
            }
        }

        GridLayout {                                 // the dashboard cards
            Layout.fillWidth: true
            Layout.fillHeight: true
            columns: 3
            columnSpacing: Theme.spacing
            rowSpacing: Theme.spacing

            RoomCard {
                Layout.columnSpan: 2
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 2
                Layout.preferredHeight: 3
            }
            ClimateCard {
                Layout.rowSpan: 2
                Layout.fillHeight: true
                Layout.preferredWidth: 380
            }
            SecurityCard {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 1
                Layout.preferredHeight: 2
            }
            EnergyCard {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 1
                Layout.preferredHeight: 2
            }
        }
    }
}
