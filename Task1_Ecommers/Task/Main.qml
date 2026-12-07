import QtQuick
import QtMultimedia
import QtQuick.Controls
Window {
    id: window
    width: 1000
    height: 800
    visible: true
    title: qsTr("PES STORE")
    color: "#111827"
    Image {
        id: logo1
        anchors.fill:parent
        fillMode: Image.PreserveAspectCrop
        anchors.centerIn:parent
        source: "qrc:/walk.webp"
        opacity:0
    }

    Image {
        id: logo2
        anchors.fill:parent
        fillMode: Image.PreserveAspectCrop
        anchors.centerIn:parent
        source: "qrc:/bayern.webp"
        opacity:0
    }

    Image {
        id: logo3
        anchors.fill:parent
        fillMode: Image.PreserveAspectCrop
        anchors.centerIn:parent
        source: "qrc:/mpape.webp"
        opacity:0

    }
    SoundEffect {
        id: sound
        source: "qrc:/UEFA_sound.wav"
        volume:1
        loops:SoundEffect.Infinite
    }

    Component.onCompleted: {
        sound.play()
    }

    property bool fadeIn: true
    property var currentImage: logo1

    Timer {
        id: timer1
        interval:20
        running:true
        repeat:true

        onTriggered: {
            if(window.fadeIn == true){
                window.currentImage.opacity += 0.02

                if(window.currentImage.opacity >= 1){
                    window.currentImage.opacity = 1
                    window.fadeIn = false
                    timer1.stop()
                    timer2.start()
                }
            }
            else{
                window.currentImage.opacity -= 0.02

                if(window.currentImage.opacity <= 0){
                    window.currentImage.opacity = 0

                    if(window.currentImage == logo1){
                        window.currentImage = logo2
                        window.fadeIn = true
                    }
                    else if(window.currentImage == logo2){
                        window.currentImage = logo3
                        window.fadeIn = true
                    }
                    else{
                        timer1.stop()
                        sound.stop()
                        store.visible=true
                    }
                }
            }
        }
    }
    Timer {
        id: timer2
        interval:2000
        running:false
        repeat:false

        onTriggered: {
            timer1.start()
        }
    }
    Button {
        id: skipButton
        text:"Skip »"
        width:110
        height:40
        opacity:0.6
        z:10

        anchors.right:parent.right
        anchors.bottom:parent.bottom
        anchors.rightMargin:20
        anchors.bottomMargin:20

        visible:true

        palette.button:"#383838"
        palette.buttonText:"white"

        onClicked: {
            timer1.stop()
            sound.stop()

            logo1.opacity = 0
            logo2.opacity = 0
            logo3.opacity = 0

            store.visible = true
            skipButton.visible=false
        }
    }
    Item {
        id: store
        anchors.fill:parent
        visible:false

        Rectangle {
            anchors.fill:parent
            color:"#121212"
        }

        Column {
            anchors.centerIn:parent
            spacing:20

            Text {
                text:"PES STORE"
                color:"white"
                font.pixelSize:35
                font.bold:true
                anchors.horizontalCenter:parent.horizontalCenter
            }

            // First Row

            Row {
                spacing:15

                // Game 1

                Rectangle {
                    width:180
                    height:310
                    color:"#1C1C1C"
                    radius:5
                    border.width:1
                    border.color:"#383838"

                    Column {
                        anchors.centerIn:parent
                        spacing:10

                        Image {
                            width:160
                            height:190
                            source:"qrc:/PES6.jpg"
                            fillMode:Image.PreserveAspectFit
                        }

                        Text {
                            text:"PES 2006"
                            color:"white"
                            font.pixelSize:18
                            font.bold:true
                            anchors.horizontalCenter:parent.horizontalCenter
                        }

                    Row {

                        spacing:8

                        anchors.horizontalCenter:parent.horizontalCenter

                        Text {

                            text:"150 EGP"

                            color:"#4ADE80"

                            font.pixelSize:16

                            font.bold:true

                        }

                        Text {

                            text:"200 EGP"

                            color:"#888888"

                            font.pixelSize:13

                            font.strikeout:true // ---------

                        }

                    }

                        Button {
                            text:"Buy Now"
                            width:150
                            height:30
                            palette.button:"#166534"
                            palette.buttonText:"white"

                            anchors.horizontalCenter:parent.horizontalCenter

                            onClicked: {
                                orderWindow.show()
                            }
                        }
                    }
                }

                // Game 2

                Rectangle {
                    width:180
                    height:310
                    color:"#1C1C1C"
                    radius:5
                    border.width:1
                    border.color:"#383838"

                    Column {
                        anchors.centerIn:parent
                        spacing:10

                        Image {
                            width:160
                            height:190
                            source:"qrc:/pes2008.jpeg"
                            fillMode:Image.PreserveAspectFit
                        }

                        Text {
                            text:"PES 2008"
                            color:"white"
                            font.pixelSize:18
                            font.bold:true
                            anchors.horizontalCenter:parent.horizontalCenter
                        }

                    Row {

                        spacing:8

                        anchors.horizontalCenter:parent.horizontalCenter

                        Text {

                            text:"200 EGP"

                            color:"#4ADE80"

                            font.pixelSize:16

                            font.bold:true

                        }

                        Text {

                            text:"300 EGP"

                            color:"#888888"

                            font.pixelSize:13

                            font.strikeout:true

                        }

                    }

                        Button {
                            text:"Buy Now"
                            width:150
                            height:30
                            palette.button:"#166534"
                            palette.buttonText:"white"

                            anchors.horizontalCenter:parent.horizontalCenter

                            onClicked: {
                                orderWindow.show()
                            }
                        }
                    }
                }

                // Game 3

                Rectangle {
                    width:180
                    height:310
                    color:"#1C1C1C"
                    radius:5
                    border.width:1
                    border.color:"#383838"

                    Column {
                        anchors.centerIn:parent
                        spacing:10

                        Image {
                            width:160
                            height:190
                            source:"qrc:/pes2010.jpeg"
                            fillMode:Image.PreserveAspectFit
                        }

                        Text {
                            text:"PES 2010"
                            color:"white"
                            font.pixelSize:18
                            font.bold:true
                            anchors.horizontalCenter:parent.horizontalCenter
                        }

                    Row {

                        spacing:8

                        anchors.horizontalCenter:parent.horizontalCenter

                        Text {

                            text:"250 EGP"

                            color:"#4ADE80"

                            font.pixelSize:16

                            font.bold:true

                        }

                        Text {

                            text:"350 EGP"

                            color:"#888888"

                            font.pixelSize:13

                            font.strikeout:true

                        }

                    }

                        Button {
                            text:"Buy Now"
                            width:150
                            height:30
                            palette.button:"#166534"
                            palette.buttonText:"white"

                            anchors.horizontalCenter:parent.horizontalCenter

                            onClicked: {
                                orderWindow.show()
                            }
                        }
                    }
                }

                // Game 4

                Rectangle {

                    width:180
                    height:310
                    color:"#1C1C1C"
                    radius:5
                    border.width:1
                    border.color:"#383838"

                    Column {
                        anchors.centerIn:parent
                        spacing:10

                        Image {
                            width:160
                            height:190
                            source:"qrc:/pes2013.jpeg"
                            fillMode:Image.PreserveAspectFit
                        }

                        Text {
                            text:"PES 2013"
                            color:"white"
                            font.pixelSize:18
                            font.bold:true
                            anchors.horizontalCenter:parent.horizontalCenter
                        }

                    Row {

                        spacing:8

                        anchors.horizontalCenter:parent.horizontalCenter

                        Text {

                            text:"350 EGP"

                            color:"#4ADE80"

                            font.pixelSize:16

                            font.bold:true

                        }

                        Text {

                            text:"500 EGP"

                            color:"#888888"

                            font.pixelSize:13

                            font.strikeout:true

                        }

                    }

                        Button {
                            text:"Buy Now"
                            width:150
                            height:30
                            palette.button:"#166534"
                            palette.buttonText:"white"

                            anchors.horizontalCenter:parent.horizontalCenter

                            onClicked: {
                                orderWindow.show()
                            }
                        }
                    }
                }
            }

            // Second Row

            Row {
                spacing:15

                // Game 5

                Rectangle {
                    width:180
                    height:310
                    color:"#1C1C1C"
                    radius:5
                    border.width:1
                    border.color:"#383838"

                    Column {
                        anchors.centerIn:parent
                        spacing:10

                        Image {
                            width:160
                            height:190
                            source:"qrc:/pes2015.jpeg"
                            fillMode:Image.PreserveAspectFit
                        }

                        Text {
                            text:"PES 2015"
                            color:"white"
                            font.pixelSize:18
                            font.bold:true
                            anchors.horizontalCenter:parent.horizontalCenter
                        }

                    Row {

                        spacing:8

                        anchors.horizontalCenter:parent.horizontalCenter

                        Text {

                            text:"450 EGP"

                            color:"#4ADE80"

                            font.pixelSize:16

                            font.bold:true

                        }

                        Text {

                            text:"600 EGP"

                            color:"#888888"

                            font.pixelSize:13

                            font.strikeout:true

                        }

                    }

                        Button {
                            text:"Buy Now"
                            width:150
                            height:30
                            palette.button:"#166534"
                            palette.buttonText:"white"

                            anchors.horizontalCenter:parent.horizontalCenter

                            onClicked: {
                                orderWindow.show()
                            }
                        }
                    }
                }

                // Game 6

                Rectangle {

                    width:180
                    height:310
                    color:"#1C1C1C"
                    radius:5
                    border.width:1
                    border.color:"#383838"

                    Column {
                        anchors.centerIn:parent
                        spacing:10

                        Image {
                            width:160
                            height:190
                            source:"qrc:/pes2017.jpeg"
                            fillMode:Image.PreserveAspectFit
                        }

                        Text {
                            text:"PES 2017"
                            color:"white"
                            font.pixelSize:18
                            font.bold:true
                            anchors.horizontalCenter:parent.horizontalCenter
                        }

                    Row {

                        spacing:8

                        anchors.horizontalCenter:parent.horizontalCenter

                        Text {

                            text:"550 EGP"

                            color:"#4ADE80"

                            font.pixelSize:16

                            font.bold:true

                        }

                        Text {

                            text:"750 EGP"

                            color:"#888888"

                            font.pixelSize:13

                            font.strikeout:true

                        }

                    }

                        Button {
                            text:"Buy Now"
                            width:150
                            height:30
                            palette.button:"#166534"
                            palette.buttonText:"white"

                            anchors.horizontalCenter:parent.horizontalCenter

                            onClicked: {
                                orderWindow.show()
                            }
                        }
                    }
                }

                // Game 7

                Rectangle {
                    width:180
                    height:310
                    color:"#1C1C1C"
                    radius:5
                    border.width:1
                    border.color:"#383838"

                    Column {
                        anchors.centerIn:parent
                        spacing:10

                        Image {
                            width:160
                            height:190
                            source:"qrc:/fifa2026.jpeg"
                            fillMode:Image.PreserveAspectFit
                        }

                        Text {
                            text:"FIFA 2026"
                            color:"white"
                            font.pixelSize:18
                            font.bold:true
                            anchors.horizontalCenter:parent.horizontalCenter
                        }

                    Row {

                        spacing:8

                        anchors.horizontalCenter:parent.horizontalCenter

                        Text {

                            text:"1500 EGP"

                            color:"#4ADE80"

                            font.pixelSize:16

                            font.bold:true

                        }

                        Text {

                            text:"2000 EGP"

                            color:"#888888"

                            font.pixelSize:13

                            font.strikeout:true

                        }

                    }

                        Button {
                            text:"Buy Now"
                            width:150
                            height:30
                            palette.button:"#166534"
                            palette.buttonText:"white"

                            anchors.horizontalCenter:parent.horizontalCenter

                            onClicked: {
                                orderWindow.show()
                            }
                        }
                    }
                }

                // Game 8

                Rectangle {

                    width:180
                    height:310
                    color:"#1C1C1C"
                    radius:5
                    border.width:1
                    border.color:"#383838"

                    Column {

                        anchors.centerIn:parent
                        spacing:10

                        Image {
                            width:160
                            height:190
                            source:"qrc:/fifa2022.jpeg"
                            fillMode:Image.PreserveAspectFit
                        }

                        Text {
                            text:"FIFA 2022"
                            color:"white"
                            font.pixelSize:18
                            font.bold:true
                            anchors.horizontalCenter:parent.horizontalCenter
                        }

                    Row {

                        spacing:8

                        anchors.horizontalCenter:parent.horizontalCenter

                        Text {

                            text:"850 EGP"

                            color:"#4ADE80"

                            font.pixelSize:16

                            font.bold:true

                        }

                        Text {

                            text:"1100 EGP"

                            color:"#888888"

                            font.pixelSize:13

                            font.strikeout:true

                        }

                    }

                        Button {
                            text:"Buy Now"
                            width:150
                            height:30
                            palette.button:"#166534"
                            palette.buttonText:"white"

                            anchors.horizontalCenter:parent.horizontalCenter

                            onClicked: {
                                orderWindow.show()
                            }
                        }
                    }
                }
            }
        }
    }
    Window {
        id:orderWindow

        width:400
        height:350
        visible:false
        title:"Order Details"
        color:"#181818"

        Column {
            anchors.centerIn:parent
            spacing:20

            Text {
                text:"Payment page"
                color:"#F5F5F5"
                font.pixelSize:30
                font.bold:true
            }

            Button {
                text:" pls enter ur data  "
                width:200

                palette.button:"#166534"
                palette.buttonText:"#FFFFFF"

                onClicked: {
                    orderWindow.close()
                    payment.show()
                }
            }

            Text {
                text:""
                color:"#B0B0B0"
                font.pixelSize:22
            }

            Text {
                text:"Total: 550 EGP"
                color:"#4ADE80"
                font.pixelSize:20
            }

            Button {
                text:" غالية اوى "
                width:200

                palette.button:"#7F1D1D"
                palette.buttonText:"#FFFFFF"

                onClicked: {
                    orderWindow.close()
                }
            }
        }
    }
    Window {
        id: payment
        width: 600
        height: 400
        visible: false
        title: qsTr("PAYMENT")
        color: "#181818"

        Text {
            id: title_text
            text: "UT data"
            color: "#F5F5F5"
            font.pixelSize: 28
            font.bold: true
            x: 50
            y: 35
        }

        Button {
            text:" << go back  "
            width:200
            font.bold:true

            palette.button:"#383838"
            palette.buttonText:"#FFFFFF"

            onClicked: {
                payment.close()
                orderWindow.show()
            }
        }
        Rectangle {
            id: name_tab
            width: 240
            height: 65
            color: "darkcyan"
            x: 50
            y: 110
            radius: 12

            border.color: "blue"
            border.width: 2
            Text {
                id: text_name
                font.bold: true
                font.pixelSize: 16
                color: "white"
                text: "Enter your credit card number"
                anchors.centerIn: parent
            }
        }

        Rectangle {
            id: age_tab
            width: name_tab.width
            height: name_tab.height
            x: name_tab.x + name_tab.width + 30
            y: name_tab.y
            color: "darkcyan"
            radius: name_tab.radius

            border.color: "blue"
            border.width: 2

            Text {
                id: text_age
                font.bold: true
                font.pixelSize: 16
                color: "white"
                text: "what amount do u need"
                anchors.centerIn: parent
            }
        }

        Rectangle {
            id: submit_tab
            width: 500
            height: 55
            x: name_tab.x
            y: name_tab.y + name_tab.height + 30
            color: "#2563EB"
            radius: 12

            Text {
                id: text_submit
                text: "Submit"
                font.bold: true
                font.pixelSize: 18
                color: "white"
                anchors.centerIn: parent
            }
            MouseArea{
                anchors.fill:parent
                onClicked:
                {
                    console.log("pressed")
                    name_tab.color="red"
                    age_tab.color="red"

                }
                onDoubleClicked:{
                    console.log("doubleClicked")
                    name_tab.color="darkcyan"
                }

            }
     }
    }
}