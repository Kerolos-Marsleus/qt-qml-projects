pragma Singleton
import QtQuick

// The look of the app: colors, sizes, fonts. No app data lives here.
QtObject {
    // Surfaces
    readonly property color background: "#0B1120"
    readonly property color sidebar: "#0E1628"
    readonly property color surface: "#131C2E"
    readonly property color surfaceHigh: "#1B2639"
    readonly property color border: "#223049"

    // Text
    readonly property color text: "#EEF2F8"
    readonly property color textMuted: "#8A97AD"

    // Status colors
    readonly property color success: "#34D399"
    readonly property color danger: "#F87171"
    readonly property color warning: "#FBBF24"

    // ── Accent: follows the active scene (animated in Main.qml) ──
    property color accent: sceneColor(AppState.scene)

    function sceneColor(scene) {
        switch (scene) {
        case "Morning":
            return "#F59E0B";   // warm amber
        case "Away":
            return "#10B981";   // calm green
        case "Movie":
            return "#A855F7";   // cinema purple
        case "Night":
            return "#3B82F6";   // night blue
        }
        return "#38BDF8";
    }

    ///////////////////////////////////////////////
    readonly property int spacing: 16
    readonly property int margin: 24
    readonly property int radius: 18
    readonly property int radiusSmall: 12

    ///////////////////////////////////////////////
    readonly property int fontSmall: 13
    readonly property int fontBody: 15
    readonly property int fontTitle: 18
    readonly property int fontHeader: 26

    /////////////////////////////////////////////////////
    readonly property FontLoader iconLoader: FontLoader {
        source: "fonts/lucide.ttf"
    }
    readonly property string iconFont: iconLoader.font.family
}
