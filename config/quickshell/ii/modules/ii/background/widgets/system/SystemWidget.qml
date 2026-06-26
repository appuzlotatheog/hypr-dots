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
    configEntryName: "system"

    // Disable dragging on the desktop background
    draggable: false

    // Hide if configured to show only when locked
    visible: configEntry.enable && (!configEntry.showOnlyWhenLocked || GlobalStates.screenLocked)

    // Size settings (exact matches to MusicWidget for clean stacking)
    property real baseWidth: 340
    property real baseHeight: 125
    implicitWidth: baseWidth * (configEntry.scale || 1.0)
    implicitHeight: baseHeight * (configEntry.scale || 1.0)
    width: implicitWidth
    height: implicitHeight

    // Shadow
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
        radius: Appearance.rounding.normal
        clip: true

        RowLayout {
            anchors.fill: parent
            anchors.margins: 12
            spacing: 16

            // Arch Linux Logo in Nothing Red
            Item {
                id: logoContainer
                Layout.preferredWidth: 68
                Layout.preferredHeight: 68
                Layout.alignment: Qt.AlignVCenter

                Image {
                    id: archLogo
                    anchors.fill: parent
                    source: "file:///usr/share/pixmaps/archlinux-logo.svg"
                    fillMode: Image.PreserveAspectFit
                    antialiasing: true
                    smooth: true
                }

                ColorOverlay {
                    anchors.fill: archLogo
                    source: archLogo
                    color: Appearance.colors.colPrimary // Nothing Red accent!
                }
            }

            // Resource Dials
            RowLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 8
                Layout.alignment: Qt.AlignVCenter

                ResourceDial {
                    label: "CPU"
                    value: ResourceUsage.cpuUsage
                }

                ResourceDial {
                    label: "RAM"
                    value: ResourceUsage.memoryUsedPercentage
                }

                ResourceDial {
                    label: Battery.available ? "BAT" : "SWAP"
                    value: Battery.available ? Battery.percentage : ResourceUsage.swapUsedPercentage
                }
            }
        }
    }

    // Custom reusable dial component styled for Nothing OS
    component ResourceDial: ColumnLayout {
        required property string label
        required property real value
        spacing: 4
        Layout.fillWidth: true

        CircularProgress {
            Layout.alignment: Qt.AlignHCenter
            implicitSize: 52
            lineWidth: 3
            value: parent.value
            colPrimary: Appearance.colors.colPrimary // Nothing Red accent!
            colSecondary: ColorUtils.transparentize(Appearance.colors.colSecondaryContainer, 0.5)

            // Percentage Text inside the ring (monospaced dot-matrix font)
            StyledText {
                anchors.centerIn: parent
                font.family: "Ndot 57"
                font.pixelSize: 12
                color: Appearance.colors.colOnLayer0
                text: `${Math.round(parent.value * 100)}`
            }
        }

        StyledText {
            Layout.alignment: Qt.AlignHCenter
            font.pixelSize: 9
            font.weight: Font.DemiBold
            color: Appearance.colors.colSubtext
            text: parent.label
        }
    }
}
