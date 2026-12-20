 import Quickshell.Hyprland
 import QtQuick
 import "config.js" as Config

 Item {
   id: item
   implicitWidth: 20
   implicitHeight: 20

   readonly property bool discordFocused:
   (Hyprland.activeToplevel?.lastIpcObject?.class || "").toLowerCase().includes("discord")

   onDiscordFocusedChanged: {
     Notification.discordFocused = discordFocused;
     if (discordFocused) Notification.clearDiscordUnread();
   }

     Text {
       anchors.centerIn: parent
       text: "󰙯" // your discord glyph
       color: Notification.discordUnread > 0 ? Config.colors.red : Config.colors.aqua

       Behavior on color {
	 ColorAnimation {duration: 150}
      }

       font {
	 family: Config.font.family
	 pixelSize: 16
	 bold: true
       }
     }

     MouseArea {
       anchors.fill: parent
       onClicked: Notification.clearDiscordUnread()
     }
   }
