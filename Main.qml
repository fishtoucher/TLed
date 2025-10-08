import QtQuick
import QtQuick.Window
import TLed 1.0

Window {
    visible: true
    width: 500
    height: 300
    color: "#333"

    TLed{
        radius: 20
        color: "red"
        brightness: 0.0
        anchors.centerIn: parent
    }
}
