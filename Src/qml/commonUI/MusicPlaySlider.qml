import QtQuick 2.15
import QtQuick.Controls 2.15

Slider {
    id: slider
    width: 200
    from: 0
    to: 10

    background: Rectangle {
        x: 0
        y: (slider.height - height) / 2
        width: slider.availableWidth
        height: slider.height / 2
        radius: height / 2
        color: "#2b2b30"
        clip: true

        Rectangle {
            width: slider.visualPosition * parent.width
            height: parent.height
            radius: parent.radius
            color: "#eb4d44"
        }
    }

    handle: Rectangle {
        x: slider.leftPadding + slider.visualPosition * (slider.availableWidth - width)
        y: (slider.height - height) / 2
        width: 14
        height: 14
        radius: width / 2
        color: slider.pressed ? "#ffffff" : "#dddddd"
    }
}
