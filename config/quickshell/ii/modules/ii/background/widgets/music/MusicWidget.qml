import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Services.Mpris
import qs
import qs.services
import qs.modules.common
import qs.modules.common.functions
import qs.modules.common.widgets
import qs.modules.ii.background.widgets
import Qt5Compat.GraphicalEffects
import QtQuick.Effects

AbstractBackgroundWidget {
    id: root
    configEntryName: "music"

    // Disable dragging on the desktop background
    draggable: false

    // Hide if configured to show only when locked
    visible: configEntry.enable && (!configEntry.showOnlyWhenLocked || GlobalStates.screenLocked)

    // Size settings
    property real baseWidth: 340
    property real baseHeight: 125
    implicitWidth: baseWidth * (configEntry.scale || 1.0)
    implicitHeight: baseHeight * (configEntry.scale || 1.0)
    width: implicitWidth
    height: implicitHeight

    // MPRIS Player binding
    readonly property MprisPlayer player: MprisController.activePlayer

    // Track information
    property var artUrl: player ? player.trackArtUrl : ""
    property string artDownloadLocation: Directories.coverArt
    property string artFileName: artUrl ? Qt.md5(artUrl) : ""
    property string artFilePath: artFileName ? `${artDownloadLocation}/${artFileName}` : ""
    property bool downloaded: false
    property string displayedArtFilePath: (root.downloaded && artFilePath) ? Qt.resolvedUrl(artFilePath) : ""

    onArtFilePathChanged: {
        if (!artUrl || artUrl.length == 0) {
            root.downloaded = false
            return;
        }
        coverArtDownloader.targetFile = artUrl 
        coverArtDownloader.artFilePath = artFilePath
        root.downloaded = false
        coverArtDownloader.running = true
    }

    Process {
        id: coverArtDownloader
        property string targetFile: root.artUrl
        property string artFilePath: root.artFilePath
        command: [ "bash", "-c", `[ -f '${artFilePath}' ] || curl -4 -sSL '${targetFile}' -o '${artFilePath}'` ]
        onExited: (exitCode, exitStatus) => {
            root.downloaded = true
        }
    }

    Timer { // Force position updates
        running: root.player && root.player.playbackState == MprisPlaybackState.Playing
        interval: Config.options.resources.updateInterval || 1000
        repeat: true
        onTriggered: {
            if (root.player) {
                root.player.positionChanged();
            }
        }
    }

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
            spacing: 12

            // Album Art Area
            Rectangle {
                id: artContainer
                visible: configEntry.showAlbumArt
                Layout.fillHeight: true
                implicitWidth: height
                radius: Appearance.rounding.verysmall
                color: ColorUtils.transparentize(Appearance.colors.colLayer1, 0.5)
                clip: true

                MaterialSymbol {
                    visible: root.displayedArtFilePath === ""
                    anchors.centerIn: parent
                    iconSize: 36
                    color: Appearance.colors.colSubtext
                    text: "music_note"
                }

                StyledImage {
                    visible: root.displayedArtFilePath !== ""
                    anchors.fill: parent
                    source: root.displayedArtFilePath
                    fillMode: Image.PreserveAspectCrop
                    cache: false
                    antialiasing: true
                }
            }

            // Track metadata & controls
            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 2

                StyledText {
                    Layout.fillWidth: true
                    font.pixelSize: Appearance.font.pixelSize.normal
                    font.weight: Font.DemiBold
                    color: Appearance.colors.colOnLayer0
                    elide: Text.ElideRight
                    text: root.player ? (StringUtils.cleanMusicTitle(root.player.trackTitle) || "Untitled") : Translation.tr("No active player")
                }

                StyledText {
                    Layout.fillWidth: true
                    font.pixelSize: Appearance.font.pixelSize.smaller
                    color: Appearance.colors.colSubtext
                    elide: Text.ElideRight
                    text: root.player ? (root.player.trackArtist || "Unknown Artist") : Translation.tr("Start playing music")
                }

                Item { Layout.fillHeight: true }

                // Playback Position / Progress bar
                Loader {
                    Layout.fillWidth: true
                    visible: configEntry.showProgress
                    Layout.preferredHeight: 6
                    sourceComponent: StyledProgressBar {
                        wavy: (root.player && root.player.isPlaying)
                        highlightColor: Appearance.colors.colPrimary
                        trackColor: Appearance.colors.colSecondaryContainer
                        value: (root.player && root.player.length > 0) ? root.player.position / root.player.length : 0
                    }
                }

                Item { Layout.fillHeight: true }

                // Controls row
                RowLayout {
                    visible: configEntry.showControls
                    spacing: 12
                    Layout.alignment: Qt.AlignHCenter
                    opacity: root.player ? 1.0 : 0.4
                    enabled: root.player !== null

                    RippleButton {
                        implicitWidth: 30
                        implicitHeight: 30
                        buttonRadius: 15
                        colBackground: "transparent"
                        colBackgroundHover: Appearance.colors.colLayer1Hover
                        colRipple: Appearance.colors.colLayer1Active
                        downAction: () => {
                            if (root.player) root.player.previous();
                        }
                        contentItem: MaterialSymbol {
                            iconSize: Appearance.font.pixelSize.large
                            anchors.centerIn: parent
                            color: Appearance.colors.colOnLayer0
                            text: "skip_previous"
                        }
                    }

                    RippleButton {
                        id: playPauseBtn
                        implicitWidth: 34
                        implicitHeight: 34
                        buttonRadius: 17
                        colBackground: (root.player && root.player.isPlaying) ? Appearance.colors.colPrimary : Appearance.colors.colSecondaryContainer
                        colBackgroundHover: (root.player && root.player.isPlaying) ? Appearance.colors.colPrimaryHover : Appearance.colors.colSecondaryContainerHover
                        colRipple: (root.player && root.player.isPlaying) ? Appearance.colors.colPrimaryActive : Appearance.colors.colSecondaryContainerActive
                        downAction: () => {
                            if (root.player) root.player.togglePlaying();
                        }
                        contentItem: MaterialSymbol {
                            iconSize: Appearance.font.pixelSize.large
                            anchors.centerIn: parent
                            color: (root.player && root.player.isPlaying) ? Appearance.colors.colOnPrimary : Appearance.colors.colOnSecondaryContainer
                            text: (root.player && root.player.isPlaying) ? "pause" : "play_arrow"
                        }
                    }

                    RippleButton {
                        implicitWidth: 30
                        implicitHeight: 30
                        buttonRadius: 15
                        colBackground: "transparent"
                        colBackgroundHover: Appearance.colors.colLayer1Hover
                        colRipple: Appearance.colors.colLayer1Active
                        downAction: () => {
                            if (root.player) root.player.next();
                        }
                        contentItem: MaterialSymbol {
                            iconSize: Appearance.font.pixelSize.large
                            anchors.centerIn: parent
                            color: Appearance.colors.colOnLayer0
                            text: "skip_next"
                        }
                    }
                }
            }
        }
    }
}
