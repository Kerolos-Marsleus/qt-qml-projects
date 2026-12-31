import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

Card {
    id: hvacCard
    title: qsTr("HVAC")
    iconSource: "icons/snowflake.svg"

    readonly property bool compact: width < 260
    readonly property int minTemperature: 16
    readonly property int maxTemperature: 30
    property int temperature: 22
    property int fanSpeed: 2

    function warmer() {
        if (temperature < maxTemperature) {
            temperature = temperature + 1;
        }
    }

    function cooler() {
        if (temperature > minTemperature) {
            temperature = temperature - 1;
        }
    }

    function dialColor() {
        if (temperature < 20) {
            return Theme.colorAccent;
        } else if (temperature < 25) {
            return Theme.colorAccent2;
        } else {
            return Theme.colorWarm;
        }
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: hvacCard.compact ? 6 : Theme.spacing

        ThermostatDial {
            Layout.alignment: Qt.AlignCenter
            Layout.fillHeight: true
            Layout.maximumHeight: implicitHeight
            implicitWidth: hvacCard.compact ? 124 : 220
            thickness: hvacCard.compact ? 8 : 12
            fontSize: hvacCard.compact ? 36 : 60
            from: hvacCard.minTemperature
            to: hvacCard.maxTemperature
            value: hvacCard.temperature
            ringColor: hvacCard.dialColor()

            RowLayout {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                spacing: hvacCard.compact ? 4 : 12

                IconButton {
                    size: hvacCard.compact ? 32 : 52
                    iconSource: "icons/minus.svg"
                    onClicked: hvacCard.cooler()
                }

                IconButton {
                    size: hvacCard.compact ? 32 : 52
                    iconSource: "icons/plus.svg"
                    onClicked: hvacCard.warmer()
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 8

            Image {
                id: fanIcon
                source: "icons/fan.svg"
                sourceSize.width: 24
                sourceSize.height: 24

                FrameAnimation {
                    running: hvacCard.fanSpeed > 0
                    onTriggered: fanIcon.rotation = fanIcon.rotation + hvacCard.fanSpeed * 150 * frameTime
                }
            }
            Slider {
                id: fanSlider
                Layout.fillWidth: true
                padding: 0
                from: 0
                to: 5
                stepSize: 1
                snapMode: Slider.SnapAlways
                value: hvacCard.fanSpeed
                onMoved: hvacCard.fanSpeed = value

                background: Rectangle {
                    x: 0
                    y: fanSlider.height / 2 - height / 2
                    width: fanSlider.width
                    height: 6
                    radius: 3
                    color: Theme.colorDivider

                    Rectangle {
                        width: fanSlider.visualPosition * parent.width
                        height: parent.height
                        radius: 3
                        color: Theme.colorAccent
                    }
                }

                handle: Rectangle {
                    x: fanSlider.visualPosition * (fanSlider.width - width)
                    y: fanSlider.height / 2 - height / 2
                    implicitWidth: 24
                    implicitHeight: 24
                    radius: 12
                    color: Theme.colorText
                }
            }
            Text {
                text: hvacCard.fanSpeed
                color: Theme.colorText
                font.pixelSize: 16
                Layout.preferredWidth: 12
                horizontalAlignment: Text.AlignRight
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: hvacCard.compact ? 6 : 8
            uniformCellSizes: true

            ToggleButton {
                Layout.fillWidth: true
                text: qsTr("A/C")
                display: hvacCard.compact ? AbstractButton.IconOnly : AbstractButton.TextUnderIcon
                icon.source: "icons/snowflake.svg"
                checked: true
            }

            ToggleButton {
                Layout.fillWidth: true
                text: qsTr("Recirc")
                display: hvacCard.compact ? AbstractButton.IconOnly : AbstractButton.TextUnderIcon
                icon.source: "icons/refresh-cw.svg"
            }

            ToggleButton {
                Layout.fillWidth: true
                text: qsTr("Defrost")
                display: hvacCard.compact ? AbstractButton.IconOnly : AbstractButton.TextUnderIcon
                icon.source: "icons/car-front.svg"
            }
        }
    }
}
