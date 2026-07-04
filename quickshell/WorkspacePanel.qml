import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import "config.js" as Config

Item {
    id: root

    implicitHeight: 20
    implicitWidth: row.implicitWidth
    width: implicitWidth
    height: implicitHeight

    RowLayout {
        id: row

        Repeater {
            model: 8

            Text {
                property var ws:
                    Hyprland.workspaces.values.find(w => w.id === index + 1)

                property bool isActive:
                    Hyprland.focusedWorkspace?.id === index + 1

                text: index + 1

                color: isActive ? Config.colors.red : Config.colors.blue

                font {
                    family: Config.font.family
                    pixelSize: 14
                    bold: true
                }
            }
        }
    }
}
