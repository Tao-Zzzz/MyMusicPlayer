import QtQuick
import QtQuick.Controls
import Qt5Compat.GraphicalEffects

import "./../basic"
import "../commonUI"
import "../title"

Rectangle {
    id: btnRoot
    property bool isSelected: false
    property bool hovered: false
    property string leftIcon: ""
    property string text: ""
    property string rightIcon: ""

    color: isSelected ? "#e84f50" : "transparent"
    onIsSelectedChanged: color = isSelected ? "#e84f50" : "transparent"

    Item {
        id: leftIconItem
        anchors.left: parent.left
        anchors.leftMargin: 10
        anchors.verticalCenter: parent.verticalCenter
        width: iconLeftImg.implicitWidth
        height: iconLeftImg.implicitHeight
        visible: leftIcon !== ""

        Image {
            id: iconLeftImg
            anchors.fill: parent
            source: leftIcon
            visible: !(btnRoot.isSelected || btnRoot.hovered)
        }

        ColorOverlay {
            anchors.fill: iconLeftImg
            source: iconLeftImg
            color: "white"
            visible: btnRoot.isSelected || btnRoot.hovered
        }
    }

    Label {
        id: textLabel
        text: btnRoot.text
        color: "white"
        font.pixelSize: 20
        font.family: BasicConfig.commFont
        anchors.left: leftIconItem.right
        anchors.leftMargin: 10
        anchors.verticalCenter: parent.verticalCenter
    }

    Item {
        id: rightIconItem
        anchors.left: textLabel.right
        anchors.leftMargin: 10
        anchors.verticalCenter: parent.verticalCenter
        width: iconRightImg.implicitWidth
        height: iconRightImg.implicitHeight
        visible: rightIcon !== ""

        Image {
            id: iconRightImg
            anchors.fill: parent
            source: rightIcon
            visible: !(btnRoot.isSelected || btnRoot.hovered)
        }

        ColorOverlay {
            anchors.fill: iconRightImg
            source: iconRightImg
            color: btnRoot.isSelected ? "white" : "#e84f50"
            visible: btnRoot.isSelected || btnRoot.hovered
        }

        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onEntered: cursorShape = Qt.PointingHandCursor
            onExited: cursorShape = Qt.ArrowCursor
        }
    }
}
