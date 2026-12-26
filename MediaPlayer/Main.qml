pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    width: 1280
    height: 800
    minimumWidth: 800
    minimumHeight: 480
    visible: true
    title: qsTr("Media Player")

    color: Theme.background
    DemoSongs {
        id: songs
    }
    PlayerController {
        id: player
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: Theme.topBarHeight
            color: "tomato"
        }

        ListView {
            id: shelf
            readonly property real pixelsPerSecond: (width - height) / songs.totalSeconds
            Layout.fillWidth: true
            Layout.fillHeight: true
            orientation: ListView.Horizontal

            model: songs

            delegate: Rectangle {
                id: spine
                required property int index
                required property string title
                required property int seconds
                required property color spineColor
                required property color titleColor
                required property url cover

                readonly property bool isOpen: ListView.isCurrentItem
                readonly property real spineWidth: Math.max(Theme.touch, seconds * shelf.pixelsPerSecond)

                width: spineWidth + art.width
                height: ListView.view.height
                color: spineColor

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    x: (spine.spineWidth - width) / 2
                    text: spine.title
                    color: spine.titleColor
                    rotation: 90
                    font.family: Theme.fontDisplay
                    font.weight: Font.Bold
                    font.pixelSize: 44
                }

                Image {
                    id: art
                    anchors.right: parent.right
                    height: parent.height
                    width: spine.isOpen ? height : 0
                    source: spine.cover
                    fillMode: Image.PreserveAspectCrop

                    Behavior on width {
                        NumberAnimation {
                            duration: Theme.openTime
                            easing.type: Easing.OutExpo
                        }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: shelf.currentIndex = spine.index
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: Theme.shelfEdgeHeight
            color: "black"
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: Theme.playerBarHeight
            color: "gold"

            Button {
                anchors.centerIn: parent
                text: player.playing ? "Pause" : "Play"
                onClicked: player.togglePlay()
            }
        }
    }
}
