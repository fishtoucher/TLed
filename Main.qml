import QtQuick
import QtQuick.Window
import TLed 1.0

Window {
    visible: true
    width: 500
    height: 300
    color: "#333"

    Row{
        x: 10
        y: 10
        spacing: 10

        Rectangle{
            width: 20
            height: 20
            radius: 180
        }


        Rectangle{
            width: 20
            height: 20
            radius: 360
        }

        Rectangle{
            width: 20
            height: 20
            radius: 10
        }
    }

    TLed{
        radius: 10
        color: "blue"
        glowColor: "white"
        brightness: 1.0
        anchors.centerIn: parent
    }
}
