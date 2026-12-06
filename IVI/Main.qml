import QtQuick
import QtQuick.Layouts

Window {
    id: root
    width: 1280
    height: 720
    visible: true
    title: qsTr("Sunset HMI")

    // ── Sunset drive theme ─────────────────────

    color: Theme.colorBackground
    // top paaarrr

    TopBar {
        id: topBar
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: Theme.margin
    }

    RowLayout {
        id: content
        anchors.top: topBar.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: Theme.margin
        spacing: Theme.spacing

        // map
        Card {
            title: qsTr("Map")
            iconSource: "icons/map-pin.svg"
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.preferredWidth: 2
            onHeaderClicked: console.log("open map")
        }

        // player
        Card {
            title: qsTr("Radio")
            iconSource: "icons/radio.svg"
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.preferredWidth: 1
            onHeaderClicked: console.log("Open radio")

            Text {
                anchors.centerIn: parent
                text: "95.3 FM"
                color: Theme.colorText
                font.pixelSize: 48
                font.bold: true
            }
        }

        // HVAC
        Card {
            title: qsTr("HVAC")
            iconSource: "icons/snowflake.svg"
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.preferredWidth: 1
            onHeaderClicked: console.log("Open HVAC")
        }
    }
}
