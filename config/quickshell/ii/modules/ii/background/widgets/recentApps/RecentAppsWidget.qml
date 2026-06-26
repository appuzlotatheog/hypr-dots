import QtQuick
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import qs
import qs.services
import qs.modules.common
import qs.modules.common.functions
import qs.modules.common.widgets
import qs.modules.ii.background.widgets

AbstractBackgroundWidget {
    id: root
    configEntryName: "recentApps"
    draggable: false
    visible: configEntry.enable && (!configEntry.showOnlyWhenLocked || GlobalStates.screenLocked)

    property real baseWidth: 340
    property real baseHeight: 90
    implicitWidth: baseWidth * (configEntry.scale || 1.0)
    implicitHeight: baseHeight * (configEntry.scale || 1.0)
    width: implicitWidth
    height: implicitHeight

    // Active Window History Tracking
    property var recentAppsList: [
        { appId: "zen-browser", name: "Zen Browser" },
        { appId: "kitty", name: "Terminal" },
        { appId: "code", name: "VS Code" },
        { appId: "spotify", name: "Spotify" },
        { appId: "discord", name: "Discord" }
    ]

    Connections {
        target: ToplevelManager
        function onActiveToplevelChanged() {
            var active = ToplevelManager.activeToplevel;
            if (active && active.appId) {
                var appId = active.appId.toLowerCase();
                // Filter out empty or system/panel IDs
                if (appId === "" || appId === "quickshell" || appId.includes("lockscreen") || appId.includes("panel")) return;

                // Create clean list
                var newList = root.recentAppsList.slice();
                // Remove if already in list
                var existingIndex = newList.findIndex(function(item) { return item.appId === appId; });
                if (existingIndex !== -1) {
                    newList.splice(existingIndex, 1);
                }
                
                // Add new focused app at the front
                var appName = active.appId;
                // Capitalize first letter of appName for prettier tooltips
                if (appName.length > 0) {
                    appName = appName.charAt(0).toUpperCase() + appName.slice(1);
                }
                newList.unshift({ appId: appId, name: appName });
                
                // Keep max 5 items
                if (newList.length > 5) {
                    newList = newList.slice(0, 5);
                }
                root.recentAppsList = newList;
            }
        }
    }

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

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 12
            spacing: 8

            // Header Section
            RowLayout {
                Layout.fillWidth: true
                
                StyledText {
                    font.family: "Ndot 57"
                    font.pixelSize: 9
                    font.weight: Font.DemiBold
                    color: Appearance.colors.colSubtext
                    text: Translation.tr("RECENT")
                }
                
                Item {
                    Layout.fillWidth: true
                }
            }

            // Grid of circle buttons
            RowLayout {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignHCenter
                spacing: 12

                Repeater {
                    model: root.recentAppsList

                    delegate: Rectangle {
                        width: 44
                        height: 44
                        radius: 22
                        color: mouseArea.containsMouse ? ColorUtils.transparentize(Appearance.colors.colOnLayer0, 0.15) : ColorUtils.transparentize(Appearance.colors.colLayer0, 0.3)
                        border.color: mouseArea.containsMouse ? Appearance.colors.colPrimary : ColorUtils.transparentize(Appearance.colors.colOutlineVariant, 0.5)
                        border.width: 1

                        Behavior on color {
                            animation: Appearance.animation.elementMoveFast.colorAnimation.createObject(this)
                        }

                        Image {
                            anchors.fill: parent
                            anchors.margins: 10
                            source: Quickshell.iconPath(AppSearch.guessIcon(modelData.appId), "image-missing")
                            fillMode: Image.PreserveAspectFit
                            antialiasing: true
                            smooth: true
                        }

                        MouseArea {
                            id: mouseArea
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                var appId = modelData.appId;
                                var entry = DesktopEntries.byId(appId) || DesktopEntries.heuristicLookup(appId);
                                if (entry) {
                                    entry.execute();
                                } else {
                                    Quickshell.execDetached([appId]);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
