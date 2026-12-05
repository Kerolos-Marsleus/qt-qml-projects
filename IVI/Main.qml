import QtQuick
import QtQuick.Layouts

Window {
    id: root
    width: 1280
    height: 720
    visible: true
    title: qsTr("Sunset HMI")

    // ── Sunset drive theme ─────────────────────
    readonly property color colorBackground: "#170E1C"
    readonly property color colorSurface: "#251829"
    readonly property color colorAccent: "#FF7A59"
    readonly property color colorAccent2: "#FFC857"
    readonly property color colorText: "#FFF3EC"
    readonly property color colorTextMuted: "#B9A3BE"
    readonly property color colorDivider: "#3A2840"

    color: colorBackground
    // top paaarrr

    Rectangle {
        id: topBar
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: 18
        height: 60
        radius: 20
        color: root.colorSurface

        RowLayout {
            anchors.left: parent.left             // stick to the bar's left edge
            anchors.leftMargin: 20
            anchors.verticalCenter: parent.verticalCenter   // centered up/down
            spacing: 20

            Image {
                source: "icons/bluetooth.svg"
                sourceSize.width: 20
                sourceSize.height: 20
            }
            Image {
                source: "icons/wifi.svg"
                sourceSize.width: 20
                sourceSize.height: 20
            }
            Image {
                source: "icons/volume-2.svg"
                sourceSize.width: 20
                sourceSize.height: 20
            }
            Text {
                text: qsTr("60")
                color: root.colorTextMuted
                font.pixelSize: 16
            }
        }

        Text {
            id: clock
            anchors.centerIn: parent              // exact middle of the bar, always
            text: Qt.formatTime(new Date(), "h:mm:ss AP")
            color: root.colorText
            font.pixelSize: 28
            font.bold: true

            Timer {
                interval: 1000  // the number of milliseconds the change will happen at
                running: true
                repeat: true
                onTriggered: clock.text = Qt.formatTime(new Date(), "h:mm:ss AP")
            }
        }

        RowLayout {
            anchors.right: parent.right           // stick to the bar's right edge
            anchors.rightMargin: 20
            anchors.verticalCenter: parent.verticalCenter
            spacing: 12

            Image {
                source: "icons/user.svg"
                sourceSize.width: 22
                sourceSize.height: 22
            }
            Text {
                text: qsTr("Driver")
                color: root.colorText
                font.pixelSize: 16
            }
            Image {
                source: "icons/chevron-down.svg"
                sourceSize.width: 22
                sourceSize.height: 22
            }
        }
    }
}
