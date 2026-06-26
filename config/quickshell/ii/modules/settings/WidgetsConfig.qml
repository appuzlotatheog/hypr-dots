import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

ContentPage {
    forceWidth: true

    RowLayout {
        Layout.fillWidth: true
        spacing: 12
        Layout.topMargin: 10
        Layout.bottomMargin: 10

        StyledText {
            text: Translation.tr("Configure Widget:")
            font.weight: Font.DemiBold
            Layout.alignment: Qt.AlignVCenter
        }

        StyledComboBox {
            id: widgetTabBar
            Layout.fillWidth: true
            model: [
                Translation.tr("Music Widget"),
                Translation.tr("System Widget"),
                Translation.tr("Zen Search"),
                Translation.tr("Recent Apps"),
                Translation.tr("Calendar"),
                Translation.tr("Battery Grid"),
                Translation.tr("Fun Facts")
            ]
            currentIndex: 0
        }
    }

    ContentSection {
        visible: widgetTabBar.currentIndex === 0
        icon: "music_note"
        title: Translation.tr("Desktop Music Widget")

        ConfigSwitch {
            text: Translation.tr("Enable background music widget")
            checked: Config.options.background.widgets.music.enable
            onCheckedChanged: {
                Config.options.background.widgets.music.enable = checked;
            }
        }

        ConfigSwitch {
            text: Translation.tr("Show only when locked")
            checked: Config.options.background.widgets.music.showOnlyWhenLocked
            onCheckedChanged: {
                Config.options.background.widgets.music.showOnlyWhenLocked = checked;
            }
            enabled: Config.options.background.widgets.music.enable
        }

        ContentSubsection {
            title: Translation.tr("Music Customization")
            enabled: Config.options.background.widgets.music.enable

            ConfigSwitch {
                text: Translation.tr("Show Album Art")
                checked: Config.options.background.widgets.music.showAlbumArt
                onCheckedChanged: {
                    Config.options.background.widgets.music.showAlbumArt = checked;
                }
            }

            ConfigSwitch {
                text: Translation.tr("Show Playback Controls")
                checked: Config.options.background.widgets.music.showControls
                onCheckedChanged: {
                    Config.options.background.widgets.music.showControls = checked;
                }
            }

            ConfigSwitch {
                text: Translation.tr("Show Playback Progress")
                checked: Config.options.background.widgets.music.showProgress
                onCheckedChanged: {
                    Config.options.background.widgets.music.showProgress = checked;
                }
            }

            ConfigSwitch {
                text: Translation.tr("Enable Frosted Glass Background")
                checked: Config.options.background.widgets.music.frostedGlass
                onCheckedChanged: {
                    Config.options.background.widgets.music.frostedGlass = checked;
                }
            }

            ConfigSpinBox {
                icon: "aspect_ratio"
                text: Translation.tr("Widget Scale (x100)")
                value: Math.round(Config.options.background.widgets.music.scale * 100)
                from: 50
                to: 200
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.music.scale = value / 100.0;
                }
            }

            ConfigSpinBox {
                icon: "location_on"
                text: Translation.tr("Position X (px)")
                value: Math.round(Config.options.background.widgets.music.x)
                from: 0
                to: 3840
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.music.x = value;
                }
            }

            ConfigSpinBox {
                icon: "location_on"
                text: Translation.tr("Position Y (px)")
                value: Math.round(Config.options.background.widgets.music.y)
                from: 0
                to: 2160
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.music.y = value;
                }
            }
        }
    }

    ContentSection {
        visible: widgetTabBar.currentIndex === 1
        icon: "memory"
        title: Translation.tr("Desktop System Widget")

        ConfigSwitch {
            text: Translation.tr("Enable system resource widget")
            checked: Config.options.background.widgets.system.enable
            onCheckedChanged: {
                Config.options.background.widgets.system.enable = checked;
            }
        }

        ConfigSwitch {
            text: Translation.tr("Show only when locked")
            checked: Config.options.background.widgets.system.showOnlyWhenLocked
            onCheckedChanged: {
                Config.options.background.widgets.system.showOnlyWhenLocked = checked;
            }
            enabled: Config.options.background.widgets.system.enable
        }

        ContentSubsection {
            title: Translation.tr("System Customization")
            enabled: Config.options.background.widgets.system.enable

            ConfigSwitch {
                text: Translation.tr("Enable Frosted Glass Background")
                checked: Config.options.background.widgets.system.frostedGlass
                onCheckedChanged: {
                    Config.options.background.widgets.system.frostedGlass = checked;
                }
            }

            ConfigSpinBox {
                icon: "aspect_ratio"
                text: Translation.tr("Widget Scale (x100)")
                value: Math.round(Config.options.background.widgets.system.scale * 100)
                from: 50
                to: 200
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.system.scale = value / 100.0;
                }
            }

            ConfigSpinBox {
                icon: "location_on"
                text: Translation.tr("Position X (px)")
                value: Math.round(Config.options.background.widgets.system.x)
                from: 0
                to: 3840
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.system.x = value;
                }
            }

            ConfigSpinBox {
                icon: "location_on"
                text: Translation.tr("Position Y (px)")
                value: Math.round(Config.options.background.widgets.system.y)
                from: 0
                to: 2160
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.system.y = value;
                }
            }
        }
    }

    ContentSection {
        visible: widgetTabBar.currentIndex === 2
        icon: "search"
        title: Translation.tr("Zen Browser Search Widget")

        ConfigSwitch {
            text: Translation.tr("Enable Zen search widget")
            checked: Config.options.background.widgets.zenSearch.enable
            onCheckedChanged: {
                Config.options.background.widgets.zenSearch.enable = checked;
            }
        }

        ConfigSwitch {
            text: Translation.tr("Show only when locked")
            checked: Config.options.background.widgets.zenSearch.showOnlyWhenLocked
            onCheckedChanged: {
                Config.options.background.widgets.zenSearch.showOnlyWhenLocked = checked;
            }
            enabled: Config.options.background.widgets.zenSearch.enable
        }

        ContentSubsection {
            title: Translation.tr("Search Customization")
            enabled: Config.options.background.widgets.zenSearch.enable

            ConfigSwitch {
                text: Translation.tr("Enable Frosted Glass Background")
                checked: Config.options.background.widgets.zenSearch.frostedGlass
                onCheckedChanged: {
                    Config.options.background.widgets.zenSearch.frostedGlass = checked;
                }
            }

            ConfigSpinBox {
                icon: "aspect_ratio"
                text: Translation.tr("Widget Scale (x100)")
                value: Math.round(Config.options.background.widgets.zenSearch.scale * 100)
                from: 50
                to: 200
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.zenSearch.scale = value / 100.0;
                }
            }

            ConfigSpinBox {
                icon: "location_on"
                text: Translation.tr("Position X (px)")
                value: Math.round(Config.options.background.widgets.zenSearch.x)
                from: 0
                to: 3840
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.zenSearch.x = value;
                }
            }

            ConfigSpinBox {
                icon: "location_on"
                text: Translation.tr("Position Y (px)")
                value: Math.round(Config.options.background.widgets.zenSearch.y)
                from: 0
                to: 2160
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.zenSearch.y = value;
                }
            }
        }
    }

    ContentSection {
        visible: widgetTabBar.currentIndex === 3
        icon: "apps"
        title: Translation.tr("Recently Used Apps Widget")

        ConfigSwitch {
            text: Translation.tr("Enable recent apps widget")
            checked: Config.options.background.widgets.recentApps.enable
            onCheckedChanged: {
                Config.options.background.widgets.recentApps.enable = checked;
            }
        }

        ConfigSwitch {
            text: Translation.tr("Show only when locked")
            checked: Config.options.background.widgets.recentApps.showOnlyWhenLocked
            onCheckedChanged: {
                Config.options.background.widgets.recentApps.showOnlyWhenLocked = checked;
            }
            enabled: Config.options.background.widgets.recentApps.enable
        }

        ContentSubsection {
            title: Translation.tr("Widget Customization")
            enabled: Config.options.background.widgets.recentApps.enable

            ConfigSwitch {
                text: Translation.tr("Enable Frosted Glass Background")
                checked: Config.options.background.widgets.recentApps.frostedGlass
                onCheckedChanged: {
                    Config.options.background.widgets.recentApps.frostedGlass = checked;
                }
            }

            ConfigSpinBox {
                icon: "aspect_ratio"
                text: Translation.tr("Widget Scale (x100)")
                value: Math.round(Config.options.background.widgets.recentApps.scale * 100)
                from: 50
                to: 200
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.recentApps.scale = value / 100.0;
                }
            }

            ConfigSpinBox {
                icon: "location_on"
                text: Translation.tr("Position X (px)")
                value: Math.round(Config.options.background.widgets.recentApps.x)
                from: 0
                to: 3840
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.recentApps.x = value;
                }
            }

            ConfigSpinBox {
                icon: "location_on"
                text: Translation.tr("Position Y (px)")
                value: Math.round(Config.options.background.widgets.recentApps.y)
                from: 0
                to: 2160
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.recentApps.y = value;
                }
            }
        }
    }

    ContentSection {
        visible: widgetTabBar.currentIndex === 4
        icon: "calendar_today"
        title: Translation.tr("Nothing OS Calendar Widget")

        ConfigSwitch {
            text: Translation.tr("Enable Calendar Widget")
            checked: Config.options.background.widgets.nothingDate.enable
            onCheckedChanged: {
                Config.options.background.widgets.nothingDate.enable = checked;
            }
        }

        ConfigSwitch {
            text: Translation.tr("Show only when locked")
            checked: Config.options.background.widgets.nothingDate.showOnlyWhenLocked
            onCheckedChanged: {
                Config.options.background.widgets.nothingDate.showOnlyWhenLocked = checked;
            }
            enabled: Config.options.background.widgets.nothingDate.enable
        }

        ContentSubsection {
            title: Translation.tr("Widget Customization")
            enabled: Config.options.background.widgets.nothingDate.enable

            ConfigSwitch {
                text: Translation.tr("Enable Frosted Glass Background")
                checked: Config.options.background.widgets.nothingDate.frostedGlass
                onCheckedChanged: {
                    Config.options.background.widgets.nothingDate.frostedGlass = checked;
                }
            }

            ConfigSpinBox {
                icon: "aspect_ratio"
                text: Translation.tr("Widget Scale (x100)")
                value: Math.round(Config.options.background.widgets.nothingDate.scale * 100)
                from: 50
                to: 200
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.nothingDate.scale = value / 100.0;
                }
            }

            ConfigSpinBox {
                icon: "location_on"
                text: Translation.tr("Position X (px)")
                value: Math.round(Config.options.background.widgets.nothingDate.x)
                from: 0
                to: 3840
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.nothingDate.x = value;
                }
            }

            ConfigSpinBox {
                icon: "location_on"
                text: Translation.tr("Position Y (px)")
                value: Math.round(Config.options.background.widgets.nothingDate.y)
                from: 0
                to: 2160
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.nothingDate.y = value;
                }
            }
        }
    }

    ContentSection {
        visible: widgetTabBar.currentIndex === 5
        icon: "battery_charging_full"
        title: Translation.tr("Nothing OS Battery Grid Widget")

        ConfigSwitch {
            text: Translation.tr("Enable Battery Grid Widget")
            checked: Config.options.background.widgets.nothingBattery.enable
            onCheckedChanged: {
                Config.options.background.widgets.nothingBattery.enable = checked;
            }
        }

        ConfigSwitch {
            text: Translation.tr("Show only when locked")
            checked: Config.options.background.widgets.nothingBattery.showOnlyWhenLocked
            onCheckedChanged: {
                Config.options.background.widgets.nothingBattery.showOnlyWhenLocked = checked;
            }
            enabled: Config.options.background.widgets.nothingBattery.enable
        }

        ContentSubsection {
            title: Translation.tr("Widget Customization")
            enabled: Config.options.background.widgets.nothingBattery.enable

            ConfigSwitch {
                text: Translation.tr("Enable Frosted Glass Background")
                checked: Config.options.background.widgets.nothingBattery.frostedGlass
                onCheckedChanged: {
                    Config.options.background.widgets.nothingBattery.frostedGlass = checked;
                }
            }

            ConfigSpinBox {
                icon: "aspect_ratio"
                text: Translation.tr("Widget Scale (x100)")
                value: Math.round(Config.options.background.widgets.nothingBattery.scale * 100)
                from: 50
                to: 200
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.nothingBattery.scale = value / 100.0;
                }
            }

            ConfigSpinBox {
                icon: "location_on"
                text: Translation.tr("Position X (px)")
                value: Math.round(Config.options.background.widgets.nothingBattery.x)
                from: 0
                to: 3840
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.nothingBattery.x = value;
                }
            }

            ConfigSpinBox {
                icon: "location_on"
                text: Translation.tr("Position Y (px)")
                value: Math.round(Config.options.background.widgets.nothingBattery.y)
                from: 0
                to: 2160
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.nothingBattery.y = value;
                }
            }
        }
    }

    ContentSection {
        visible: widgetTabBar.currentIndex === 6
        icon: "lightbulb"
        title: Translation.tr("Nothing OS Fun Facts Widget")

        ConfigSwitch {
            text: Translation.tr("Enable Fun Facts Widget")
            checked: Config.options.background.widgets.nothingFacts.enable
            onCheckedChanged: {
                Config.options.background.widgets.nothingFacts.enable = checked;
            }
        }

        ConfigSwitch {
            text: Translation.tr("Show only when locked")
            checked: Config.options.background.widgets.nothingFacts.showOnlyWhenLocked
            onCheckedChanged: {
                Config.options.background.widgets.nothingFacts.showOnlyWhenLocked = checked;
            }
            enabled: Config.options.background.widgets.nothingFacts.enable
        }

        ContentSubsection {
            title: Translation.tr("Widget Customization")
            enabled: Config.options.background.widgets.nothingFacts.enable

            ConfigSwitch {
                text: Translation.tr("Enable Frosted Glass Background")
                checked: Config.options.background.widgets.nothingFacts.frostedGlass
                onCheckedChanged: {
                    Config.options.background.widgets.nothingFacts.frostedGlass = checked;
                }
            }

            ConfigSpinBox {
                icon: "aspect_ratio"
                text: Translation.tr("Widget Scale (x100)")
                value: Math.round(Config.options.background.widgets.nothingFacts.scale * 100)
                from: 50
                to: 200
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.nothingFacts.scale = value / 100.0;
                }
            }

            ConfigSpinBox {
                icon: "location_on"
                text: Translation.tr("Position X (px)")
                value: Math.round(Config.options.background.widgets.nothingFacts.x)
                from: 0
                to: 3840
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.nothingFacts.x = value;
                }
            }

            ConfigSpinBox {
                icon: "location_on"
                text: Translation.tr("Position Y (px)")
                value: Math.round(Config.options.background.widgets.nothingFacts.y)
                from: 0
                to: 2160
                stepSize: 10
                onValueChanged: {
                    Config.options.background.widgets.nothingFacts.y = value;
                }
            }
        }
    }
}
