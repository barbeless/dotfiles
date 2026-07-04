import Quickshell
import Quickshell.Networking
import QtQuick
import QtQuick.Effects
import "config.js" as Config

Item {
  id: network
  implicitWidth: icon.width
  implicitHeight: icon.height
  readonly property var wiredDevice: {
    for (const dev of Networking.devices.values) {
      if (dev.hasLink !== undefined) return dev;
    }
    return null;
  }

  readonly property string networkStatus: (wiredDevice?.hasLink ?? false) ? "yes" : "no"

  Image {
    id: icon
    source: "./images/ethernet.svg"
    sourceSize: Qt.size(20,20)
    height: 20
    width: 20
    opacity: 0
  }

  MultiEffect {
    source: icon
    anchors.fill: icon
    colorization: 1.0
    brightness: 0.9
    colorizationColor: networkStatus === "yes" ? Config.colors.aqua : Config.colors.red
    visible: networkStatus === "yes" ? false : true
  }
}
