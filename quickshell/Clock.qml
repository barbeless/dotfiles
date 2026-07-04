import Quickshell
import QtQuick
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
//  Rectangle{
//  implicitWidth: main.implicitWidth
//  implicitHeight: 34
//  color: "#3c4841"
//  radius: height / 3

  Text{
    id: hour
    anchors.right: parent.right
    color: Config.colors.orange
    font{
      family: Config.font.family
      pixelSize: 14
      bold: true
    }
    text: Qt.formatDateTime(clock.date," | HH:mm")
  }
  Text{
    id: dates
    anchors.right: hour.left 
    color: Config.colors.purple
    font{
      family: Config.font.family
      pixelSize: 14
      bold: true
    }
    text: Qt.formatDateTime(clock.date,"dddd MM")
  }
}
