import Quickshell
import Quickshell.Widgets
import QtQuick
import QtQuick.Controls
import "config.js" as Config

Item {
  id: root
  implicitWidth: 600
  implicitHeight: 460

  signal close()

  property string query: ""
  readonly property var apps: DesktopEntries.applications.values
    .filter(a => !a.noDisplay && a.name.toLowerCase().includes(query.toLowerCase()))
    .sort((a, b) => a.name.localeCompare(b.name))

  function focusSearch() {
    search.text = ""
    search.forceActiveFocus()
  }

  function launch(entry) {
    entry.execute()
    root.close()
  }

  Column {
    x: 12; y: 12
    width: root.width - 24
    height: root.height - 24
    spacing: 8

    TextField {
      id: search
      width: parent.width
      placeholderText: "Search apps…"
      color: Config.colors.fg
      font.pixelSize: 16
      background: Rectangle { color: Config.colors.bgred; radius: 6 }
      onTextChanged: { root.query = text; list.currentIndex = 0 }

      Keys.onEscapePressed: root.close()
      Keys.onDownPressed: list.incrementCurrentIndex()
      Keys.onUpPressed: list.decrementCurrentIndex()
      Keys.onReturnPressed: {
        if (root.apps.length > 0) root.launch(root.apps[list.currentIndex])
      }
    }

    ListView {
      id: list
      width: parent.width
      height: parent.height - search.height - 8
      clip: true
      model: root.apps
      currentIndex: 0

      delegate: Rectangle {
        id: row
        required property var modelData
        required property int index

        // "" when the icon can't be found, so no checkerboard
        readonly property string iconSrc: {
          const n = modelData.icon
          if (!n) return ""
          if (n.startsWith("/")) return "file://" + n
          return Quickshell.iconPath(n, true)
        }

        width: list.width
        height: 40
        radius: 6
        color: ListView.isCurrentItem ? Config.colors.bgred : "transparent"

        Item {
          x: 10
          width: 24; height: 24
          anchors.verticalCenter: parent.verticalCenter

          IconImage {
            anchors.fill: parent
            source: row.iconSrc
            visible: row.iconSrc !== ""
          }

          // fallback badge: first letter of the app name
          Rectangle {
            anchors.fill: parent
            radius: 6
            visible: row.iconSrc === ""
            color: Config.colors.red

            Text {
              anchors.centerIn: parent
              text: row.modelData.name.charAt(0).toUpperCase()
              color: Config.colors.bg
              font { pixelSize: 14; bold: true }
            }
          }
        }

        Text {
          x: 44
          anchors.verticalCenter: parent.verticalCenter
          text: row.modelData.name
          color: Config.colors.fg
          font.pixelSize: 15
        }

        MouseArea {
          anchors.fill: parent
          onClicked: root.launch(row.modelData)
        }
      }
    }
  }
}
