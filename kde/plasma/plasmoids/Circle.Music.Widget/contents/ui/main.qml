/*
SPDX-FileCopyrightText: zayronxio
SPDX-License-Identifier: GPL-3.0-or-later
*/
import QtQuick
import org.kde.plasma.plasmoid
import Qt5Compat.GraphicalEffects

PlasmoidItem {
    id: root
    width: 300
    height: 100

    preferredRepresentation: fullRepresentation
    Plasmoid.backgroundHints: "NoBackground"
    SourceMultimedia {
        id: multimedia
    }
    property color generalColor:  Plasmoid.configuration.colorGeneral
    property string artist: multimedia.trackName
    property string track: multimedia.trackName
    property bool isPlaying: multimedia.isPlaying

    Row {
        id: wrapper
        width: root.width
        height: root.height
        visible: isPlaying
        Item {
            id: album
            width: parent.height
            height: parent.height
            Rectangle {
                width: parent.width
                height: parent.height
                radius: height/2
                color: generalColor
                anchors.centerIn: parent
                Rectangle {
                    id: mask
                    width: parent.width*.9
                    height: parent.height*.9
                    radius: 100
                    visible: false
                    color: "black"
                    anchors.centerIn: parent
                }

                Image {
                    width: mask.width
                    height: mask.height
                    source: multimedia.cover
                    visible: !mpris2Model.currentPlayer?.artUrl ? false : true
                    anchors.centerIn: parent
                    layer.enabled: true
                    layer.effect: OpacityMask {
                        maskSource: mask
                    }
                }
            }
        }

        Column {
            width: parent.width - album.width
            height: parent.height*.6
            anchors.verticalCenter: parent.verticalCenter
            Text {
                id: textTrack
                width: parent.width
                height: parent.height/2
                anchors.left: parent.left
                anchors.leftMargin: height*.5
                text: track
                elide: Text.ElideRight
                font.bold: true
                font.pixelSize: height*.7
                color: generalColor
            }
            Text {
                width: parent.width
                height: parent.height/2
                anchors.left: parent.left
                anchors.leftMargin: height*.5
                font.pixelSize: height*.7
                text: artist
                elide: Text.ElideRight
                color: generalColor
            }

        }
    }
}
