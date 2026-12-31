import QtQuick

Rectangle {
    id: button
    property url iconSource
    property int size: 56
    property int iconSize: Math.round(size * 0.5)
    property bool filled: false
    signal clicked

    implicitWidth: size
    implicitHeight: size
    radius: size / 2
    color: {
        if (tap.pressed) {
            return Theme.colorDivider;
        } else if (filled) {
            return Theme.colorSurface;
        } else {
            return "transparent";
        }
    }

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
