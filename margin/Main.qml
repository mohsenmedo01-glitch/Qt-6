import QtQuick
import QtQuick.Window
import QtQuick.Layouts
import QtMultimedia

Window {
    width: 600
    height: 400
    visible: true
    color: "black"

    SoundEffect {
        id: sound
        source: "qrc:/UEFA_sound.wav"
        volume: 1
        loops: SoundEffect.Infinite
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 25

        Rectangle {
            id: tob_bar
            Layout.fillWidth: true
            Layout.preferredHeight: 40
            color: "#1C1C1C"
            radius: 20
            border.width: 1
            border.color: "#383838"
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 15

            Rectangle {
                id: left
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 120
                color: "#1C1C1C"
                radius: 15
                border.width: 1
                border.color: "#383838"
                clip: true

                Image {
                    id: map
                    anchors.fill: parent
                    fillMode: Image.PreserveAspectCrop
                    source: "qrc:/mpape.webp"
                }

                Column {
                    anchors.left: parent.left
                    anchors.bottom: parent.bottom
                    anchors.leftMargin: 10
                    anchors.bottomMargin: 10
                    spacing: 10

                    Rectangle {
                        id: third_dim
                        width: 30
                        height: 30
                        radius: width / 2
                        color: "#1A2C45"
                        border.color: "#395575"

                        Text {
                            text: "3D"
                            color: "white"
                            font.pixelSize: 12
                            anchors.centerIn: parent
                        }
                    }

                    Rectangle {
                        id: zoom_in
                        width: 30
                        height: 30
                        radius: width / 2
                        color: "#1A2C45"
                        border.color: "#395575"

                        Text {
                            text: "+"
                            color: "white"
                            font.pixelSize: 22
                            anchors.centerIn: parent
                        }
                    }

                    Rectangle {
                        id: zoom_out
                        width: 30
                        height: 30
                        radius: width / 2
                        color: "#1A2C45"
                        border.color: "#4D80B9"

                        Text {
                            text: "-"
                            color: "white"
                            font.pixelSize: 25
                            anchors.centerIn: parent
                        }
                    }
                }
            }

            Rectangle {
                id: center
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 100
                color: "#162235"
                radius: 15
                border.width: 1
                border.color: "#383838"

                Column {
                    anchors.centerIn: parent
                    spacing: 10

                    Text {
                        text: "95.3 FM"
                        color: "white"
                        font.pixelSize: 32
                        font.bold: true
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Text {
                        text: "Best Music"
                        color: "#BECADB"
                        font.pixelSize: 15
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Row {
                        spacing: 3
                        anchors.horizontalCenter: parent.horizontalCenter

                        Text {
                            text: "........"
                            color: "#BECADB"
                            font.pixelSize: 15
                        }
                    }

                    Row {
                        spacing: 10
                        anchors.horizontalCenter: parent.horizontalCenter

                        Rectangle {
                            width: 30
                            height: 30
                            radius: width / 2
                            color: "#1A2C45"
                            border.color: "#395575"
                            anchors.verticalCenter: parent.verticalCenter

                            Text {
                                text: "|◀"
                                color: "white"
                                anchors.centerIn: parent
                            }
                        }

                        Rectangle {
                            id: play
                            width: 50
                            height: 50
                            radius: width / 2
                            color: "#203C62"
                            border.color: "#4D80B9"

                            Text {
                                id: play_
                                text: "▶"
                                color: "white"
                                font.pixelSize: 22
                                anchors.centerIn: parent
                            }

                            MouseArea {
                                anchors.fill: parent

                                onClicked: {
                                    if (play_.text == "▶") {
                                        sound.play()
                                        play_.text = "Ⅱ"
                                    } else {
                                        sound.stop()
                                        play_.text = "▶"
                                    }
                                }
                            }
                        }

                        Rectangle {
                            width: 30
                            height: 30
                            radius: width / 2
                            color: "#1A2C45"
                            border.color: "#395575"
                            anchors.verticalCenter: parent.verticalCenter

                            Text {
                                text: "▶|"
                                color: "white"
                                anchors.centerIn: parent
                            }
                        }
                    }
                }
            }


            Rectangle {
                id: right
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 120
                color: "#1C1C1C"
                radius: 15
                border.width: 1
                border.color: "#383838"
            }
        }

        Rectangle {
            id: bottom_bar
            Layout.fillWidth: true
            Layout.preferredHeight: 60
            color: "#131D2B"
            radius: 15
            border.width: 1
            border.color: "#395575"

            RowLayout {
                anchors.fill: parent
                anchors.margins: 3
                spacing: 5

                Rectangle {
                    id: home
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 100
                    color: "#185ABD"
                    radius: 10

                    Column {
                        anchors.centerIn: parent
                        spacing: 3

                        Text {
                            text: "⌂"
                            color: "white"
                            font.pixelSize: 25
                            anchors.horizontalCenter: parent.horizontalCenter
                        }

                        Text {
                            text: "Home"
                            color: "white"
                            font.pixelSize: 12
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }

                    MouseArea {
                        anchors.fill: parent

                        onClicked: {
                            home.color = "#185ABD"
                            navigation.color = "transparent"
                            media.color = "transparent"
                            phone.color = "transparent"
                            settings.color = "transparent"
                        }
                    }
                }

                Rectangle {
                    id: navigation
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 100
                    color: "transparent"
                    radius: 10

                    Column {
                        anchors.centerIn: parent
                        spacing: 3

                        Text {
                            text: "➤"
                            color: "white"
                            font.pixelSize: 25
                            anchors.horizontalCenter: parent.horizontalCenter
                        }

                        Text {
                            text: "Navigation"
                            color: "white"
                            font.pixelSize: 12
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }

                    MouseArea {
                        anchors.fill: parent

                        onClicked: {
                            navigation.color = "#185ABD"
                            home.color = "transparent"
                            media.color = "transparent"
                            phone.color = "transparent"
                            settings.color = "transparent"
                        }
                    }
                }


                Rectangle {
                    id: media
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 100
                    color: "transparent"
                    radius: 10

                    Column {
                        anchors.centerIn: parent
                        spacing: 3

                        Text {
                            text: "♫"
                            color: "white"
                            font.pixelSize: 25
                            anchors.horizontalCenter: parent.horizontalCenter
                        }

                        Text {
                            text: "Media"
                            color: "white"
                            font.pixelSize: 12
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }

                    MouseArea {
                        anchors.fill: parent

                        onClicked: {
                            media.color = "#185ABD"
                            home.color = "transparent"
                            navigation.color = "transparent"
                            phone.color = "transparent"
                            settings.color = "transparent"
                            media_page.show()

                        }

                    }
                }

                Rectangle {
                    id: phone
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 100
                    color: "transparent"
                    radius: 10

                    Column {
                        anchors.centerIn: parent
                        spacing: 3

                        Text {
                            text: "☎"
                            color: "white"
                            font.pixelSize: 25
                            anchors.horizontalCenter: parent.horizontalCenter
                        }

                        Text {
                            text: "Phone"
                            color: "white"
                            font.pixelSize: 12
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }

                    MouseArea {
                        anchors.fill: parent

                        onClicked: {
                            phone.color = "#185ABD"
                            home.color = "transparent"
                            navigation.color = "transparent"
                            media.color = "transparent"
                            settings.color = "transparent"
                        }
                    }
                }

                Rectangle {
                    id: settings
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 100
                    color: "transparent"
                    radius: 10

                    Column {
                        anchors.centerIn: parent
                        spacing: 3

                        Text {
                            text: "⚙"
                            color: "white"
                            font.pixelSize: 25
                            anchors.horizontalCenter: parent.horizontalCenter
                        }

                        Text {
                            text: "Settings"
                            color: "white"
                            font.pixelSize: 12
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }

                    MouseArea {
                        anchors.fill: parent

                        onClicked: {
                            settings.color = "#185ABD"
                            home.color = "transparent"
                            navigation.color = "transparent"
                            media.color = "transparent"
                            phone.color = "transparent"
                        }
                    }
                }
            }
        }
    }
    Window {
        id: media_page
        width: 600
        height: 400
        visible: false
        color: "#141414"
        title: "Media"

        SoundEffect {
            id: let_her_go
            source: "qrc:/Let_Her_Go.wav"
            volume: 1
        }

        SoundEffect {
            id: wildflower
            source: "Wildflower.wav"
            volume: 1
        }

        SoundEffect {
            id: fire_on_fire
            source: "Fire_On_Fire.wav"
            volume: 1
        }

        SoundEffect {
            id: drag_path
            source: "Drag_Path.wav"
            volume: 1
        }

        ColumnLayout {
            id: media_list
            anchors.fill: parent
            anchors.margins: 20
            spacing: 10


            Rectangle {
                id: first_song
                Layout.fillWidth: true
                Layout.preferredHeight: 55
                color: "#242424"
                radius: 8

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 8
                    spacing: 15

                    Text {
                        text: "1"
                        color: "#AAAAAA"
                        font.pixelSize: 15
                    }

                    Image {
                        id: first_song_image
                        Layout.preferredWidth: 40
                        Layout.preferredHeight: 40
                        fillMode: Image.PreserveAspectCrop
                        source: "qrc:/Let_Her_Go.webp"
                    }

                    Text {
                        text: "Let_Her_Go"
                        color: "white"
                        font.pixelSize: 15
                        Layout.fillWidth: true
                    }

                    Text {
                        text: "Passenger"
                        color: "#AAAAAA"
                        font.pixelSize: 12
                        Layout.preferredWidth: 130
                    }

                    Text {
                        id: play_f
                        text: "▶▶"
                        color: "white"
                        font.pixelSize: 22
                        Layout.preferredWidth: 25
                    }
                }

                MouseArea {
                    anchors.fill: parent

                    onClicked: {
                        if (let_her_go.playing) {
                            let_her_go.stop()
                            onClicked: {
                                if (play_f.text == "▶▶") {
                                    sound.play()
                                    play_f.text = "Ⅱ"
                                } else {
                                    sound.stop()
                                    play_f.text = "▶▶"
                                }
                            }

                        } else {
                            wildflower.stop()
                            fire_on_fire.stop()
                            drag_path.stop()
                            let_her_go.play()
                        }
                    }
                }
            }

            Rectangle {
                id: second_song
                Layout.fillWidth: true
                Layout.preferredHeight: 55
                color: "#242424"
                radius: 8

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 8
                    spacing: 15

                    Text {
                        text: "2"
                        color: "#AAAAAA"
                        font.pixelSize: 15
                    }

                    Image {
                        id: second_song_image
                        Layout.preferredWidth: 40
                        Layout.preferredHeight: 40
                        fillMode: Image.PreserveAspectCrop
                        source: "Wildflower.webp"
                    }

                    Text {
                        text: "Wildflower"
                        color: "white"
                        font.pixelSize: 15
                        Layout.fillWidth: true
                    }

                    Text {
                        text: "Billie Eilish"
                        color: "#AAAAAA"
                        font.pixelSize: 12
                        Layout.preferredWidth: 130
                    }

                    Text {
                        id: play_s
                        text: "▶"
                        color: "white"
                        font.pixelSize: 22
                        Layout.preferredWidth: 25
                    }
                }

                MouseArea {
                    anchors.fill: parent

                    onClicked: {
                        if (wildflower.playing) {
                            wildflower.stop()

                        } else {
                            let_her_go.stop()
                            fire_on_fire.stop()
                            drag_path.stop()
                            wildflower.play()
                        }
                    }
                }
            }

            Rectangle {
                id: third_song
                Layout.fillWidth: true
                Layout.preferredHeight: 55
                color: "#242424"
                radius: 8

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 8
                    spacing: 15

                    Text {
                        text: "3"
                        color: "#AAAAAA"
                        font.pixelSize: 15
                    }

                    Image {
                        id: third_song_image
                        Layout.preferredWidth: 40
                        Layout.preferredHeight: 40
                        fillMode: Image.PreserveAspectCrop
                        source: "Fire_On_Fire.webp"
                    }

                    Text {
                        text: "Fire on Fire"
                        color: "white"
                        font.pixelSize: 15
                        Layout.fillWidth: true
                    }

                    Text {
                        text: "Sam Smith"
                        color: "#AAAAAA"
                        font.pixelSize: 12
                        Layout.preferredWidth: 130
                    }

                    Text {
                        id: play_t
                        text: "▶"
                        color: "white"
                        font.pixelSize: 22
                        Layout.preferredWidth: 25
                    }
                }

                MouseArea {
                    anchors.fill: parent

                    onClicked: {
                        if (fire_on_fire.playing) {
                            fire_on_fire.stop()
                        } else {
                            let_her_go.stop()
                            wildflower.stop()
                            drag_path.stop()
                            fire_on_fire.play()
                        }
                    }
                }
            }

            Rectangle {
                id: fourth_song
                Layout.fillWidth: true
                Layout.preferredHeight: 55
                color: "#242424"
                radius: 8

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 8
                    spacing: 15

                    Text {
                        text: "4"
                        color: "#AAAAAA"
                        font.pixelSize: 15
                    }

                    Image {
                        id: fourth_song_image
                        Layout.preferredWidth: 40
                        Layout.preferredHeight: 40
                        fillMode: Image.PreserveAspectCrop
                        source: "Drag_Path.webp"
                    }

                    Text {
                        text: "Drag Path"
                        color: "white"
                        font.pixelSize: 15
                        Layout.fillWidth: true
                    }

                    Text {
                        text: "Twenty One Pilots"
                        color: "#AAAAAA"
                        font.pixelSize: 12
                        Layout.preferredWidth: 130
                    }

                    Text {
                        id: play_fourth
                        text: "▶"
                        color: "white"
                        font.pixelSize: 22
                        Layout.preferredWidth: 25
                    }
                }

                MouseArea {
                    anchors.fill: parent

                    onClicked: {
                        if (drag_path.playing) {
                            drag_path.stop()
                        } else {
                            let_her_go.stop()
                            wildflower.stop()
                            fire_on_fire.stop()
                            drag_path.play()
                        }
                    }
                }
            }

            Item {
                Layout.fillHeight: true
            }
        }
    }
}