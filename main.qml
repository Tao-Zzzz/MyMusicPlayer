import QtQuick 2.12
import QtQuick.Window 2.12
import "./Src/qml/basic"
import "./Src/qml/leftPage"
import "./Src/qml/commonUI"
import "./Src/qml/rightPage"
import "./Src/qml/playMusic"

MusicPlayWindow {
    id: window
    width: 1317
    height: 933
    visible: true
    title: "CloudMusic"
    bgColor: BasicConfig.mainBgColor
    //处理全局信号事件

    Component.onCompleted: {
        Qt.application.aboutToQuit.connect(function () {
            console.log("应用程序即将退出")
        })
    }

    //用于坐标映射到windows
    // Item {
    //     id: positionMapItem
    //     anchors.fill: parent
    // }


    //左边页面
    LeftPage {
        id: leftPage
        width: 255
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        color: BasicConfig.leftBgColor
    }

    //右侧页面
    RightPage {
        anchors.left: leftPage.right
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: parent.bottom
    }
    //底部
    PlayMusic {

    }

}
