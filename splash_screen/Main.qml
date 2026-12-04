import QtQuick

Window{
    id: root
    width: 640
    height: 480
    visible: true
    title: qsTr("MathTop1a courses")

    property  bool splashDone : false

    /* splash Screen */
    Rectangle{
        id: splash
        anchors.fill: parent
        color: "#102D4D"
        visible: !root.splashDone

        Text {
            id: brand
            anchors.centerIn: parent
            text: qsTr("MathTop1a")
            color: "#F9F7F3"
            font.pixelSize: 40
            font.bold: true
            opacity : 0
            scale : 0.5
        }

        ParallelAnimation{
            running: true

            NumberAnimation {
                target: brand
                property: "opacity"
                to: 1
                duration: 1500
                easing.type: Easing.OutBack
            }

            NumberAnimation {
                target: brand
                property: "scale"
                to: 1
                duration: 1500
                easing.type: Easing.OutBack
            }
        }
        Timer{
            interval: 3000
            running: true
            repeat: false
            onTriggered: {
                console.log("splash Done")
                root.splashDone = true
            }
        }
    }
    /* list view */
    ListView{ // a scrollable list
        anchors.fill: parent
        anchors.margins: 20
        visible: root.splashDone
        spacing: 8

        model: ListModel{
            ListElement {course: "EST 1"; price:199; image: "images/est1.png"}
            ListElement {course: "EST 2"; price:199; image: "images/est2.png"}
            ListElement {course: "SAT"; price:999; image: "images/sat.png"}
            ListElement {course: "ACT"; price:199; image: "images/act.png"}
        }

        delegate: Rectangle {
            required property string course
            required property int price
            required property string image
            width: ListView.view.width
            height: 80
            radius: 10
            color: "#1DB584"


            Image {
                id: pic
                source: image
                width: 48
                height: 48
                anchors.left: parent.left
                anchors.leftMargin: 16
                anchors.verticalCenter: parent.verticalCenter
            }

            Text {
                anchors.left: pic.right
                anchors.leftMargin: 16
                anchors.verticalCenter: parent.verticalCenter
                text: course
                font.pixelSize: 18
            }
            Text {
                anchors.right: parent.right
                anchors.rightMargin: 16
                anchors.verticalCenter: parent.verticalCenter
                text: price + " EGP"
                font.pixelSize: 18
                font.bold: true
            }


        }
    }
}






















