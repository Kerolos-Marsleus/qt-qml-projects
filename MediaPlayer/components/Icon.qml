import QtQuick
import MediaPlayer

// One icon. Line icons come from Lucide, solid ones from Phosphor.
//   Icon { name: "shuffle" }
//   Icon { name: "play"; solid: true; size: 32 }
Text {
    id: icon
    property string name
    property int size: 20
    property bool solid: false

    font.family: icon.solid ? Theme.iconFontSolid : Theme.iconFont
    font.pixelSize: icon.size
    color: Theme.text
    text: String.fromCodePoint((icon.solid ? icon.solidCodes : icon.lineCodes)[icon.name] ?? icon.lineCodes["circle"])
    horizontalAlignment: Text.AlignHCenter
    verticalAlignment: Text.AlignVCenter

    readonly property var lineCodes: ({
        "house": 57589,
        "music": 57634,
        "folder": 57559,
        "folder-open": 57927,
        "search": 57681,
        "settings": 57684,
        "library": 57600,
        "radio": 57666,
        "list-music": 58080,
        "audio-lines": 58714,
        "disc-3": 58516,
        "shuffle": 57694,
        "repeat": 57670,
        "repeat-1": 57853,
        "volume-1": 57770,
        "volume-2": 57771,
        "volume-x": 57772,
        "heart": 57586,
        "plus": 57661,
        "x": 57778,
        "ellipsis": 57526,
        "trash-2": 57741,
        "timer": 57824,
        "sliders-horizontal": 58010,
        "maximize": 57618,
        "minimize": 57626,
        "chevron-left": 57454,
        "chevron-right": 57455,
        "chevron-down": 57453,
        "sun": 57720,
        "moon": 57630,
        "circle": 57462
    })

    readonly property var solidCodes: ({
        "play": 58320,
        "pause": 58270,
        "stop": 58476,
        "skip-back": 58788,
        "skip-forward": 58790,
        "rewind": 59048,
        "fast-forward": 59046,
        "heart": 58024
    })
}
