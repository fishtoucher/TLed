import QtQuick
import QtQuick.Window
import QtQuick.Controls
import TLed

Window {
    visible: true
    width: 500
    height: 300
    color: "white"
    title: "TLed test"

    Timer {
        id: blinkTimer
        interval: 500
        repeat: true
        running: true
        property bool flag: false

        onTriggered: {
            flag = !flag;
            redLed.brightness = flag ? 0 : brightnessSlider.value
            greenLed.brightness = flag ? 0 : brightnessSlider2.value
            blueLed.brightness = flag ? 0 : brightnessSlider3.value
        }
    }

    Column{
        anchors.centerIn: parent

        Row{
            x: 10
            y: 10
            spacing: 10

            TLed{
                id: redLed
                radius: 6
                baseColor: "red"
                glowColor: "#D22730"    // neon red
                brightness: brightnessSlider.value
            }

            Slider {
                id: brightnessSlider
                width: 300
                from: 0.0
                to: 1.0
                value: 1.0
            }
        }

        Row{
            x: 10
            y: 10
            spacing: 10

            TLed{
                id: greenLed
                radius: 6
                baseColor: "green"
                glowColor: "#44D62C"    // neon green
                brightness: brightnessSlider2.value
            }

            Slider {
                id: brightnessSlider2
                width: 300
                from: 0.0
                to: 1.0
                value: 1.0
            }
        }

        Row{
            x: 10
            y: 10
            spacing: 10

            TLed{
                id: blueLed
                radius: 6
                baseColor: "blue"
                glowColor: "#4D4DFF"    // neon blue
                brightness: brightnessSlider3.value
            }

            Slider {
                id: brightnessSlider3
                width: 300
                from: 0.0
                to: 1.0
                value: 1.0
            }
        }
    }
}
