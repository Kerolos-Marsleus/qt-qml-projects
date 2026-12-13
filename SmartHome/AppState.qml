pragma Singleton
import QtQuick

QtObject {
    id: appState
    property string userName: "Jinx"
    property string city: "Cairo"
    property real outsideTemp: 17

    property int page: 0                 // which sidebar page is open
    property string scene: "Movie"       // Morning / Away / Movie / Night

    // Climate
    property real targetTemp: 24
    property real curren// which child to showtTemp: 25.5
    property string climateMode: "Cool"  // Cool / Heat / Auto / Off
    property int humidity: 45
    property string airQuality: "Good"

    // thermostate
    property real currentTemp: 25.5
    readonly property real minTemp: 16
    readonly property real maxTemp: 30

    // Security
    property bool doorLocked: true
    property bool armed: doorLocked

    // Energy
    property var energyWeek: [6.8, 5.1, 8.4, 11.6, 10.2, 13.0, 14.2]
    property var energyDays: ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]

    // ── Living room devices ───────────────────
    // level < 0 means "no slider" for that device
    property ListModel devices: ListModel {
        ListElement {
            name: "Main Light"
            icon: "lightbulb"
            active: true
            level: 70
            unit: "%"
        }
        ListElement {
            name: "Smart TV"
            icon: "tv"
            active: true
            level: -1
            unit: ""
        }
        ListElement {
            name: "Fan"
            icon: "fan"
            active: false
            level: 40
            unit: "%"
        }
        ListElement {
            name: "Speaker"
            icon: "speaker"
            active: true
            level: 35
            unit: ""
        }
    }

    function setTarget(t) {
        let value = t

        if (value > maxTemp)
            value = maxTemp
        if (value < minTemp)
            value = minTemp

        targetTemp = value
    }

    function applyScene(name) {
        scene = name;
        if (name === "Movie") {
            setDevice(0, true, 20);
            setDevice(1, true);
            setDevice(3, true, 50);
        } else if (name === "Morning") {
            setDevice(0, true, 100);
            setDevice(1, false);
            setDevice(3, true, 25);
        } else if (name === "Away") {
            for (let i = 0; i < devices.count; ++i)
                setDevice(i, false);
            doorLocked = true;
        } else if (name === "Night") {
            setDevice(0, true, 10);
            setDevice(1, false);
            setDevice(2, true, 30);
            setDevice(3, false);
            doorLocked = true;
        }
    }

    function setDevice(index, isOn, level) {
        devices.setProperty(index, "active", isOn);
        if (level !== undefined)
            devices.setProperty(index, "level", level);
    }

    // How many devices are on. Recounted whenever a device changes.
    property int devicesOn: 0
    function countOn() {
        let n = 0;
        for (let i = 0; i < devices.count; ++i)
            if (devices.get(i).active)
                ++n;
        devicesOn = n;
    }
    property Connections devicesWatcher: Connections {
        target: appState.devices
        function onDataChanged() {
            appState.countOn();
        }
    }
    Component.onCompleted: countOn()
}
