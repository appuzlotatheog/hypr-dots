import QtQuick
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import Quickshell
import Quickshell.Io
import qs
import qs.services
import qs.modules.common
import qs.modules.common.functions
import qs.modules.common.widgets
import qs.modules.ii.background.widgets

AbstractBackgroundWidget {
    id: root
    configEntryName: "nothingBattery"
    draggable: false
    visible: configEntry.enable && (!configEntry.showOnlyWhenLocked || GlobalStates.screenLocked)

    // Standard circular widget size (125x125)
    property real baseWidth: 125
    property real baseHeight: 125
    implicitWidth: baseWidth * (configEntry.scale || 1.0)
    implicitHeight: baseHeight * (configEntry.scale || 1.0)
    width: implicitWidth
    height: implicitHeight

    // Battery values
    readonly property real batteryLevel: Battery.available ? Battery.percentage : 1.0
    readonly property bool isCharging: Battery.available ? Battery.charging : false

    StyledDropShadow {
        target: backgroundShape
        visible: configEntry.frostedGlass
    }

    Rectangle {
        id: backgroundShape
        anchors.fill: parent
        color: configEntry.frostedGlass ? ColorUtils.transparentize(Appearance.colors.colLayer0, 0.45) : "transparent"
        border.color: configEntry.frostedGlass ? ColorUtils.mix(Appearance.colors.colOutlineVariant, Appearance.colors.colLayer0, 0.4) : "transparent"
        border.width: configEntry.frostedGlass ? 1 : 0
        radius: width / 2 // Perfect circle shape!
        clip: true

        // Pulsating animation when charging
        SequentialAnimation on opacity {
            running: root.isCharging
            loops: Animation.Infinite
            NumberAnimation { to: 0.6; duration: 1000; easing.type: Easing.InOutQuad }
            NumberAnimation { to: 1.0; duration: 1000; easing.type: Easing.InOutQuad }
        }

        // Circular Dot Dial (20 dots representing 5% each)
        Repeater {
            model: 20

            delegate: Rectangle {
                id: dotItem
                readonly property real angle: index * (360 / 20) - 90
                readonly property real rad: angle * Math.PI / 180
                readonly property real arcRadius: 42
                readonly property real centerX: backgroundShape.width / 2
                readonly property real centerY: backgroundShape.height / 2
                
                width: 6
                height: 6
                radius: 3
                
                // Position dots around the circle
                x: centerX + arcRadius * Math.cos(rad) - width / 2
                y: centerY + arcRadius * Math.sin(rad) - height / 2

                // Calculate if this dot is filled based on battery level
                readonly property bool filled: (index / 20.0) < root.batteryLevel

                color: filled ? Appearance.colors.colPrimary : ColorUtils.transparentize(Appearance.colors.colOnLayer0, 0.8)
                
                Behavior on color {
                    animation: Appearance.animation.elementMoveFast.colorAnimation.createObject(dotItem)
                }
            }
        }

        // Centermost content (percentage and charging icon)
        ColumnLayout {
            anchors.centerIn: parent
            spacing: 0

            RowLayout {
                spacing: 2
                Layout.alignment: Qt.AlignHCenter

                // Charging Bolt Icon
                MaterialSymbol {
                    visible: root.isCharging
                    text: "bolt"
                    iconSize: 12
                    color: Appearance.colors.colPrimary
                    Layout.alignment: Qt.AlignVCenter
                }

                // Numeric display in dot-matrix font
                StyledText {
                    font.family: "Ndot 57"
                    font.pixelSize: 22
                    color: Appearance.colors.colOnLayer0
                    text: `${Math.round(root.batteryLevel * 100)}`
                    Layout.alignment: Qt.AlignVCenter
                }
            }

            StyledText {
                Layout.alignment: Qt.AlignHCenter
                font.pixelSize: 8
                font.weight: Font.Bold
                color: Appearance.colors.colSubtext
                text: root.isCharging ? Translation.tr("CHARGING") : Translation.tr("BATTERY")
            }
        }
    }
}
