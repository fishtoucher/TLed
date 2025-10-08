import QtQuick.Effects
import QtQuick.Shapes
import QtQuick
import TLed

TLedAbstract{
    id: root
    width: 3 * (2 * radius + 1)
    height: width

    Rectangle {
        id: led
        anchors.centerIn: parent

        width: root.radius * 2 + 1
        height: width
        radius: root.radius

        color: root.color


        Rectangle {
            id: led_inner
            anchors.centerIn: parent

            width: root.radius * 2 - 4
            height: width
            radius: root.radius - 2

            color: root.color
        }
    }

    Item {
        id: magiciane
        anchors.fill: parent

        property var src: led
        property string frag_url: "qrc:/shaders/led.frag.qsb"

        Item {
            id: container
            anchors.fill: magiciane
            z:300

            ShaderEffectSource{
                x: (Math.max(magiciane.width - magiciane.src.width, 0.0) + 0.5) / 2.0
                y: (Math.max(magiciane.height - magiciane.src.height, 0.0) + 0.5) / 2.0

                width: magiciane.src.width
                height: magiciane.src.height

                sourceItem: magiciane.src
                samples: 16
                antialiasing: true
                smooth: true
            }
        }

        ShaderEffectSource{
            id: u_src
            anchors.fill: magiciane

            sourceItem: container
            hideSource: true
            visible: true
            samples: 16
        }

        ShaderEffect {
            id: s1

            x: container.x
            y: container.y
            z: -100

            width: magiciane.width
            height: magiciane.height

            property variant u_src: u_src
            property variant u_resolution: Qt.vector2d(u_src.width, u_src.height)
            property real radius: 1
            property int samples: 2

            fragmentShader: magiciane.frag_url
        }

        ShaderEffect {
            id: s2

            x: container.x
            y: container.y
            z: -101

            width: magiciane.width
            height: magiciane.height

            property variant u_src: u_src
            property variant u_resolution: Qt.vector2d(u_src.width, u_src.height)
            property real radius: 2
            property int samples: 4

            fragmentShader: magiciane.frag_url
        }

        ShaderEffect {
            id: s3

            x: container.x
            y: container.y
            z: -102

            width: magiciane.width
            height: magiciane.height

            property variant u_src: u_src
            property variant u_resolution: Qt.vector2d(u_src.width, u_src.height)
            property real radius: 5
            property int samples: 8

            fragmentShader: magiciane.frag_url
        }

        ShaderEffect {
            id: s4

            x: container.x
            y: container.y
            z: -103

            width: magiciane.width
            height: magiciane.height

            property variant u_src: u_src
            property variant u_resolution: Qt.vector2d(u_src.width, u_src.height)
            property real radius: 10
            property int samples: 16

            fragmentShader: magiciane.frag_url
        }

        ShaderEffect {
            id: s5

            x: container.x
            y: container.y
            z: -104

            width: magiciane.width
            height: magiciane.height

            property variant u_src: u_src
            property variant u_resolution: Qt.vector2d(u_src.width, u_src.height)
            property real radius: 20
            property int samples: 32

            fragmentShader: magiciane.frag_url
        }

        ShaderEffect {
            id: s6

            x: container.x
            y: container.y
            z: -105

            width: magiciane.width
            height: magiciane.height

            property variant u_src: u_src
            property variant u_resolution: Qt.vector2d(u_src.width, u_src.height)
            property real radius: 40
            property int samples: 64

            fragmentShader: magiciane.frag_url
        }
    }
}
