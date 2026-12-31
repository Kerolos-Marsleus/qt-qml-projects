import QtQuick
import QtQuick.Layouts

Card {
    id: mediaCard
    title: qsTr("Radio")
    iconSource: "icons/radio.svg"

    readonly property bool compact: width < 260
    property bool playing: false
    property int stationIndex: 0
    property var stationNames: ["Nogoum FM", "Radio 9090", "Nile FM", "Mega FM"]
    property var stationNumbers: ["100.6", "90.9", "104.2", "92.7"]

    function nextStation() {
        if (stationIndex < stationNames.length - 1) {
            stationIndex = stationIndex + 1;
        } else {
            stationIndex = 0;
        }
    }

    function previousStation() {
        if (stationIndex > 0) {
            stationIndex = stationIndex - 1;
        } else {
            stationIndex = stationNames.length - 1;
        }
    }

    ColumnLayout {
        anchors.centerIn: parent
        spacing: Theme.spacing

        Text {
            Layout.alignment: Qt.AlignCenter
            text: mediaCard.stationNumbers[mediaCard.stationIndex]
            color: Theme.colorText
            font.pixelSize: mediaCard.compact ? 44 : 56
            font.bold: true
        }

        Text {
            Layout.alignment: Qt.AlignHCenter
            text: mediaCard.stationNames[mediaCard.stationIndex]
            color: Theme.colorTextMuted
            font.pixelSize: 20
        }

        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: Theme.margin
            spacing: mediaCard.compact ? 6 : 12

            IconButton {
                size: mediaCard.compact ? 40 : 56
                iconSource: "icons/skip-back.svg"
                onClicked: mediaCard.previousStation()
            }

            IconButton {
                size: mediaCard.compact ? 52 : 72
                iconSource: mediaCard.playing ? "icons/pause-active.svg" : "icons/play-active.svg"
                onClicked: mediaCard.playing = !mediaCard.playing
            }

            IconButton {
                size: mediaCard.compact ? 40 : 56
                iconSource: "icons/skip-forward.svg"
                onClicked: mediaCard.nextStation()
            }
        }
    }
}
