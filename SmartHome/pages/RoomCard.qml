pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import SmartHome

Card {
    title: "Living room"
    iconName: "lightbulb"

    Repeater {
        model: AppState.devices

        delegate: DeviceTile {
            id: row
            required property var model
            required property int index

            Layout.fillWidth: true
            name: row.model.name
            iconName: row.model.icon
            active: row.model.active
            detail: row.model.level >= 0 ? row.model.level + row.model.unit : "On"
            onToggleRequested: on => AppState.setDevice(row.index, on)
        }
    }
}
