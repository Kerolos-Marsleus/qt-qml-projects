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
        anchors.margins: 18
    }
}
