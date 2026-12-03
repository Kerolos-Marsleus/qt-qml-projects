import QtQuick

// Window {
//     width: 640
//     height: 480
//     visible: true
//     title: "ITI"
//     property string name: "Anas"
//     property int age : 40
//     property bool isEgyption : true
//     property double _height: 1.9
//     property url repo: "https://doc.qt.io/"

//     property double recWidth: 25
//     property double recHeight: 25
//     Column{
//         spacing: 20
//         anchors.centerIn: parent
//         Rectangle {
//             id: rect_mario
//             x: 20
//             y: 20
//             width: recWidth*3
//             height: recHeight*3
//             color: "gray"
//             radius: 15
//             Text {
//                 id: text_mario
//                 color: "white"
//                 font.pixelSize: 16
//                 font.bold: true
//                 font.italic: true
//                 text: name
//                 anchors.centerIn: parent
//             }
//             MouseArea{
//                 anchors.fill: parent
//                 onDoubleClicked: {
//                     console.log("Doble Clicked Happened")
//                     rect_mario.color = "blue"
//                     recHeight--
//                     recWidth--
//                 }
//                 onClicked:{
//                     console.log("Clicked Happened")
//                     rect_mario.color = "red"
//                     recWidth++
//                     recHeight++
//                 }
//             }
//         }
//     }
// }

Window{
    id:root_ui_element
    width : 600
    height : 400
    visible : true
    title: qsTr("ITI")
    property double temperature : 18
    onTemperatureChanged: {
        console.log (`Temperuature change to ${temperature} C`)
        if(temperature > 30){
            root_ui_element.color = "orange"
        }else if(temperature >= 20 && temperature < 32){
            root_ui_element.color = "skyblue"
        }else{
            root_ui_element.color = "blue"
        }
    }
    Rectangle{
        anchors.centerIn: parent
        width : 600
        height : 400
        color: "gray"
        onClipChanged: {
            temperature++
        }
    }
}


















