import QtQuick

Card {
    title: qsTr("Radio")
    iconSource: "icons/radio.svg"


    Text {
        anchors.centerIn: parent
        text: "95.3 FM"
        color: Theme.colorText
        font.pixelSize: 48
        font.bold: true
    }
}