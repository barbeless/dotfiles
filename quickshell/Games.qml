import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Controls
import "config.js" as Config

Item {
    id: root
    implicitWidth: 500
    implicitHeight: 400

    signal close()

    property var files: []
    property string query: ""
    property var filtered: files.filter(f =>
        baseName(f).toLowerCase().includes(query.toLowerCase()))

    function baseName(path) {
        return path.split("/").pop().replace(/\.appimage$/i, "")
    }

    function launch(path) {
        Quickshell.execDetached(["sh", "-c", "chmod +x \"$1\"; exec \"$1\"", "sh", path])
        root.close()
    }

    // called by shell.qml when the panel opens
    function focusSearch() {
        search.text = ""
        search.forceActiveFocus()
    }

    Process {
        running: true
        command: ["sh", "-c", "find \"$HOME/Games\" -maxdepth 3 -type f -iname '*.appimage' | sort"]
        stdout: StdioCollector {
            onStreamFinished: root.files = text.trim().split("\n").filter(l => l.length > 0)
        }
    }

    Column {
        x: 12; y: 12
        width: root.width - 24
        height: root.height - 24
        spacing: 8

        TextField {
            id: search
            width: parent.width
            color: Config.colors.fg
            font.pixelSize: 16
            background: Rectangle { color: Config.colors.bgred; radius: 6 }
            onTextChanged: { root.query = text; list.currentIndex = 0 }

            Keys.onEscapePressed: root.close()
            Keys.onDownPressed: list.incrementCurrentIndex()
            Keys.onUpPressed: list.decrementCurrentIndex()
            Keys.onReturnPressed: {
                if (root.filtered.length > 0)
                    root.launch(root.filtered[list.currentIndex])
            }
        }

        ListView {
            id: list
            width: parent.width
            height: parent.height - search.height - 8
            clip: true
            model: root.filtered
            currentIndex: 0

            delegate: Rectangle {
                required property string modelData
                required property int index
                width: list.width
                height: 36
                radius: 6
                color: ListView.isCurrentItem ? Config.colors.bgred : "transparent"

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 10
                    text: root.baseName(modelData)
                    color: Config.colors.fg
                    font.pixelSize: 15
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: root.launch(modelData)
                }
            }
        }
    }
    Keys.onEscapePressed: { console.log("escape"); root.close() }
Keys.onReturnPressed: {
    console.log("return", root.filtered.length)
    if (root.filtered.length > 0)
        root.launch(root.filtered[list.currentIndex])
}
}
