import QtQuick

// Sample songs for building the screen. A C++ model replaces this file later:
// give it the same role names and the QML stays unchanged.
ListModel {
    property int totalSeconds: 1921
    ListElement {
        title: "Slow Harbour"
        artist: "Mira Vale"
        album: "Low Tide Letters"
        seconds: 252
        spineColor: "#1D4740"
        titleColor: "#FFB27A"
        cover: "qrc:/qt/qml/MediaPlayer/covers/slow-harbour.png"
    }
    ListElement {
        title: "Paper Lanterns"
        artist: "The Quiet Arcade"
        album: "Lights Along the Lane"
        seconds: 216
        spineColor: "#8CC8FF"
        titleColor: "#16304C"
        cover: "qrc:/qt/qml/MediaPlayer/covers/paper-lanterns.png"
    }
    ListElement {
        title: "Kite Season"
        artist: "Sunday Orbit"
        album: "Open Field"
        seconds: 187
        spineColor: "#4C1D38"
        titleColor: "#FF9EC4"
        cover: "qrc:/qt/qml/MediaPlayer/covers/kite-season.png"
    }
    ListElement {
        title: "Copper Rain"
        artist: "Halden"
        album: "Foundry"
        seconds: 241
        spineColor: "#F0A868"
        titleColor: "#2E2018"
        cover: "qrc:/qt/qml/MediaPlayer/covers/copper-rain.png"
    }
    ListElement {
        title: "Night Ferry"
        artist: "Mira Vale"
        album: "Low Tide Letters"
        seconds: 305
        spineColor: "#1C2150"
        titleColor: "#B4BBFF"
        cover: "qrc:/qt/qml/MediaPlayer/covers/night-ferry.png"
    }
    ListElement {
        title: "North Window"
        artist: "Low Lamp Trio"
        album: "Afternoons"
        seconds: 228
        spineColor: "#A9DD9A"
        titleColor: "#21402B"
        cover: "qrc:/qt/qml/MediaPlayer/covers/north-window.png"
    }
    ListElement {
        title: "Glass Elevator"
        artist: "Halden"
        album: "Foundry"
        seconds: 224
        spineColor: "#123B3F"
        titleColor: "#7FD6CF"
        cover: "qrc:/qt/qml/MediaPlayer/covers/glass-elevator.png"
    }
    ListElement {
        title: "Last Bus Home"
        artist: "Sunday Orbit"
        album: "Open Field"
        seconds: 268
        spineColor: "#FF9A80"
        titleColor: "#5A1F1A"
        cover: "qrc:/qt/qml/MediaPlayer/covers/last-bus-home.png"
    }
}
