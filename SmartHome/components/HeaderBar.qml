import QtQuick
import QtQuick.Layouts
import SmartHome
RowLayout {
    id: header
    property date now: new Date()

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: header.now = new Date()
    }

    function greeting(hour) {
        if (hour < 5)
            return qsTr("Good night");
        if (hour < 12)
            return qsTr("Good morning");
        if (hour < 18)
            return qsTr("Good afternoon");
        return qsTr("Good evening");
    }

    //Left: greeting + date
    ColumnLayout {
        spacing: 4
        Text {
            text: header.greeting(header.now.getHours()) + ", " + AppState.userName
            color: Theme.text
            font.pixelSize: Theme.fontHeader
            font.bold: true
        }
        Text {
            text: Qt.formatDateTime(header.now, "dddd, d MMMM · hh:mm")
            color: Theme.textMuted
            font.pixelSize: Theme.fontSmall
        }
    }

    Item {
        Layout.fillWidth: true
    }

    // Right: weather chip
    Rectangle {
        implicitWidth: weather.implicitWidth + 28    // as wide as its content + padding
        implicitHeight: 52
        radius: Theme.radiusSmall
        color: Theme.surface
        border.color: Theme.border

        RowLayout {
            id: weather
            anchors.centerIn: parent
            spacing: 10
            Icon {
                name: "cloud"
                size: 22
                color: Theme.warning
            }
            ColumnLayout {
                spacing: 0
                Text {
                    text: AppState.outsideTemp + "°C"
                    color: Theme.text
                    font.bold: true
                }
                Text {
                    text: AppState.city
                    color: Theme.textMuted
                    font.pixelSize: 12
                }
            }
        }
    }
}
