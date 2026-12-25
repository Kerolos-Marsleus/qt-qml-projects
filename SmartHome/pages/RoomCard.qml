pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import SmartHome

Card {
    title: "Living room"
    iconName: "lightbulb"
    badge: Home.devices.activeCount + " of " + Home.devices.rowCount() + " on"
    badgeColor: Theme.accent

    Repeater {
        model: Home.devices

        delegate: DeviceTile {
            id: row
            required property var model
            required property int index

            Layout.fillWidth: true
            name: row.model.name
            iconName: row.model.icon
            active: row.model.active
            detail: row.model.level >= 0 ? row.model.level + row.model.unit : "On"
            onToggleRequested: on => Home.devices.setActive(row.index, on)
        }
    }
}
