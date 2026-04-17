import QtQuick
import QtQuick.Controls
import QtMultimedia
import Qt5Compat.GraphicalEffects
import "./../basic"
import "./../commonUI"

Rectangle {
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.bottom: parent.bottom

    height: 100
    color: "#2d2d37"
    property string musicName: "记忆中神圣的你（神圣）"
    property string singerName: "Takuau"
    signal openMusicPage

    Image {
        id: smallRecordImg
        source: "qrc:/Resources/playMusic/smallRecord.png"
        anchors.left: parent.left
        anchors.leftMargin: 30
        anchors.verticalCenter: parent.verticalCenter
        MouseArea {
            anchors.fill: parent
            onClicked: openMusicPage()
        }
    }

    Item {
        id: nameItem
        anchors.top: smallRecordImg.top
        anchors.bottom: smallRecordImg.bottom
        anchors.left: smallRecordImg.right

        Label {
            id: musicNameLabel
            text: musicName
            color: "white"
            font.pixelSize: 20
            font.family: "黑体"
            anchors.left: parent.left
            anchors.leftMargin: 3
            anchors.top: parent.top
            anchors.topMargin: 10
        }

        Label {
            id: singerNameLabel
            text: `-${singerName}`
            color: "white"
            font.pixelSize: 20
            font.family: "黑体"
            anchors.left: musicNameLabel.right
            anchors.verticalCenter: musicNameLabel.verticalCenter
        }

        Row {
            spacing: 20
            anchors.bottom: parent.bottom
            anchors.left: musicNameLabel.left
            anchors.bottomMargin: 10
            Repeater {
                model: ["/Resources/recent/collect.png", "/Resources/playMusic/comment.png", "/Resources/playMusic/fenxiang.png", "/Resources/recent/download.png"]
                Item {
                    width: ccsdImg.implicitWidth
                    height: ccsdImg.implicitHeight

                    Image {
                        id: ccsdImg
                        source: modelData
                    }

                    Rectangle {
                        clip: true
                        color: "#2d2d37"
                        visible: index === 1
                        anchors.top: ccsdImg.top
                        anchors.right: ccsdImg.right
                        anchors.rightMargin: -10
                        width: playNumberLabel.implicitWidth
                        height: playNumberLabel.implicitHeight

                        Label {
                            id: playNumberLabel
                            text: "999+"
                            color: "white"
                            font.pixelSize: 10
                            font.family: "黑体"
                            anchors.centerIn: parent
                        }
                    }
                }
            }
        }
    }

    MediaPlayer {
        id: musicPlayer
        source: "file:///home/awe/Music/M500002E3MtF0IAMMY.mp3"
        audioOutput: audioOutput
    }

    AudioOutput {
        id: audioOutput
        volume: 1.0
    }

    Item {
        id: middlePartItem
        anchors.centerIn: parent
        width: progressSlider.width
        height: parent.height

        MusicPlayPlaySlider {
            id: progressSlider
            width: 400
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 20
            duration: musicPlayer.duration
            value: musicPlayer.duration > 0 ? musicPlayer.position / musicPlayer.duration : 0
            bindAudio: musicPlayer
        }

        Row {
            spacing: 20
            anchors.bottomMargin: 20
            anchors.bottom: progressSlider.top
            anchors.horizontalCenter: progressSlider.horizontalCenter

            Repeater {
                model: ["/Resources/playMusic/like.png", "/Resources/playMusic/pre.png", "/Resources/like/play.png", "/Resources/playMusic/next.png", "/Resources/playMusic/recycle.png"]

                Item {
                    width: playImg.implicitWidth
                    height: playImg.implicitHeight

                    Rectangle {
                        id: imgrect
                        visible: index === 2
                        anchors.centerIn: playImg
                        width: playImg.implicitWidth + 20
                        height: width
                        radius: height / 2
                        color: "#e84f50"
                    }

                    Image {
                        id: playImg
                        source: modelData
                    }

                    MouseArea {
                        anchors.fill: imgrect
                        onClicked: {
                            if (musicPlayer.playbackState === MediaPlayer.PlayingState) {
                                musicPlayer.pause()
                            } else {
                                if (musicPlayer.playbackState === MediaPlayer.StoppedState
                                        || musicPlayer.position >= musicPlayer.duration) {
                                    musicPlayer.setPosition(0)
                                }
                                musicPlayer.play()
                            }
                        }
                    }
                }
            }
        }
    }

    Row {
        spacing: 20
        anchors.right: parent.right
        anchors.rightMargin: 50
        anchors.verticalCenter: parent.verticalCenter

        Rectangle {
            height: inner.height
            width: inner.width
            color: "transparent"
            border.width: 1
            border.color: "#ababaf"
            radius: 3
            anchors.verticalCenter: parent.verticalCenter

            Label {
                id: inner
                text: "极高"
                color: "white"
                font.pixelSize: 15
                font.family: "黑体"
                anchors.centerIn: parent
            }
        }

        Label {
            anchors.verticalCenter: parent.verticalCenter
            id: currentTimeLabel
            text: "词"
            color: "white"
            font.pixelSize: 20
            font.family: "幼圆"
        }

        Repeater {
            anchors.verticalCenter: parent.verticalCenter
            model: ["qrc:/Resources/playMusic/whale.png", "qrc:/Resources/playMusic/together.png", "qrc:/Resources/playMusic/volumn.png", "qrc:/Resources/playMusic/playList.png"]

            Image {
                anchors.verticalCenter: parent.verticalCenter
                source: modelData
            }
        }
    }
}
