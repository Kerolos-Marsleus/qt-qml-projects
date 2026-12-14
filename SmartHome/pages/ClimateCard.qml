import QtQuick
import QtQuick.Layouts
import SmartHome

Card {
    title: "Climate"
    iconName: "thermometer"

    RowLayout {
        Layout.alignment: Qt.AlignHCenter      // center the row inside the card
        spacing: 16

        IconButton {
            iconName: "minus"
            onClicked: AppState.setTarget(AppState.targetTemp - 0.5)
        }
        ThermostatDial {
            from: AppState.minTemp
            to: AppState.maxTemp
            value: AppState.targetTemp
            current: AppState.currentTemp
        }
        IconButton {
            iconName: "plus"
            onClicked: AppState.setTarget(AppState.targetTemp + 0.5)
        }
    }
    SegmentedControl {
        Layout.fillWidth: true
        options: ["Cool", "Heat", "Auto", "Off"]
        current: AppState.climateMode
        onPicked: value => AppState.climateMode = value

    }
    RowLayout {
        Layout.fillWidth: true
        spacing: 12

        StatTile {
            Layout.fillWidth: true
            label: "Humidity"
            value: AppState.humidity + "%"
        }
        StatTile {
            Layout.fillWidth: true
            label: "Air quality"
            value: AppState.airQuality
            valueColor: Theme.success
        }
    }
}
