import Quickshell
import Quickshell.Io
import QtQuick

PanelWindow {
    id: root

    implicitWidth: 270
    implicitHeight: 116
    color: "transparent"

    anchors {
        top: true
        right: true
    }

    margins {
        top: 16
        right: 16
    }

    property real usedGiB: 0
    property real totalGiB: 0
    property real usagePercent: 0
    property bool memoryAvailable: false

    function updateMemory() {
        const contents = memoryFile.text()
        const totalMatch = contents.match(/^MemTotal:\s+(\d+)/m)
        const availableMatch = contents.match(/^MemAvailable:\s+(\d+)/m)

        if (!totalMatch || !availableMatch) {
            memoryAvailable = false
            return
        }

        const totalKiB = Number(totalMatch[1])
        const availableKiB = Number(availableMatch[1])
        const usedKiB = totalKiB - availableKiB

        totalGiB = totalKiB / 1024 / 1024
        usedGiB = usedKiB / 1024 / 1024
        usagePercent = totalKiB > 0 ? usedKiB / totalKiB * 100 : 0
        memoryAvailable = true
    }

    FileView {
        id: memoryFile
        path: "/proc/meminfo"
        blockLoading: true
        onLoaded: root.updateMemory()
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: memoryFile.reload()
    }

    Rectangle {
        anchors.fill: parent
        radius: 12
        color: "#171d1e"
        border.color: "#354243"
        border.width: 1

        Text {
            x: 16
            y: 14
            text: "MEMORY"
            color: "#b3c2bf"
            font.pixelSize: 12
            font.weight: Font.DemiBold
        }

        Text {
            x: 196
            y: 14
            width: 56
            horizontalAlignment: Text.AlignRight
            text: root.memoryAvailable ? Math.round(root.usagePercent) + "%" : "--"
            color: "#91d8b5"
            font.pixelSize: 13
            font.weight: Font.DemiBold
        }

        Text {
            x: 16
            y: 38
            text: root.memoryAvailable
                ? root.usedGiB.toFixed(1) + " / " + root.totalGiB.toFixed(1) + " GB"
                : "Reading memory..."
            color: "#f1f5f2"
            font.pixelSize: 21
            font.weight: Font.DemiBold
        }

        Rectangle {
            x: 16
            y: 80
            width: 238
            height: 8
            radius: 4
            color: "#303a3a"

            Rectangle {
                width: parent.width * Math.max(0, Math.min(100, root.usagePercent)) / 100
                height: parent.height
                radius: parent.radius
                color: "#75c99f"
            }
        }
    }
}
