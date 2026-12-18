import QtQuick
import Quickshell.Services.UPower
import Caelestia.Config
import qs.components
import qs.services

// Outlines the inner edge of the border when the battery is low. Pulses while
// discharging; stays dim and steady while charging (if enabled).
StyledRect {
    id: root

    required property bool fullscreen

    readonly property var conf: GlobalConfig.general.battery.borderWarning
    readonly property bool low: conf.enabled && UPower.displayDevice.isLaptopBattery && UPower.displayDevice.ready && UPower.displayDevice.percentage * 100 <= conf.level && !fullscreen
    readonly property bool urgent: low && UPower.onBattery
    readonly property bool shown: urgent || (low && conf.showWhileCharging)

    color: "transparent"
    border.width: 4
    border.color: Colours.palette.m3error
    visible: opacity > 0
    opacity: urgent ? 1 : shown ? conf.chargingOpacity : 0

    onUrgentChanged: if (!urgent)
        border.width = 4

    Behavior on opacity {
        Anim {}
    }

    SequentialAnimation on border.width {
        running: root.urgent
        loops: Animation.Infinite

        NumberAnimation {
            to: 8
            duration: 900
            easing.type: Easing.InOutSine
        }
        NumberAnimation {
            to: 4
            duration: 900
            easing.type: Easing.InOutSine
        }
    }
}
