import QtQuick 2.15
import QtQuick.Controls 2.15
import "./../basic"

Item {
    id: musicPlayRadioButtonRoot
    width: 155
    height: 25

    property bool enabledState: true
    property string contentText: ""
    property alias checked: radioBtn.checked
    property bool showIcon: false
    property string vipText: "VIP开通"
    property color outerCircleColor: "#dadada"
    property color innerCircleColor: "#cecece"
    property color rightRectColor: "#dadada"
    property color textColor: "#f8f9f9"

    // Qt 6 下更推荐同父项自动互斥；如果你确实需要跨父项分组，再单独改成 ButtonGroup
    property bool autoExclusive: true

    implicitWidth: radioBtn.implicitWidth
    implicitHeight: radioBtn.implicitHeight

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.NoButton
        cursorShape: enabledState ? Qt.PointingHandCursor : Qt.ForbiddenCursor
    }

    RadioButton {
        id: radioBtn
        anchors.fill: parent

        text: musicPlayRadioButtonRoot.contentText
        enabled: musicPlayRadioButtonRoot.enabledState
        autoExclusive: musicPlayRadioButtonRoot.autoExclusive

        indicator: Rectangle {
            implicitWidth: 24
            implicitHeight: 24
            radius: width / 2
            color: "transparent"
            border.width: 1

            border.color: radioBtn.checked
                          ? (musicPlayRadioButtonRoot.enabledState ? "#eb4d44"
                                                             : "#532426")
                          : (musicPlayRadioButtonRoot.enabledState
                             ? (radioBtn.hovered ? "white" : "#707074")
                             : "#707074")

            Rectangle {
                anchors.fill: parent
                anchors.margins: 5
                radius: width / 2
                visible: radioBtn.checked
                color: musicPlayRadioButtonRoot.enabledState ? "#eb4d44" : "#532426"
            }
        }

        contentItem: Item {
            implicitWidth: textItem.implicitWidth
                         + (vipIcon.visible ? vipIcon.width + 5 : 0)
            implicitHeight: Math.max(24, textItem.implicitHeight)

            Text {
                 x: radioBtn.indicator.width + 3
                id: textItem
                text: radioBtn.text
                color: musicPlayRadioButtonRoot.enabledState ? "#ddd" : "#707074"
                font.pixelSize: 18
                font.family: "黑体"
                verticalAlignment: Text.AlignVCenter
                anchors.verticalCenter: parent.verticalCenter
            }

            MusicPlayVipIconItem {
                id: vipIcon
                width: 50
                height: 20
                visible: musicPlayRadioButtonRoot.showIcon
                anchors.left: textItem.right
                anchors.leftMargin: 5
                anchors.verticalCenter: parent.verticalCenter

                outerCircleColor: musicPlayRadioButtonRoot.outerCircleColor
                innerCircleColor: musicPlayRadioButtonRoot.innerCircleColor
                rightRectColor: musicPlayRadioButtonRoot.rightRectColor
                textColor: musicPlayRadioButtonRoot.textColor
                text: musicPlayRadioButtonRoot.vipText
            }
        }

        spacing: 10
    }
}
