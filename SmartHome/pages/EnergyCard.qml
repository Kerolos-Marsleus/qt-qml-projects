import QtQuick
import QtQuick.Layouts
import SmartHome

Card {
    id: energy
    title: "Energy"
    iconName: "zap"

    readonly property int todayIndex: (new Date().getDay() + 6) % 7
    readonly property int yesterdayIndex: (todayIndex + 6) % 7
    readonly property real today: AppState.energyWeek[todayIndex]
    readonly property real yesterday: AppState.energyWeek[yesterdayIndex]
    readonly property real changePercent: (today - yesterday) / yesterday * 100

    RowLayout {
        Layout.fillWidth: true
        spacing: 6

        Text {
            text: energy.today.toFixed(1)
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
            text: (energy.changePercent >= 0 ? "▲ " : "▼ ") + Math.abs(energy.changePercent).toFixed(0) + "%"
            color: energy.changePercent >= 0 ? Theme.warning : Theme.success
            font.pixelSize: Theme.fontSmall
            font.bold: true
        }
    }

    BarChart {
        Layout.fillWidth: true
        Layout.fillHeight: true
        values: AppState.energyWeek
        labels: AppState.energyDays
        highlightIndex: energy.todayIndex
    }
}
