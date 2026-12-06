import QtQuick
import QtQuick.Layouts

Rectangle {
    id: topBar
    height: 60
    radius: Theme.radius
    color: Theme.colorSurface

    RowLayout {
        anchors.left: parent.left             // stick to the bar's left edge
        anchors.leftMargin: Theme.margin
        anchors.verticalCenter: parent.verticalCenter   // centered up/down
        spacing: Theme.spacing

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
            color: Theme.colorTextMuted
            font.pixelSize: 16
        }
    }

    Text {
        id: clock
        anchors.centerIn: parent              // exact middle of the bar, always
        text: Qt.formatTime(new Date(), "h:mm:ss AP")
        color: Theme.colorText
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
            color: Theme.colorText
            font.pixelSize: 16
        }
        Image {
            source: "icons/chevron-down.svg"
            sourceSize.width: 22
            sourceSize.height: 22
        }
    }
}
