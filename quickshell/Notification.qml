pragma Singleton
import Quickshell
import Quickshell.Services.Notifications
import QtQuick

Singleton {
    id: root

    property int discordUnread: 0
    property bool discordFocused: false

    NotificationServer {
        id: notifServer
        keepOnReload: false
        bodySupported: true
        imageSupported: true

        onNotification: notif => {
            notif.tracked = true;

            if ((notif.appName || "").toLowerCase().includes("discord")) {
                root.discordUnread += 1;
            }
        }
    }

    function clearDiscordUnread() {
        root.discordUnread = 0;
    }
}
