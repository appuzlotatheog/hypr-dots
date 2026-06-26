import QtQuick
import QtQuick.Controls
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
    configEntryName: "zenSearch"
    draggable: false
    visible: configEntry.enable && (!configEntry.showOnlyWhenLocked || GlobalStates.screenLocked)

    property real baseWidth: 340
    property real baseHeight: 50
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
        radius: height / 2 // Nothing Phone OS pill search bar shape!
        clip: true

        HoverHandler {
            id: hoverHandler
            onHoveredChanged: {
                if (typeof bgRoot !== "undefined") {
                    bgRoot.searchHovered = hovered;
                }
            }
        }

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 16
            anchors.rightMargin: 16
            spacing: 10

            MaterialSymbol {
                text: "search"
                iconSize: 20
                color: Appearance.colors.colPrimary // Nothing Red accent!
                Layout.alignment: Qt.AlignVCenter
            }

            TextField {
                id: searchInput
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignVCenter
                placeholderText: Translation.tr("Search with Zen...")
                color: Appearance.colors.colOnLayer0
                placeholderTextColor: ColorUtils.transparentize(Appearance.colors.colOnLayer0, 0.4)
                
                // Clear visual borders/backgrounds of standard textfield
                background: Item {}
                
                font {
                    family: Appearance.font.family.main
                    pixelSize: 13
                }
                
                selectByMouse: true
                
                onActiveFocusChanged: {
                    if (typeof bgRoot !== "undefined") {
                        bgRoot.searchActive = activeFocus;
                    }
                }

                onAccepted: {
                    if (text.trim() !== "") {
                        Quickshell.execDetached(["zen-browser", "--search", text]);
                        text = "";
                    }
                    focus = false;
                }

                // Press Escape to clear focus
                Keys.onEscapePressed: {
                    focus = false;
                }
            }
        }
    }
}
