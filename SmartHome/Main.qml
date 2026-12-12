import QtQuick
import QtQuick.Layouts

Window {
    id: root
    width: 1280
    height: 800
    minimumWidth: 1100
    minimumHeight: 780
    visible: true
    title: qsTr("Smart Home")
    color: Theme.background

    // Fades the app's accent color when the scene changes
    Item {
        id: accentAnimator
        property color target: Theme.sceneColor(AppState.scene)
        property color value: target

        Behavior on value {
            ColorAnimation {
                duration: 600
            }
        }

        onValueChanged: Theme.accent = value
    }
    RowLayout {
        anchors.fill: parent
        spacing: 0

        Sidebar {
            Layout.preferredWidth: 230
            Layout.fillHeight: true
        }

        StackLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: AppState.page           // which child to show

            HomePage {}

            PlaceholderPage {
                title: qsTr("Lighting")
                iconName: "lightbulb"
            }
            PlaceholderPage {
                title: qsTr("Climate")
                iconName: "thermometer"
            }
            PlaceholderPage {
                title: qsTr("Security")
                iconName: "shield"
            }
            PlaceholderPage {
                title: qsTr("Energy")
                iconName: "zap"
            }
            PlaceholderPage {
                title: qsTr("Settings")
                iconName: "settings"
            }
        }
    }
}
