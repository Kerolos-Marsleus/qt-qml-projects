import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import QtLocation
import QtPositioning

Card {
    id: mapCard
    title: qsTr("Map")
    iconSource: "icons/map-pin.svg"

    property var carPosition: QtPositioning.coordinate(30.0710, 31.0211)

    function goToCar() {
        mapView.map.center = carPosition;
        mapView.map.zoomLevel = 15;
    }

    Rectangle {
        id: roundedMask
        anchors.fill: parent
        radius: 12
        visible: false
        layer.enabled: true
    }

    MapView {
        id: mapView
        anchors.fill: parent
        clip: true

        map.plugin: Plugin {
            name: "osm"
            PluginParameter {
                name: "osm.useragent"
                value: "IVI/0.1"
            }
            PluginParameter {
                name: "osm.mapping.custom.host"
                value: "https://tile.openstreetmap.org/"
            }
            PluginParameter {
                name: "osm.mapping.providersrepository.disabled"
                value: true
            }
        }
        map.copyrightsVisible: false
        map.onSupportedMapTypesChanged: {
            map.activeMapType = map.supportedMapTypes[map.supportedMapTypes.length - 1];
        }
        layer.enabled: true
        layer.effect: MultiEffect {
            colorization: 1
            colorizationColor: "#3C5078"
            brightness: -0.1
            contrast: 0.35
            maskEnabled: true
            maskSource: roundedMask
        }
        Component.onCompleted: mapCard.goToCar()
    }
    Map {
        anchors.fill: parent
        plugin: Plugin {
            name: "itemsoverlay"
        }
        center: mapView.map.center
        zoomLevel: mapView.map.zoomLevel
        color: "transparent"
        copyrightsVisible: false

        MapQuickItem {
            coordinate: mapCard.carPosition
            anchorPoint.x: 22
            anchorPoint.y: 22

            sourceItem: Rectangle {
                width: 44
                height: 44
                radius: 22
                color: Theme.colorSurface
                border.color: Theme.colorAccent
                border.width: 2

                Image {
                    anchors.centerIn: parent
                    source: "icons/navigation-active.svg"
                    sourceSize.width: 22
                    sourceSize.height: 22
                }
            }
        }
    }
    ColumnLayout {
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: 12
        spacing: 8

        IconButton {
            size: 44
            filled: true
            iconSource: "icons/plus.svg"
            onClicked: mapView.map.zoomLevel = mapView.map.zoomLevel + 1
        }

        IconButton {
            size: 44
            filled: true
            iconSource: "icons/minus.svg"
            onClicked: mapView.map.zoomLevel = mapView.map.zoomLevel - 1
        }

        IconButton {
            size: 44
            filled: true
            iconSource: "icons/locate-fixed.svg"
            onClicked: mapCard.goToCar()
        }
    }
    Text {
        id: copyright
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.margins: 8
        text: "© OpenStreetMap contributors"
        color: Theme.colorText
        font.pixelSize: 11

        Behavior on opacity {
            NumberAnimation {
                duration: 500
            }
        }

        Timer {
            interval: 6000
            running: true
            onTriggered: copyright.opacity = 0
        }
    }
}
