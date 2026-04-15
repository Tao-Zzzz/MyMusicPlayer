import QtQuick 2.15
import QtQuick.Controls 2.15
import Qt5Compat.GraphicalEffects
import "./../basic"

Rectangle {
    color: "transparent"

    readonly property string titleText: "周易云音乐"
    readonly property int titleSize: 64
    readonly property string titleFamily: "幼圆"

    Item {
        id: titleRoot
        anchors.centerIn: parent
        width: titleMeasure.implicitWidth
        height: titleMeasure.implicitHeight + 2

        Text {
            id: titleMeasure
            visible: false
            text: titleText
            font.bold: true
            font.family: titleFamily
            font.pixelSize: titleSize
        }

        // 左半边：已完成
        Item {
            id: leftHalf
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            width: parent.width / 2
            clip: true

            // 边框
            OpacityMask {
                anchors.fill: parent

                source: Rectangle {
                    width: leftHalf.width
                    height: leftHalf.height
                    gradient: Gradient {
                        orientation: Gradient.Vertical
                        GradientStop { position: 0; color: BasicConfig.finishedLyricsBorderColor }
                        GradientStop { position: 1; color: BasicConfig.finishedLyricsBorderColor }
                    }
                }

                maskSource: Text {
                    x: 0
                    y: (leftHalf.height - height) / 2
                    text: titleText
                    font.bold: true
                    font.family: titleFamily
                    font.pixelSize: titleSize + 1
                    style: Text.Outline
                    styleColor: "white"
                    color: "white"
                }
            }

            // 主体
            OpacityMask {
                anchors.fill: parent

                source: Rectangle {
                    width: leftHalf.width
                    height: leftHalf.height
                    gradient: Gradient {
                        orientation: Gradient.Vertical
                        GradientStop { position: 0; color: BasicConfig.finishedLyricsUpColor }
                        GradientStop { position: 1; color: BasicConfig.finishedLyricsDownColor }
                    }
                }

                maskSource: Text {
                    x: 0
                    y: (leftHalf.height - height) / 2
                    text: titleText
                    font.bold: true
                    font.family: titleFamily
                    font.pixelSize: titleSize
                    color: "white"
                }
            }
        }

        // 右半边：未完成
        Item {
            id: rightHalf
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            width: parent.width / 2
            clip: true

            // 边框
            OpacityMask {
                anchors.fill: parent

                source: Rectangle {
                    width: rightHalf.width
                    height: rightHalf.height
                    gradient: Gradient {
                        orientation: Gradient.Vertical
                        GradientStop { position: 0; color: BasicConfig.unFinishedLyricsBorderColor }
                        GradientStop { position: 1; color: BasicConfig.unFinishedLyricsBorderColor }
                    }
                }

                maskSource: Text {
                    x: -rightHalf.x
                    y: (rightHalf.height - height) / 2
                    text: titleText
                    font.bold: true
                    font.family: titleFamily
                    font.pixelSize: titleSize + 1
                    style: Text.Outline
                    styleColor: "white"
                    color: "white"
                }
            }

            // 主体
            OpacityMask {
                anchors.fill: parent

                source: Rectangle {
                    width: rightHalf.width
                    height: rightHalf.height
                    gradient: Gradient {
                        orientation: Gradient.Vertical
                        GradientStop { position: 0; color: BasicConfig.unFinishedLyricsUpColor }
                        GradientStop { position: 1; color: BasicConfig.unFinishedLyricsDownColor }
                    }
                }

                maskSource: Text {
                    x: -rightHalf.x
                    y: (rightHalf.height - height) / 2
                    text: titleText
                    font.bold: true
                    font.family: titleFamily
                    font.pixelSize: titleSize
                    color: "white"
                }
            }
        }
    }
}
