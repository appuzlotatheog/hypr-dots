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
    configEntryName: "nothingFacts"
    draggable: false
    visible: configEntry.enable && (!configEntry.showOnlyWhenLocked || GlobalStates.screenLocked)

    // Standard card size (340x125)
    property real baseWidth: 340
    property real baseHeight: 125
    implicitWidth: baseWidth * (configEntry.scale || 1.0)
    implicitHeight: baseHeight * (configEntry.scale || 1.0)
    width: implicitWidth
    height: implicitHeight

    // Facts Database
    readonly property var factsList: [
        "The first computer bug was a real moth found trapped in a relay by Grace Hopper in 1947.",
        "The first hard drive, the IBM Model 350 in 1956, weighed over a ton and held just 5MB of data.",
        "NASA's Apollo 11 guidance computer had only 4KB of RAM, less than a modern car key fob.",
        "CAPTCHA stands for 'Completely Automated Public Turing test to tell Computers and Humans Apart'.",
        "Linux runs 100% of the world's top 500 fastest supercomputers.",
        "The first website ever created went live on August 6, 1991, and is still online today.",
        "Arch Linux was created by Judd Vinet in 2002, inspired by Slackware and CRUX.",
        "QML was designed by Nokia for the Qt framework to describe user interfaces declaratively.",
        "The word 'computer' originally referred to human beings who performed calculations by hand.",
        "HP, Google, Microsoft, and Apple all started their journeys inside residential garages."
    ]

    property int currentFactIndex: 0
    readonly property string currentFactText: factsList[currentFactIndex]

    function nextFact() {
        fadeAnim.stop();
        fadeAnim.start();
    }

    SequentialAnimation {
        id: fadeAnim
        NumberAnimation { target: factTextLabel; property: "opacity"; to: 0; duration: 250; easing.type: Easing.InOutQuad }
        ScriptAction {
            script: {
                root.currentFactIndex = (root.currentFactIndex + 1) % root.factsList.length;
            }
        }
        NumberAnimation { target: factTextLabel; property: "opacity"; to: 1; duration: 250; easing.type: Easing.InOutQuad }
    }

    // Auto rotate every 10 minutes
    Timer {
        interval: 600000
        running: true
        repeat: true
        onTriggered: root.nextFact()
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

        // Click to change fact
        MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: root.nextFact()
        }

        RowLayout {
            anchors.fill: parent
            anchors.margins: 14
            spacing: 16

            // Red Glowing Lightbulb Icon
            Item {
                Layout.preferredWidth: 42
                Layout.preferredHeight: 42
                Layout.alignment: Qt.AlignVCenter

                Rectangle {
                    anchors.fill: parent
                    radius: width / 2
                    color: ColorUtils.transparentize(Appearance.colors.colPrimary, 0.85)
                    border.color: ColorUtils.transparentize(Appearance.colors.colPrimary, 0.7)
                    border.width: 1

                    MaterialSymbol {
                        anchors.centerIn: parent
                        text: "lightbulb"
                        iconSize: 22
                        color: Appearance.colors.colPrimary // Nothing Red!
                    }
                }
            }

            // Facts Text Section
            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 4

                // Header
                StyledText {
                    font.family: "Ndot 57"
                    font.pixelSize: 9
                    font.weight: Font.Bold
                    color: Appearance.colors.colPrimary // Nothing Red header!
                    text: Translation.tr("FUN FACTS")
                }

                // Fact Content
                StyledText {
                    id: factTextLabel
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    font.pixelSize: 11
                    font.weight: Font.Normal
                    font.family: Appearance.font.family.main
                    color: Appearance.colors.colOnLayer0
                    wrapMode: Text.Wrap
                    elide: Text.ElideRight
                    text: root.currentFactText
                }
            }
        }
    }
}
