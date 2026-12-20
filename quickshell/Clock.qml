import Quickshell
import QtQuick
import QtQuick.Controls
import "config.js" as Config

Item {
  id: main
  implicitWidth: dates.implicitWidth + hour.implicitWidth
  implicitHeight: 20
  width: implicitWidth
  height: implicitHeight

  SystemClock {
    id: clock
    precision: SystemClock.Seconds
  }

  Text {
    id: hour
    anchors.right: parent.right
    color: Config.colors.orange
    font {
      family: Config.font.family
      pixelSize: 14
      bold: true
    }
    text: Qt.formatDateTime(clock.date, " | HH:mm")
  }

  Text {
    id: dates
    anchors.right: hour.left
    color: Config.colors.purple
    font {
      family: Config.font.family
      pixelSize: 14
      bold: true
    }
    text: Qt.formatDateTime(clock.date, "dddd dd")

    MouseArea {
      anchors.fill: parent
      cursorShape: Qt.PointingHandCursor
      onClicked: {
        if (!popup.visible) {
          // reset to the current month each time it opens
          popup.viewMonth = clock.date.getMonth()
          popup.viewYear = clock.date.getFullYear()
        }
        popup.visible = !popup.visible
      }
    }
  }

  PopupWindow {
    id: popup
    visible: false
    color: "transparent"

    property int viewMonth: clock.date.getMonth()
    property int viewYear: clock.date.getFullYear()

    // Anchor to the bottom-right corner of the clock, grow down and to the left.
    // For a bar at the bottom of the screen use Edges.Top / Edges.Top | Edges.Left instead.
    anchor.item: main
    anchor.edges: Edges.Bottom | Edges.Right
    anchor.gravity: Edges.Bottom | Edges.Left

    implicitWidth: 260
    implicitHeight: 250

    Rectangle {
      anchors.fill: parent
      anchors.topMargin: 6
      color: "#3c4841"
      radius: 10
      border.width: 1
      border.color: Config.colors.purple

      Column {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 6

        // Header: < Month Year >
        Item {
          width: parent.width
          height: 24

          Text {
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            text: "‹"
            color: Config.colors.orange
            font { family: Config.font.family; pixelSize: 18; bold: true }
            MouseArea {
              anchors.fill: parent
              anchors.margins: -6
              onClicked: {
                if (popup.viewMonth === 0) { popup.viewMonth = 11; popup.viewYear-- }
                else popup.viewMonth--
              }
            }
          }

          Text {
            anchors.centerIn: parent
            text: Qt.locale().monthName(popup.viewMonth) + " " + popup.viewYear
            color: Config.colors.purple
            font { family: Config.font.family; pixelSize: 14; bold: true }
          }

          Text {
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            text: "›"
            color: Config.colors.orange
            font { family: Config.font.family; pixelSize: 18; bold: true }
            MouseArea {
              anchors.fill: parent
              anchors.margins: -6
              onClicked: {
                if (popup.viewMonth === 11) { popup.viewMonth = 0; popup.viewYear++ }
                else popup.viewMonth++
              }
            }
          }
        }

        DayOfWeekRow {
          width: parent.width
          locale: Qt.locale()
          delegate: Text {
            text: model.shortName
            horizontalAlignment: Text.AlignHCenter
            color: Config.colors.orange
            font { family: Config.font.family; pixelSize: 12; bold: true }
          }
        }

        MonthGrid {
          width: parent.width
          height: 170
          month: popup.viewMonth
          year: popup.viewYear
          locale: Qt.locale()

          delegate: Rectangle {
            required property var model
            readonly property bool isToday: model.day === clock.date.getDate()
              && model.month === clock.date.getMonth()
              && model.year === clock.date.getFullYear()

            radius: width / 2
            color: isToday ? Config.colors.purple : "transparent"

            Text {
              anchors.centerIn: parent
              text: model.day
              opacity: model.month === popup.viewMonth ? 1.0 : 0.25
              color: parent.isToday ? "#3c4841" : "white"
              font { family: Config.font.family; pixelSize: 12; bold: parent.isToday }
            }
          }
        }
      }
    }
  }
}
