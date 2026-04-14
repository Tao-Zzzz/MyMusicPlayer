import QtQuick 2.15
import QtQuick.Controls 2.15
import "../basic"

Item {


    //顶部标题区域
    TopTitle {
        id: titleArea
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        height: 60 * BasicConfig.hScale
    }

}
