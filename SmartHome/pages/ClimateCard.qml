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
            onClicked: Home.climate.setTarget(Home.climate.targetTemp - 0.5)
        }
        ThermostatDial {
            from: Home.climate.minTemp
            to: Home.climate.maxTemp
            value: Home.climate.targetTemp
            current: Home.climate.currentTemp
        }
        IconButton {
            iconName: "plus"
            onClicked: Home.climate.setTarget(Home.climate.targetTemp + 0.5)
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
