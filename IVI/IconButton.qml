import QtQuick

Rectangle {
    id: button
    property url iconSource
    property int size: 56
    property int iconSize: Math.round(size * 0.5)
    signal clicked

    width: size
    height: size
    radius: size / 2
    color: tap.pressed ? Theme.colorDivider : "transparent"
    border.color: Theme.colorDivider
    border.width: 1

    Image {
        anchors.centerIn: parent
        source: button.iconSource
        sourceSize.width: button.iconSize
        sourceSize.height: button.iconSize
    }

    TapHandler {
        id: tap
        onTapped: button.clicked()
    }
}
