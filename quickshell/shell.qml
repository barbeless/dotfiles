import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import QtQuick.Shapes
import Quickshell.Services.Notifications
import Quickshell.Services.Pipewire
import Quickshell.Widgets
import Quickshell.Networking
import "."
import "config.js" as Config

Scope {
  PanelWindow {
    screen: Quickshell.screens[0]
    id: exclu
    anchors {top:true ; left: true; right: true}
    implicitHeight: 30
    exclusiveZone: 30
    color: "transparent"
    mask: Region {}
  }

  PanelWindow {
    screen: Quickshell.screens[0]
    id: main
    anchors {top:true; bottom: true; left: true; right: true}
    color: "transparent"
    WlrLayershell.exclusionMode: ExclusionMode.Ignore
    WlrLayershell.keyboardFocus: (gamesPanel.open || launcherPanel.open) ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    mask: Region {
      item: bar
      Region {item: gamesPanel.hitArea}
      Region {item: launcherPanel.hitArea}
    }
    Rectangle {
      id: bar
      width: parent.width; height: 30
      color: Config.colors.bg
    }  
    Clock {
      id: clock
      anchors.right: parent.right
      anchors.rightMargin: 8
      anchors.verticalCenter: bar.verticalCenter
    }
    Discord {
      id: discord
      anchors.right: clock.left
      anchors.rightMargin: 8
      anchors.verticalCenter: bar.verticalCenter
    }
    Volume {
      id: volume
      anchors.right: discord.left
      anchors.top: parent.top
      anchors.topMargin: 2
    }
    WorkspacePanel {
      id: workspace
    anchors.top: parent.top
    anchors.topMargin: 8
    anchors.left: parent.left
    anchors.leftMargin: 8
    }
    IpcHandler {
      target: "games"
      function toggle(): void {gamesPanel.open = !gamesPanel.open}
    }
    IpcHandler {
      target: "launcher"
      function toggle():void {launcherPanel.open = !launcherPanel.open}
    }
    DropPanel {
      id: gamesPanel
      color: Config.colors.bg
      x: (main.width - width) / 2
      y: bar.height -1 
      onOpenChanged: if (open) Qt.callLater(games.focusSearch)
      Games {
	id:games
	onClose: gamesPanel.open = false
      }
    }
    DropPanel {
      id: launcherPanel
      color: Config.colors.bg
      x: (main.width - width) / 2
      y: bar.height -1
      onOpenChanged: if (open) Qt.callLater(launcher.focusSearch)

      AppLauncher {id: launcher
      onClose: launcherPanel.open = false}
    }
  }
}
