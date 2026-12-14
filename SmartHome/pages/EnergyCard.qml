import QtQuick
import QtQuick.Layouts
import SmartHome

Card {
    title: "Energy"
    iconName: "zap"

    BarChart {
        Layout.fillWidth: true
        Layout.fillHeight: true
        values: AppState.energyWeek
    }
}
