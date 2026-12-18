import QtQuick
import QtQuick.Layouts
import SmartHome

Card {
    title: "Security"
    iconName: "shield"
    badge: Home.security.armed ? "Armed" : "Disarmed"
    badgeColor: Home.security.armed ? Theme.success : Theme.warning

    DeviceTile {
        Layout.fillWidth: true
        name: "Front door"
        iconName: Home.security.doorLocked ? "lock" : "lock-open"
        active: Home.security.doorLocked
        detail: "Locked"
        onToggleRequested: on => Home.security.setDoorLocked(on)
    }
}
