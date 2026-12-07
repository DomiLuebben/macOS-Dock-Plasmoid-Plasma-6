pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Dialogs
import QtQuick.Layouts
import QtCore
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM
import org.kde.kquickcontrols as KQuickControls
import "FolderStore.js" as FolderStore

KCM.SimpleKCM {
    id: configPage

    property alias cfg_dockPosition: dockPositionCombo.currentIndex
    property alias cfg_maxScale: maxScaleSlider.value
    property alias cfg_zoomRadius: zoomRadiusSlider.value
    property alias cfg_iconSize: iconSizeSlider.value
    property alias cfg_dockMargin: dockMarginSlider.value
    property alias cfg_dockCrossMargin: dockCrossMarginSlider.value
    property alias cfg_screenEdgeMargin: screenEdgeMarginSlider.value
    property alias cfg_backgroundOpacity: backgroundOpacitySlider.value
    property alias cfg_useThemeBackground: useThemeBackgroundCheckBox.checked
    property alias cfg_winterIceBackground: winterIceBackgroundCheckBox.checked
    property alias cfg_customBackgroundColor: backgroundColorButton.color
    property alias cfg_cornerRadius: cornerRadiusSlider.value
    property alias cfg_borderOpacity: borderOpacitySlider.value
    property alias cfg_shadowOpacity: shadowOpacitySlider.value
    property alias cfg_showHighlight: showHighlightCheckBox.checked
    property alias cfg_enableBlur: enableBlurCheckBox.checked
    property alias cfg_hideOnMaximized: hideOnMaximizedCheckBox.checked
    property alias cfg_launchAnimation: launchAnimationCombo.currentIndex
    property alias cfg_magnificationSpring: magnificationSpringSlider.value
    property alias cfg_magnificationDamping: magnificationDampingSlider.value
    property alias cfg_clickBounceHeight: clickBounceHeightSlider.value
    property alias cfg_launchBounceHeight: launchBounceHeightSlider.value
    property alias cfg_dockRevealDuration: dockRevealDurationSlider.value
    property alias cfg_dockHideDuration: dockHideDurationSlider.value
    property alias cfg_appGroupPopupDuration:
        appGroupPopupDurationSlider.value
    property alias cfg_appGroupPopupOvershoot:
        appGroupPopupOvershootSlider.value
    property alias cfg_folderHoverScale: folderHoverScaleSlider.value
    property alias cfg_showFolderView: showFolderViewCheckBox.checked
    property alias cfg_folderViewMode: folderViewModeCombo.currentIndex
    property alias cfg_autoOpenFolderWithOpenDocument:
        autoOpenFolderWithOpenDocumentCheckBox.checked
    property alias cfg_autoOpenAppGroupWithRunningApp:
        autoOpenAppGroupWithRunningAppCheckBox.checked
    property alias cfg_appGroupViewMode: appGroupViewModeCombo.currentIndex
    property string cfg_folderUrl: ""
    property var cfg_folderUrls: []
    property alias cfg_showTrash: showTrashCheckBox.checked
    property alias cfg_showRemovableVolumes: showRemovableVolumesCheckBox.checked
    property alias cfg_openRemovableVolumesInNewTab:
        openRemovableVolumesInNewTabCheckBox.checked
    property alias cfg_showDesktopSwitcher:
        showDesktopSwitcherCheckBox.checked
    property alias cfg_desktopSwitcherPosition:
        desktopSwitcherPositionCombo.currentIndex
    property alias cfg_desktopSwitcherLabelMode:
        desktopSwitcherLabelModeCombo.currentIndex
    property alias cfg_showPowerButton:
        showPowerButtonCheckBox.checked
    property alias cfg_powerButtonPosition:
        powerButtonPositionCombo.currentIndex
    property alias cfg_showProgressIndicators:
        showProgressIndicatorsCheckBox.checked
    property alias cfg_showNotificationBadges:
        showNotificationBadgesCheckBox.checked
    property alias cfg_showKdeConnectRecentShares:
        showKdeConnectRecentSharesCheckBox.checked
    property alias cfg_autoRemoveUninstalledApps:
        autoRemoveUninstalledAppsCheckBox.checked
    property var cfg_launchers: []
    property var cfg_appGroups: []

    // Plasma setzt zu jedem Konfigurationsschluessel nicht nur cfg_<key>,
    // sondern auch cfg_<key>Default auf dieser Seite. Fehlen die Deklarationen,
    // meldet plasmashell beim Oeffnen der Seite fuer jeden Schluessel
    // "Setting initial properties failed" und der Knopf "Voreinstellungen"
    // kann nicht erkennen, welcher Wert der Standard ist. Die hier gesetzten
    // Werte spiegeln contents/config/main.xml; Plasma ueberschreibt sie beim
    // Laden ohnehin mit den echten Vorgaben.
    property int cfg_dockPositionDefault: 0
    property real cfg_maxScaleDefault: 1.45
    property int cfg_zoomRadiusDefault: 70
    property int cfg_iconSizeDefault: 44
    property int cfg_dockMarginDefault: 16
    property int cfg_dockCrossMarginDefault: 5
    property int cfg_screenEdgeMarginDefault: 8
    property real cfg_backgroundOpacityDefault: 0.55
    property bool cfg_useThemeBackgroundDefault: true
    property bool cfg_winterIceBackgroundDefault: true
    property color cfg_customBackgroundColorDefault: "#20242b"
    property int cfg_cornerRadiusDefault: 12
    property real cfg_borderOpacityDefault: 0.22
    property real cfg_shadowOpacityDefault: 0.42
    property bool cfg_showHighlightDefault: true
    property bool cfg_enableBlurDefault: true
    property bool cfg_hideOnMaximizedDefault: true
    property int cfg_launchAnimationDefault: 1
    property real cfg_magnificationSpringDefault: 50.0
    property real cfg_magnificationDampingDefault: 1.0
    property int cfg_clickBounceHeightDefault: 4
    property int cfg_launchBounceHeightDefault: 8
    property int cfg_dockRevealDurationDefault: 140
    property int cfg_dockHideDurationDefault: 160
    property int cfg_appGroupPopupDurationDefault: 180
    property real cfg_appGroupPopupOvershootDefault: 1.35
    property real cfg_folderHoverScaleDefault: 1.06
    property bool cfg_showFolderViewDefault: true
    property string cfg_folderUrlDefault: ""
    property int cfg_folderViewModeDefault: 0
    property bool cfg_autoOpenFolderWithOpenDocumentDefault: true
    property bool cfg_autoOpenAppGroupWithRunningAppDefault: true
    property int cfg_appGroupViewModeDefault: 1
    property var cfg_folderUrlsDefault: []
    property bool cfg_showTrashDefault: true
    property bool cfg_showRemovableVolumesDefault: true
    property bool cfg_openRemovableVolumesInNewTabDefault: false
    property bool cfg_showDesktopSwitcherDefault: true
    property int cfg_desktopSwitcherPositionDefault: 0
    property int cfg_desktopSwitcherLabelModeDefault: 0
    property bool cfg_showPowerButtonDefault: true
    property int cfg_powerButtonPositionDefault: 1
    property bool cfg_showProgressIndicatorsDefault: true
    property bool cfg_showNotificationBadgesDefault: true
    property bool cfg_showKdeConnectRecentSharesDefault: true
    property bool cfg_autoRemoveUninstalledAppsDefault: true
    property var cfg_appGroupsDefault: []
    property var cfg_launchersDefault: []

    // Accepted for compatibility with the configuration page instance that
    // existed before 1.3 and with Plasma's standard applet page properties.
    property bool cfg_showDockBackground: false
    property bool cfg_expanding: false
    property int cfg_length: 0

    readonly property url defaultFolderUrl: StandardPaths.writableLocation(
        StandardPaths.DownloadLocation)
    readonly property var configuredFolderList: FolderStore.configuredFolders(
        configPage.cfg_showFolderView,
        configPage.cfg_folderUrl,
        configPage.cfg_folderUrls,
        configPage.defaultFolderUrl)

    PluginCheck {
        id: configPluginCheck
        warnWhenOutdated: false
    }

    FolderPresenceController {
        id: configFolderPresence
        pluginApiVersion: configPluginCheck.apiVersion
        watchedUrls: configPage.configuredFolderList
    }

    function applyFolderConfiguration(config) {
        if (!config.showFolderView) {
            configPage.cfg_showFolderView = false;
            configPage.cfg_folderUrl = config.folderUrl;
            configPage.cfg_folderUrls = config.folderUrls;
        } else {
            configPage.cfg_folderUrl = config.folderUrl;
            configPage.cfg_folderUrls = config.folderUrls;
            configPage.cfg_showFolderView = true;
        }
    }

    function addConfiguredFolder(folderUrl) {
        let config = FolderStore.addFolders(
            configPage.cfg_showFolderView,
            configPage.cfg_folderUrl,
            configPage.cfg_folderUrls,
            [folderUrl],
            configPage.defaultFolderUrl);
        if (config.changed) {
            configPage.applyFolderConfiguration(config);
        }
        return config.changed;
    }

    function removeConfiguredFolder(folderUrl) {
        let config = FolderStore.removeFolder(
            configPage.cfg_showFolderView,
            configPage.cfg_folderUrl,
            configPage.cfg_folderUrls,
            folderUrl,
            configPage.defaultFolderUrl);
        if (config.changed) {
            configPage.applyFolderConfiguration(config);
        }
        return config.changed;
    }

    Kirigami.FormLayout {
        anchors.left: parent.left
        anchors.right: parent.right

        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Appearance")
        }

        QQC2.ComboBox {
            id: dockPositionCombo

            Kirigami.FormData.label: i18n("Dock position:")
            model: [i18n("Bottom"), i18n("Left"), i18n("Right")]
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Icon size:")

            QQC2.Slider {
                id: iconSizeSlider
                Layout.fillWidth: true
                from: 24
                to: 96
                stepSize: 2
                live: true
            }

            QQC2.Label {
                text: Math.round(iconSizeSlider.value) + i18n(" px")
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Left/right margin:")

            QQC2.Slider {
                id: dockMarginSlider
                Layout.fillWidth: true
                from: 4
                to: 40
                stepSize: 1
                live: true
            }

            QQC2.Label {
                text: Math.round(dockMarginSlider.value) + i18n(" px")
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Top/bottom margin:")

            QQC2.Slider {
                id: dockCrossMarginSlider
                Layout.fillWidth: true
                from: 0
                to: 20
                stepSize: 1
                live: true
            }

            QQC2.Label {
                text: Math.round(dockCrossMarginSlider.value) + i18n(" px")
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Distance from screen edge:")

            QQC2.Slider {
                id: screenEdgeMarginSlider
                Layout.fillWidth: true
                from: 0
                to: 32
                stepSize: 1
                live: true
            }

            QQC2.Label {
                text: Math.round(screenEdgeMarginSlider.value) + i18n(" px")
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Background opacity:")

            QQC2.Slider {
                id: backgroundOpacitySlider
                Layout.fillWidth: true
                from: 0.15
                to: 1.0
                stepSize: 0.05
                live: true
            }

            QQC2.Label {
                text: Math.round(backgroundOpacitySlider.value * 100) + "%"
            }
        }

        QQC2.CheckBox {
            id: useThemeBackgroundCheckBox

            Kirigami.FormData.label: i18n("Background:")
            text: i18n("Use color from the Plasma theme")
        }

        QQC2.CheckBox {
            id: winterIceBackgroundCheckBox

            Kirigami.FormData.label: i18n("Winter Ice:")
            text: i18n("Frosted ice & snow effect")
        }

        KQuickControls.ColorButton {
            id: backgroundColorButton

            Kirigami.FormData.label: i18n("Custom background color:")
            enabled: !useThemeBackgroundCheckBox.checked
            showAlphaChannel: false
            dialogTitle: i18n("Choose Dock Background Color")
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Corner radius:")

            QQC2.Slider {
                id: cornerRadiusSlider
                Layout.fillWidth: true
                from: 0
                to: 48
                stepSize: 1
                live: true
            }

            QQC2.Label {
                text: Math.round(cornerRadiusSlider.value) + i18n(" px")
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Border strength:")

            QQC2.Slider {
                id: borderOpacitySlider
                Layout.fillWidth: true
                from: 0
                to: 0.5
                stepSize: 0.02
                live: true
            }

            QQC2.Label {
                text: Math.round(borderOpacitySlider.value * 100) + "%"
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Shadow strength:")

            QQC2.Slider {
                id: shadowOpacitySlider
                Layout.fillWidth: true
                from: 0
                to: 0.7
                stepSize: 0.02
                live: true
            }

            QQC2.Label {
                text: Math.round(shadowOpacitySlider.value * 100) + "%"
            }
        }

        ColumnLayout {
            Kirigami.FormData.label: i18n("Effects:")

            QQC2.CheckBox {
                id: enableBlurCheckBox
                text: i18n("Blur the background")
            }

            QQC2.CheckBox {
                id: showHighlightCheckBox
                text: i18n("Show glass highlight")
            }
        }

        Item {
            Kirigami.FormData.label: i18n("Preview:")
            Layout.fillWidth: true
            implicitHeight: 64

            DockBackground {
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                width: Math.min(parent.width, 280)
                height: 52
                surfaceOpacity: backgroundOpacitySlider.value
                useThemeColor: useThemeBackgroundCheckBox.checked
                customColor: backgroundColorButton.color
                requestedRadius: cornerRadiusSlider.value
                borderOpacity: borderOpacitySlider.value
                shadowOpacity: shadowOpacitySlider.value
                showHighlight: showHighlightCheckBox.checked
            }
        }

        QQC2.CheckBox {
            id: hideOnMaximizedCheckBox

            Kirigami.FormData.label: i18n("Window behavior:")
            text: i18n("Automatically hide when a window is maximized")
        }

        QQC2.CheckBox {
            id: showProgressIndicatorsCheckBox

            Kirigami.FormData.label: i18n("Integrations:")
            text: i18n("Show download and job progress indicators")
        }

        QQC2.CheckBox {
            id: showNotificationBadgesCheckBox

            text: i18n("Show unread message badges on apps and folders")
        }

        QQC2.CheckBox {
            id: showKdeConnectRecentSharesCheckBox

            text: i18n("Show KDE Connect recent shares")
        }

        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Magnification and animation")
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Maximum magnification:")

            QQC2.Slider {
                id: maxScaleSlider
                Layout.fillWidth: true
                from: 1.0
                to: 2.0
                stepSize: 0.05
                live: true
            }

            QQC2.Label {
                text: maxScaleSlider.value.toFixed(2) + "×"
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Magnification radius:")

            QQC2.Slider {
                id: zoomRadiusSlider
                Layout.fillWidth: true
                from: 30
                to: 200
                stepSize: 5
                live: true
            }

            QQC2.Label {
                text: Math.round(zoomRadiusSlider.value) + i18n(" px")
            }
        }

        QQC2.ComboBox {
            id: launchAnimationCombo

            Kirigami.FormData.label: i18n("Launch animation:")
            Layout.fillWidth: true
            model: [i18n("None"), i18n("Bounce")]
        }

        QQC2.Label {
            Kirigami.FormData.label: i18n("Magnification dynamics:")
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            text: i18n("Response controls speed; damping controls how firmly the magnification settles without oscillating.")
            opacity: 0.78
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Magnification response:")

            QQC2.Slider {
                id: magnificationSpringSlider
                Layout.fillWidth: true
                from: 20.0
                to: 60.0
                stepSize: 1.0
                live: true
            }

            QQC2.Label {
                text: magnificationSpringSlider.value.toFixed(1)
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Magnification damping:")

            QQC2.Slider {
                id: magnificationDampingSlider
                Layout.fillWidth: true
                from: 0.2
                to: 1.0
                stepSize: 0.05
                live: true
            }

            QQC2.Label {
                text: magnificationDampingSlider.value.toFixed(2)
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Click bounce height:")

            QQC2.Slider {
                id: clickBounceHeightSlider
                Layout.fillWidth: true
                from: 0
                to: 16
                stepSize: 1
                live: true
            }

            QQC2.Label {
                text: Math.round(clickBounceHeightSlider.value) + i18n(" px")
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Launch bounce height:")

            QQC2.Slider {
                id: launchBounceHeightSlider
                Layout.fillWidth: true
                from: 0
                to: 24
                stepSize: 1
                live: true
            }

            QQC2.Label {
                text: Math.round(launchBounceHeightSlider.value) + i18n(" px")
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Show Dock duration:")

            QQC2.Slider {
                id: dockRevealDurationSlider
                Layout.fillWidth: true
                from: 60
                to: 400
                stepSize: 10
                live: true
            }

            QQC2.Label {
                text: Math.round(dockRevealDurationSlider.value) + i18n(" ms")
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Hide Dock duration:")

            QQC2.Slider {
                id: dockHideDurationSlider
                Layout.fillWidth: true
                from: 60
                to: 400
                stepSize: 10
                live: true
            }

            QQC2.Label {
                text: Math.round(dockHideDurationSlider.value) + i18n(" ms")
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Group popup duration:")

            QQC2.Slider {
                id: appGroupPopupDurationSlider
                Layout.fillWidth: true
                from: 60
                to: 400
                stepSize: 10
                live: true
            }

            QQC2.Label {
                text: Math.round(appGroupPopupDurationSlider.value)
                    + i18n(" ms")
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Group popup bounce:")

            QQC2.Slider {
                id: appGroupPopupOvershootSlider
                Layout.fillWidth: true
                from: 0.0
                to: 3.0
                stepSize: 0.05
                live: true
            }

            QQC2.Label {
                text: appGroupPopupOvershootSlider.value.toFixed(2)
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Folder hover zoom:")

            QQC2.Slider {
                id: folderHoverScaleSlider
                Layout.fillWidth: true
                from: 1.0
                to: 1.2
                stepSize: 0.01
                live: true
            }

            QQC2.Label {
                text: Math.round((folderHoverScaleSlider.value - 1) * 100)
                    + "%"
            }
        }

        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Dock items")
        }

        ColumnLayout {
            Kirigami.FormData.label: i18n("Utilities:")

            QQC2.CheckBox {
                id: showFolderViewCheckBox
                text: i18n("Show folder view")
            }

            QQC2.CheckBox {
                id: autoOpenFolderWithOpenDocumentCheckBox
                text: i18n("Open folder on hover when a document from it is open")
                leftPadding: Kirigami.Units.largeSpacing + Kirigami.Units.smallSpacing
                enabled: showFolderViewCheckBox.checked
                visible: showFolderViewCheckBox.checked
            }

            QQC2.CheckBox {
                id: autoOpenAppGroupWithRunningAppCheckBox
                text: i18n("Open app group on hover when one of its apps is running")
            }

            QQC2.CheckBox {
                id: showTrashCheckBox
                text: i18n("Show Trash")
            }

            QQC2.CheckBox {
                id: showRemovableVolumesCheckBox
                text: i18n("Show removable drives")
            }

            QQC2.CheckBox {
                id: openRemovableVolumesInNewTabCheckBox
                text: i18n("Open removable drives in a new tab")
                leftPadding: Kirigami.Units.largeSpacing + Kirigami.Units.smallSpacing
                enabled: showRemovableVolumesCheckBox.checked
                visible: showRemovableVolumesCheckBox.checked
            }

            QQC2.CheckBox {
                id: showDesktopSwitcherCheckBox
                text: i18n("Show desktop switcher")
            }

            QQC2.CheckBox {
                id: showPowerButtonCheckBox
                text: i18n("Show power button")
            }
        }

        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("View layouts")
        }

        QQC2.ComboBox {
            id: appGroupViewModeCombo

            Kirigami.FormData.label: i18n("App group layout:")
            Layout.fillWidth: true
            model: [i18n("List View"), i18n("Grid View")]
        }

        QQC2.ComboBox {
            id: folderViewModeCombo

            Kirigami.FormData.label: i18n("Folder view mode:")
            Layout.fillWidth: true
            enabled: showFolderViewCheckBox.checked
            model: [i18n("List View"), i18n("Grid View"), i18n("Fan / Stack View")]
        }

        QQC2.ComboBox {
            id: powerButtonPositionCombo

            Kirigami.FormData.label: i18n("Power button position:")
            Layout.fillWidth: true
            enabled: showPowerButtonCheckBox.checked
            model: [i18n("Left"), i18n("Right")]
        }

        QQC2.ComboBox {
            id: desktopSwitcherPositionCombo

            Kirigami.FormData.label: i18n("Desktop switcher position:")
            Layout.fillWidth: true
            enabled: showDesktopSwitcherCheckBox.checked
            model: [i18n("Left"), i18n("Right")]
        }

        QQC2.ComboBox {
            id: desktopSwitcherLabelModeCombo

            Kirigami.FormData.label: i18n("Desktop labels:")
            Layout.fillWidth: true
            enabled: showDesktopSwitcherCheckBox.checked
            model: [i18n("Numbers"), i18n("Desktop names")]
        }

        QQC2.Label {
            Kirigami.FormData.label: i18n("Desktop names:")
            Layout.fillWidth: true
            visible: showDesktopSwitcherCheckBox.checked
                && desktopSwitcherLabelModeCombo.currentIndex === 1
            wrapMode: Text.WordWrap
            text: i18n("The names configured in Plasma, including custom names, are shown.")
            opacity: 0.78
        }

        ColumnLayout {
            Kirigami.FormData.label: i18n("Folders:")
            Layout.fillWidth: true
            spacing: Kirigami.Units.smallSpacing

            QQC2.Label {
                Layout.fillWidth: true
                visible: configPage.configuredFolderList.length === 0
                text: i18n("No folders configured")
                opacity: 0.72
            }

            Repeater {
                model: configPage.configuredFolderList

                delegate: Rectangle {
                    id: folderRow

                    required property string modelData
                    readonly property bool folderExists:
                        configFolderPresence.directoryExists(modelData)
                    readonly property bool isDownloads:
                        FolderStore.comparableFolderKey(modelData)
                            === FolderStore.comparableFolderKey(
                                configPage.defaultFolderUrl)

                    Layout.fillWidth: true
                    implicitHeight: folderRowLayout.implicitHeight
                        + Kirigami.Units.smallSpacing * 2
                    radius: Kirigami.Units.cornerRadius
                    color: Qt.rgba(Kirigami.Theme.textColor.r,
                        Kirigami.Theme.textColor.g,
                        Kirigami.Theme.textColor.b, 0.06)
                    border.width: 1
                    border.color: Qt.rgba(Kirigami.Theme.textColor.r,
                        Kirigami.Theme.textColor.g,
                        Kirigami.Theme.textColor.b, 0.14)

                    RowLayout {
                        id: folderRowLayout

                        anchors.fill: parent
                        anchors.margins: Kirigami.Units.smallSpacing
                        spacing: Kirigami.Units.smallSpacing

                        Kirigami.Icon {
                            Layout.preferredWidth: Kirigami.Units.iconSizes.smallMedium
                            Layout.preferredHeight: Kirigami.Units.iconSizes.smallMedium
                            source: folderRow.isDownloads
                                ? "folder-download" : "folder"
                            opacity: folderRow.folderExists ? 1.0 : 0.45
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 1

                            QQC2.Label {
                                Layout.fillWidth: true
                                elide: Text.ElideRight
                                text: FolderStore.displayName(
                                    folderRow.modelData, i18n("Folder"))
                                opacity: folderRow.folderExists ? 1.0 : 0.65
                            }

                            QQC2.Label {
                                Layout.fillWidth: true
                                elide: Text.ElideMiddle
                                font: Kirigami.Theme.smallFont
                                text: FolderStore.displayPath(folderRow.modelData)
                                opacity: 0.68
                            }

                            QQC2.Label {
                                Layout.fillWidth: true
                                visible: !folderRow.folderExists
                                wrapMode: Text.WordWrap
                                font: Kirigami.Theme.smallFont
                                color: Kirigami.Theme.neutralTextColor
                                text: i18n("Folder does not exist (hidden in Dock)")
                            }
                        }

                        QQC2.ToolButton {
                            icon.name: "edit-delete"
                            display: QQC2.AbstractButton.IconOnly
                            onClicked: configPage.removeConfiguredFolder(
                                folderRow.modelData)

                            QQC2.ToolTip.visible: hovered
                            QQC2.ToolTip.text: i18n("Remove Folder from Dock")
                        }
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true

                QQC2.Button {
                    icon.name: "folder-new"
                    text: i18n("Add Folder…")
                    onClicked: folderDialog.open()
                }

                Item {
                    Layout.fillWidth: true
                }
            }
        }

        QQC2.Label {
            Kirigami.FormData.label: i18n("Folder view:")
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            text: i18n("Add or remove folders here, via the Dock context menu, or by dragging folders onto the Dock. Missing folders are hidden automatically until they exist again.")
            opacity: 0.78
        }

        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Applications")
        }

        QQC2.CheckBox {
            id: autoRemoveUninstalledAppsCheckBox

            Kirigami.FormData.label: i18n("Maintenance:")
            text: i18n("Automatically remove uninstalled applications")
        }

        QQC2.Label {
            Kirigami.FormData.label: i18n("Dock content:")
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            text: i18n("Running applications appear automatically. Right-click an icon to keep it in the Dock, unpin it, or move it. The widget does not include fixed launchers.")
            opacity: 0.78
        }

        QQC2.Label {
            Kirigami.FormData.label: i18n("Standalone placement:")
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            text: i18n("Place this widget directly on the Plasma desktop, not inside a panel. The invisible desktop widget only stores settings; the Dock itself uses a separate transparent window anchored to the selected screen edge and centered along it. BetterBlur can blur that window directly.")
            opacity: 0.78
        }
    }

    FolderDialog {
        id: folderDialog

        title: i18n("Choose Folder for the Dock")
        currentFolder: StandardPaths.writableLocation(
            StandardPaths.HomeLocation)
        onAccepted: configPage.addConfiguredFolder(selectedFolder.toString())
    }
}
