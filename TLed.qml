import QtQuick.Effects
import QtQuick.Shapes
import QtQuick
import TLed

TLedAbstract{
    id: root
    width: 5 * (2 * radius + 1)
    height: width

    Rectangle {
        id: led
        anchors.centerIn: root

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
        anchors.fill: parent

        property var src: led_inner
        property string frag_url: "qrc:/shaders/led.frag.qsb"

        Item {
            id: container
            anchors.fill: magiciane
            z:300

            ShaderEffectSource{
                // anchors.centerIn: parent
                x: parent.x + 50
                y: parent.y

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
            hideSource: false
            visible: false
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
            property int samples: 0.0625 * magiciane.src.width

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
            property int samples: 0.125 * magiciane.src.width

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
            property int samples: 0.25 * magiciane.src.width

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
            property int samples: 0.5 * magiciane.src.width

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
            property int samples: magiciane.src.width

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
            property int samples: 2.0 * magiciane.src.width

            fragmentShader: magiciane.frag_url
        }
    }
}
