import QtQuick
import QtQuick.Controls
import QtMultimedia

import "../basic"

Rectangle {
    id: progressSlider
    color: "#4d4d56"
    height: 8
    radius: height / 2

    required property var bindAudio
    required property real value
    required property int duration

    function formatTime(ms) {
        var totalSeconds = Math.floor(ms / 1000)
        var mins = Math.floor(totalSeconds / 60)
        var secs = totalSeconds % 60
        return (mins < 10 ? "0" + mins : "" + mins) + ":" + (secs < 10 ? "0" + secs : "" + secs)
    }

    Label {
        id: currentTimeLabel
        text: progressSlider.formatTime(progressSlider.value * progressSlider.duration)
        color: "white"
        font.pixelSize: 12
        font.family: "黑体"
        anchors.right: progressSlider.left
        anchors.rightMargin: 10
        anchors.verticalCenter: progressContentRect.verticalCenter
    }

    Label {
        id: maxTimeLabel
        text: progressSlider.formatTime(progressSlider.duration)
        color: "white"
        font.pixelSize: 12
        font.family: "黑体"
        anchors.left: progressSlider.right
        anchors.leftMargin: 5
        anchors.verticalCenter: progressContentRect.verticalCenter
    }

    Rectangle {
        id: progressContentRect
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        radius: height / 2
        color: "#b94d51"
        width: progressSlider.width * progressSlider.value
    }

    Rectangle {
        id: currentPosRect
        height: parent.height + 6
        width: height
        radius: width / 2
        visible: true
        anchors.right: progressContentRect.right
        anchors.rightMargin: -width / 2
        anchors.verticalCenter: progressContentRect.verticalCenter
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true

        onEntered: {
            currentPosRect.visible = true
            progressContentRect.color = "#e84f50"
            cursorShape = Qt.PointingHandCursor
        }

        onExited: {
            progressContentRect.color = "#b94d51"
            cursorShape = Qt.ArrowCursor
        }

        onPositionChanged: {
            if (pressed) {
                currentPosRect.visible = true
                progressContentRect.color = "#e84f50"
                let v = mouseX / progressSlider.width
                let value = v >= 1 ? 1 : (v <= 0 ? 0 : v)
                progressSlider.bindAudio.setPosition(value * duration)
            }
        }

        onClicked: {
            let v = mouseX / progressSlider.width
            let value = v >= 1 ? 1 : (v <= 0 ? 0 : v)
            progressSlider.bindAudio.setPosition(value * duration)
        }
    }
}
