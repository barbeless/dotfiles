import Quickshell
import Quickshell.Services.Pipewire
import QtQuick
import QtQuick.Layouts
import "config.js" as Config

Item {
  id: root  

    implicitWidth: volumeChanging ? 100 : textid.implicitWidth + 15
    implicitHeight: 20

    property bool volumeChanging: false

    Timer{
      id: hideTimer
      interval: 1000
      onTriggered:  root.volumeChanging = false
    }

    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink]
    }

    Connections {
      target: Pipewire.defaultAudioSink?.audio
      function onVolumeChanged() {
	root.volumeChanging = true
	hideTimer.restart()
      }
    }

    property string volumeIcon: {
        const audio = Pipewire.defaultAudioSink?.audio

        if (!audio || audio.muted)
            return "󰖁"

        if (audio.volume < 0.33)
            return "󰕿"

        if (audio.volume < 0.66)
            return "󰖀"

        return "󰕾"
    }

    Rectangle {
        anchors.fill: parent
        radius: height / 3
        color: "transparent"

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 10
	    anchors.rightMargin: 10

	    Text {
	      id:textid
                text: root.volumeIcon
                color: !Pipewire.defaultAudioSink?.audio || Pipewire.defaultAudioSink?.audio.muted ? Config.colors.red : Config.colors.blue
                font.pixelSize: 16
            }

	    Rectangle {
		visible: root.volumeChanging
                Layout.fillWidth: true
                implicitHeight: 10

                color: Config.colors.bgred
                radius: 12
		
                Rectangle {
                    anchors {
                        left: parent.left
                        top: parent.top
                        bottom: parent.bottom
                    }

                    width: parent.width *
                           (Pipewire.defaultAudioSink?.audio?.volume ?? 0)

                    color: Config.colors.aqua
		    radius: parent.radius


		    Behavior on width {
		      NumberAnimation {duration: 150}
		    }
                }
            }
        }
    }
}
