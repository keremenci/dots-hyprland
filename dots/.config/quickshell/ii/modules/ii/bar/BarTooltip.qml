import QtQuick
import qs.modules.common
import qs.modules.common.widgets

/**
 * Short text hover hint in the same popup card as the clock/resources/weather popups.
 * hoverTarget can be a MouseArea (containsMouse) or a button (hovered).
 */
StyledPopup {
    id: root

    property string text: ""
    property int showDelay: 500
    property bool delayPassed: false
    readonly property bool hovering: !!hoverTarget && !!(hoverTarget.hovered ?? hoverTarget.containsMouse)

    onHoveringChanged: {
        delayPassed = false;
        if (hovering) delayTimer.restart();
        else delayTimer.stop();
    }
    property Timer delayTimer: Timer {
        interval: root.showDelay
        onTriggered: root.delayPassed = true
    }

    active: hovering && delayPassed && text !== ""

    StyledText {
        anchors.centerIn: parent
        text: root.text
        font.pixelSize: Appearance.font.pixelSize.normal
        color: Appearance.colors.colOnSurfaceVariant
    }
}
