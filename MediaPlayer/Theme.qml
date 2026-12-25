pragma Singleton
import QtQuick

QtObject {
    id: theme

    // Surfaces
    readonly property color background: "#DDE2E6"
    readonly property color hover: "#CBD2D8"          // a button under the mouse
    readonly property color line: "#B4BDC5"           // shelf edge, slider track, switched-on button

    // Text and solid controls
    readonly property color text: "#14181C"
    readonly property color textMuted: "#4B555E"
    readonly property color textOnDark: "#FFFFFF"     // icon on the play button

    // Heights of the fixed areas
    readonly property int topBarHeight: 64
    readonly property int shelfEdgeHeight: 16
    readonly property int playerBarHeight: 120

    // Spacing and sizes
    readonly property int margin: 32
    readonly property int spacing: 12
    readonly property int spinePadding: 24            // space above the title, below the artist
    readonly property int radius: 4
    readonly property int touch: 44                   // smallest button size
    readonly property int playWidth: 104
    readonly property int playHeight: 64

    // Text sizes
    readonly property int fontBody: 17
    readonly property int fontTitle: 40               // song title in the player bar

    // Animation times in milliseconds
    readonly property int openTime: 450               // the cover slides out
    readonly property int hoverTime: 200

    // Fonts
    readonly property FontLoader lucideLoader: FontLoader { source: "fonts/lucide.ttf" }
    readonly property FontLoader phosphorLoader: FontLoader { source: "fonts/phosphor-fill.ttf" }
    readonly property FontLoader regularLoader: FontLoader { source: "fonts/SofiaSans-Regular.ttf" }
    readonly property FontLoader semiBoldLoader: FontLoader { source: "fonts/SofiaSans-SemiBold.ttf" }
    readonly property FontLoader boldLoader: FontLoader { source: "fonts/SofiaSans-Bold.ttf" }
    readonly property FontLoader displayLoader: FontLoader { source: "fonts/SofiaSansExtraCondensed-Bold.ttf" }

    readonly property string iconFont: lucideLoader.font.family         // line icons
    readonly property string iconFontSolid: phosphorLoader.font.family  // solid icons
    readonly property string fontFamily: regularLoader.font.family
    readonly property string fontDisplay: displayLoader.font.family     // tall narrow titles, use with Font.Bold
}
