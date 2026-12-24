import QtQuick
import QtQuick.Layouts
import SmartHome

Card {
    id: energy
    title: "Energy"
    iconName: "zap"

    RowLayout {
        Layout.fillWidth: true
        spacing: 6

        Text {
            text: Home.energy.today.toFixed(1)
            color: Theme.text
            font.pixelSize: 30
            font.bold: true
        }
        Text {
            Layout.alignment: Qt.AlignBottom
            Layout.bottomMargin: 5
            text: "kWh today"
            color: Theme.textMuted
            font.pixelSize: Theme.fontSmall
        }
        Item {
            Layout.fillWidth: true
        }
        Text {
            text: (Home.energy.changePercent >= 0 ? "▲ " : "▼ ") + Math.abs(Home.energy.changePercent).toFixed(0) + "%"
            color: Home.energy.changePercent >= 0 ? Theme.warning : Theme.success
            font.pixelSize: 0
            font.bold: true
        }
    }

    BarChart {
        Layout.fillWidth: true
        Layout.fillHeight: true
        values: Home.energy.week
        labels: Home.energy.days
        highlightIndex: Home.energy.todayIndex
    }
}
