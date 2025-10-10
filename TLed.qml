import QtQuick.Effects
import QtQuick.Shapes
import QtQuick
import TLed

TLedAbstract{
    id: root
    width: radius * 2 + 1
    height: width
    clip: false

    Rectangle {
        id: led
        anchors.centerIn: root
        z: led_inner.z + 1

        width: root.radius * 2 + 1
        height: width
        radius: width
        color: root.color

        antialiasing: true
    }

    Rectangle {
        id: led_inner
        anchors.centerIn: led

        width: root.radius * 2 - 4 + 1
        height: width
        radius: width
        color: root.glowColor

        antialiasing: true
    }

    Item {
        id: magiciane
        anchors.centerIn: led_inner
        width: 5 * led_inner.width
        height: width

        property var src: led_inner
        property string frag_url: "qrc:/shaders/led.frag.qsb"

        Item {
            id: container
            anchors.fill: magiciane

            ShaderEffectSource{
                anchors.centerIn: parent

                width: magiciane.src.width
                height: magiciane.src.height

                sourceItem: magiciane.src
                hideSource: true
                visible: true
            }
        }

        ShaderEffectSource{
            id: u_src
            anchors.fill: magiciane

            sourceItem: container
            hideSource: true
            visible: true
            opacity: root.brightness
        }

        ShaderEffect {
            id: s1

            x: container.x
            y: container.y

            width: magiciane.width
            height: magiciane.height

            property variant u_src: u_src
            property variant u_resolution: Qt.vector2d(u_src.width, u_src.height)
            property int samples: Math.max(1, 0.0625 * magiciane.src.width)
            property real brightness: root.brightness

            fragmentShader: magiciane.frag_url
        }

        ShaderEffect {
            id: s2

            x: container.x
            y: container.y

            width: magiciane.width
            height: magiciane.height

            property variant u_src: u_src
            property variant u_resolution: Qt.vector2d(u_src.width, u_src.height)
            property int samples: 0.125 * magiciane.src.width
            property real brightness: root.brightness

            fragmentShader: magiciane.frag_url
        }

        ShaderEffect {
            id: s3

            x: container.x
            y: container.y

            width: magiciane.width
            height: magiciane.height

            property variant u_src: u_src
            property variant u_resolution: Qt.vector2d(u_src.width, u_src.height)
            property int samples: 0.25 * magiciane.src.width
            property real brightness: root.brightness

            fragmentShader: magiciane.frag_url
        }

        ShaderEffect {
            id: s4

            x: container.x
            y: container.y

            width: magiciane.width
            height: magiciane.height

            property variant u_src: u_src
            property variant u_resolution: Qt.vector2d(u_src.width, u_src.height)
            property int samples: 0.5 * magiciane.src.width
            property real brightness: root.brightness

            fragmentShader: magiciane.frag_url
        }

        ShaderEffect {
            id: s5

            x: container.x
            y: container.y

            width: magiciane.width
            height: magiciane.height

            property variant u_src: u_src
            property variant u_resolution: Qt.vector2d(u_src.width, u_src.height)
            property int samples: magiciane.src.width
            property real brightness: root.brightness

            fragmentShader: magiciane.frag_url
        }

        ShaderEffect {
            id: s6

            x: container.x
            y: container.y

            width: magiciane.width
            height: magiciane.height

            property variant u_src: u_src
            property variant u_resolution: Qt.vector2d(u_src.width, u_src.height)
            property int samples: 2.0 * magiciane.src.width
            property real brightness: root.brightness

            fragmentShader: magiciane.frag_url
        }
    }
}
