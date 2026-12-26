pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import QtQuick.Dialogs

ApplicationWindow {
    id: window
    width: 1280
    height: 800
    minimumWidth: 800
    minimumHeight: 480
    visible: true
    title: qsTr("Media Player")

    color: Theme.background
    readonly property var currentSong: shelf.currentItem

    function formatTime(ms) {
        const seconds = Math.floor(ms / 1000);
        const rest = String(seconds % 60).padStart(2, "0");
        return Math.floor(seconds / 60) + ":" + rest;
    }

    PlaylistModel {
        id: songs
    }
    PlayerController {
        id: player
        source: window.currentSong?.file ?? ""
        onFinished: {
            if (shelf.currentIndex < shelf.count - 1) {
                shelf.incrementCurrentIndex();
                player.play();
            }
        }
    }
    FolderDialog {
        id: folderDialog
        title: qsTr("Choose a music folder")
        onAccepted: {
            songs.openFolder(selectedFolder);
            shelf.currentIndex = 0;
        }
    }
    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        RowLayout {
            Layout.fillWidth: true
            Layout.preferredHeight: Theme.topBarHeight
            Layout.leftMargin: Theme.margin
            Layout.rightMargin: Theme.margin

            spacing: 4

            Text {
                Layout.fillWidth: true
                text: shelf.count + " songs"
                color: Theme.text
                font.family: Theme.fontFamily
                font.weight: Font.Bold
                font.pixelSize: Theme.fontBody
            }

            IconButton {
                iconName: "folder"
                onClicked: folderDialog.open()
            }
            IconButton {
                iconName: "search"
            }
            IconButton {
                iconName: "settings"
            }
        }

        ListView {
            id: shelf
            readonly property real pixelsPerSecond: Math.min(0.8, (shelf.width - shelf.height) / Math.max(1, songs.totalSeconds))
            Layout.fillWidth: true
            Layout.fillHeight: true
            orientation: ListView.Horizontal

            model: songs

            delegate: Rectangle {
                id: spine
                required property int index
                required property string title
                required property string artist
                required property int seconds
                required property color spineColor
                required property color titleColor
                required property url cover
                required property url file

                readonly property bool isOpen: ListView.isCurrentItem
                readonly property real spineWidth: Math.max(Theme.touch, seconds * shelf.pixelsPerSecond)

                width: spineWidth + art.width
                height: ListView.view.height
                color: spineColor

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    x: (spine.spineWidth - width) / 2
                    text: spine.title
                    width: Math.min(implicitWidth, spine.height - 2 * Theme.spinePadding)
                    elide: Text.ElideRight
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

        Slider {
            id: seekBar
            Layout.fillWidth: true
            Layout.preferredHeight: Theme.shelfEdgeHeight
            padding: 0
            to: player.duration
            value: player.position
            onMoved: player.position = value

            handle: Item {}
            background: Rectangle {
                color: Theme.line
                Rectangle {
                    width: seekBar.visualPosition * parent.width
                    height: parent.height
                    color: Theme.text
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.preferredHeight: Theme.playerBarHeight
            Layout.leftMargin: Theme.margin
            Layout.rightMargin: Theme.margin
            spacing: Theme.spacing

            ColumnLayout {
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                spacing: 0

                Text {
                    Layout.fillWidth: true
                    text: window.currentSong?.title ?? ""
                    elide: Text.ElideRight
                    color: Theme.text
                    font.family: Theme.fontDisplay
                    font.weight: Font.Bold
                    font.pixelSize: Theme.fontTitle
                }
                Text {
                    Layout.fillWidth: true
                    text: window.currentSong?.artist ?? ""
                    elide: Text.ElideRight
                    color: Theme.textMuted
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontBody
                }
            }

            IconButton {
                iconName: "skip-back"
                solid: true
                iconSize: 26
                onClicked: shelf.decrementCurrentIndex()
            }
            AbstractButton {
                implicitWidth: Theme.playWidth
                implicitHeight: Theme.playHeight
                onClicked: player.togglePlay()

                background: Rectangle {
                    radius: Theme.radius
                    color: Theme.text
                }
                contentItem: Icon {
                    name: player.playing ? "pause" : "play"
                    solid: true
                    size: 30
                    color: Theme.textOnDark
                }
            }
            IconButton {
                iconName: "skip-forward"
                solid: true
                iconSize: 26
                onClicked: shelf.incrementCurrentIndex()
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                spacing: 4

                Text {
                    Layout.fillWidth: true
                    horizontalAlignment: Text.AlignRight
                    text: window.formatTime(player.position) + " / " + window.formatTime(player.duration)
                    color: Theme.text
                    font.family: Theme.fontFamily
                    font.weight: Font.DemiBold
                    font.pixelSize: Theme.fontBody
                }
                IconButton {
                    iconName: player.muted ? "volume-x" : "volume-2"
                    onClicked: player.muted = !player.muted
                }

                Slider {
                    id: volumeBar
                    Layout.preferredWidth: 100
                    Layout.preferredHeight: Theme.touch
                    padding: 0
                    value: player.volume
                    onMoved: player.volume = value

                    handle: Rectangle {
                        x: volumeBar.visualPosition * (volumeBar.width - width)
                        y: (volumeBar.height - height) / 2
                        width: 6
                        height: 16
                        color: Theme.text
                    }
                    background: Rectangle {
                        y: (volumeBar.height - height) / 2
                        width: volumeBar.width
                        height: 4
                        color: Theme.line
                        Rectangle {
                            width: volumeBar.visualPosition * parent.width
                            height: parent.height
                            color: Theme.text
                        }
                    }
                }
            }
        }
    }
}
