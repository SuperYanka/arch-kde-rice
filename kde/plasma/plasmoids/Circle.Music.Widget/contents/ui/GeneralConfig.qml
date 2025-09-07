import QtQuick
import QtQuick.Controls
import QtQuick.Layouts 1.2
import Qt.labs.platform
import org.kde.plasma.core 2.0 as PlasmaCore

Item {
    id: configRoot

    signal configurationChanged

    property alias cfg_colorGeneral: colorDialog.color

    ColorDialog {
        id: colorDialog
    }

    ColumnLayout {
        spacing: units.smallSpacing * 2
        GridLayout{
            columns: 2
            Label {
                Layout.minimumWidth: configRoot.width/2
                text: i18n("Color:")
                horizontalAlignment: Label.AlignRight
            }
            Item {
                width: 64
                height: 24
                opacity: checkColorCustom.checked ? 1.0 : 0.2
                Rectangle {
                    width: 64
                    radius: 4
                    height: 24
                    border.color: "black"
                    opacity: 0.5
                    color: "transparent"
                    border.width: 2
                }
                Rectangle {
                    color: colorDialog.color
                    border.color: "#B3FFFFFF"
                    border.width: 1
                    width: 64
                    radius: 4
                    height: 24
                    MouseArea {
                        anchors.fill: parent
                        enabled: checkColorCustom.checked
                        onClicked: {
                            colorDialog.open()
                        }
                    }
                }
            }
        }
    }
}
