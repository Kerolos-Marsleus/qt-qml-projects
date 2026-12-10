import QtQuick

// An icon drawn from the Lucide icon font.
Text {
    id: icon
    property string name
    property int size: 20

    font.family: Theme.iconFont
    font.pixelSize: size
    color: Theme.textMuted
    text: String.fromCodePoint(codepoints[name] ?? codepoints["circle"])
    horizontalAlignment: Text.AlignHCenter
    verticalAlignment: Text.AlignVCenter

    readonly property var codepoints: ({
            "house": 57589,
            "lightbulb": 57794,
            "thermometer": 57734,
            "shield": 57688,
            "zap": 57780,
            "settings": 57684,
            "sun": 57720,
            "car": 57813,
            "tv": 57749,
            "moon": 57630,
            "fan": 58233,
            "speaker": 57702,
            "cloud": 57480,
            "lock": 57611,
            "lock-open": 57612,
            "minus": 57628,
            "plus": 57661,
            "snowflake": 57701,
            "flame": 57554,
            "sparkles": 58386,
            "power": 57664,
            "wifi": 57774,
            "circle": 57462,
            "sofa": 58052,
            "video": 57765,
            "droplets": 57525,
            "wind": 57776,
            "sunrise": 57721,
            "bell": 57433,
            "user": 57759,
            "chevron-right": 57455
        })
}
