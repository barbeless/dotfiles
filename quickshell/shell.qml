import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import Quickshell.Services.Notifications
import Quickshell.Services.Pipewire
import Quickshell.Widgets
import Quickshell.Networking
import "."
import "config.js" as Config

Scope {
  id:scopeid
  PanelWindow {
    screen: Quickshell.screens[0]
    id: topbar
    color: "Transparent"
    implicitHeight: 30
    exclusiveZone: implicitHeight / 1.2
    aboveWindows: false
    anchors {top: true; left: true; right: true}

    Rectangle {
      anchors.fill: parent
      color: Config.colors.bg
      layer.enabled: true
      layer.effect: MultiEffect {
	maskSource: holeItem
	maskEnabled: true
	maskInverted: true
      }
    }
    Clock {
      id: clock
      anchors.right: parent.right
      anchors.rightMargin: 8
      anchors.top: parent.top
      anchors.topMargin: 6
    }
    Discord {
      id: discord
      anchors.right: clock.left
      anchors.rightMargin: 8
      anchors.top: parent.top
      anchors.topMargin: 4
    }
    Volume {
      id: volume
      anchors.right: discord.left
      anchors.top: parent.top
      anchors.topMargin: 2
    }
    Network {
      id: network
      anchors.left: workspace.right
      anchors.leftMargin: 4
      anchors.top: parent.top
      anchors.topMargin: 4

    }
    WorkspacePanel {
      id: workspace
    anchors.top: parent.top
    anchors.topMargin: 6
    anchors.left: parent.left
    anchors.leftMargin: 8
    }
    }
//  PanelWindow {
//    screen: Quickshell.screens[1]
//    id: leftbar
//    color: "Transparent"
//    implicitWidth: 30
//    exclusiveZone: implicitWidth / 1.2
//    aboveWindows: false
//    anchors {top: true;left: true;bottom: true}
//    Rectangle{
//      anchors.fill: parent
//      color: Config.colors.bg
//    }
//  }
//  PanelWindow {
//    screen: Quickshell.screens[1]
//    id: bottombar
//    color: "Transparent"
//    implicitHeight: 10
//    exclusiveZone: implicitHeight / 1.2
//    aboveWindows: false
//    anchors {right: true;left: true;bottom: true}
//    Rectangle{
//      anchors.fill: parent
//      color: Config.colors.bg
//    }
//  }
//  PanelWindow {
//    screen: Quickshell.screens[1]
//    id: rightbar
//    color: "Transparent"
//    implicitWidth: 15
//    exclusiveZone: implicitWidth / 1.2
//    aboveWindows: false
//    anchors {top: true;right: true;bottom: true}
//    Rectangle{
//      anchors.fill: parent
//      color: Config.colors.bg
//    }
//  }
  }
