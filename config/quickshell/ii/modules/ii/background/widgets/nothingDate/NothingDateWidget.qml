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
    configEntryName: "nothingDate"
    draggable: false
    visible: configEntry.enable && (!configEntry.showOnlyWhenLocked || GlobalStates.screenLocked)

    // Standard circular widget size (125x125)
    property real baseWidth: 125
    property real baseHeight: 125
    implicitWidth: baseWidth * (configEntry.scale || 1.0)
    implicitHeight: baseHeight * (configEntry.scale || 1.0)
    width: implicitWidth
    height: implicitHeight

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

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 10
            spacing: 2
            Layout.alignment: Qt.AlignVCenter

            // Month Subtext (Top)
            StyledText {
                Layout.alignment: Qt.AlignHCenter
                font.pixelSize: 9
                font.weight: Font.DemiBold
                color: Appearance.colors.colSubtext
                text: Qt.locale().toString(DateTime.clock.date, "MMM").toUpperCase()
            }

            // Day of Month (Center)
            StyledText {
                Layout.alignment: Qt.AlignHCenter
                font.family: "Ndot 57"
                font.pixelSize: 36
                color: Appearance.colors.colPrimary // Nothing Red accent!
                text: Qt.locale().toString(DateTime.clock.date, "dd")
            }

            // Day of Week (Bottom)
            StyledText {
                Layout.alignment: Qt.AlignHCenter
                font.pixelSize: 9
                font.weight: Font.DemiBold
                color: Appearance.colors.colSubtext
                text: Qt.locale().toString(DateTime.clock.date, "dddd").toUpperCase()
            }
        }
    }
}
