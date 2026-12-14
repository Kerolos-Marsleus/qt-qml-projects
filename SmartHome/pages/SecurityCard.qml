import QtQuick
import QtQuick.Layouts
import SmartHome

Card {
    title: "Security"
    iconName: "shield"
    badge: AppState.armed ? "Armed" : "Disarmed"
    badgeColor: AppState.armed ? Theme.success : Theme.warning

    DeviceTile {
        Layout.fillWidth: true
        name: "Front door"
        iconName: AppState.doorLocked ? "lock" : "lock-open"
        active: AppState.doorLocked
        detail: "Locked"
        onToggleRequested: on => AppState.doorLocked = on
    }
}
