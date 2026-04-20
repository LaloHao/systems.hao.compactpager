import QtQuick 2.15
import QtQuick.Layouts 1.1
import org.kde.plasma.plasmoid 2.0
import org.kde.plasma.core 2.0 as PlasmaCore
import org.kde.plasma.private.pager 2.0

MouseArea {
    id: root

    property int cellWidth: Plasmoid.configuration.cellWidth
    property int cellHeight: Plasmoid.configuration.cellHeight
    property int cellSpacing: Plasmoid.configuration.cellSpacing
    property int displayMode: Plasmoid.configuration.displayMode
    property color activeColor: Plasmoid.configuration.activeColor
    property color inactiveColor: Plasmoid.configuration.inactiveColor

    property int wheelDelta: 0

    Layout.minimumWidth: desktopRow.width
    Layout.minimumHeight: cellHeight
    Layout.preferredWidth: desktopRow.width
    Layout.preferredHeight: cellHeight
    Layout.maximumWidth: desktopRow.width
    Layout.maximumHeight: cellHeight

    Plasmoid.preferredRepresentation: Plasmoid.fullRepresentation
    Plasmoid.status: pagerModel.shouldShowPager ? PlasmaCore.Types.ActiveStatus : PlasmaCore.Types.HiddenStatus

    acceptedButtons: Qt.LeftButton

    onWheel: {
        wheelDelta += wheel.angleDelta.y || wheel.angleDelta.x;

        let increment = 0;

        while (wheelDelta >= 120) {
            wheelDelta -= 120;
            increment++;
        }
        while (wheelDelta <= -120) {
            wheelDelta += 120;
            increment--;
        }

        while (increment !== 0) {
            if (increment < 0) {
                const next = (pagerModel.currentPage + 1) % pagerModel.count;
                pagerModel.changePage(next);
            } else {
                const prev = (pagerModel.count + pagerModel.currentPage - 1) % pagerModel.count;
                pagerModel.changePage(prev);
            }
            increment += (increment < 0) ? 1 : -1;
        }
    }

    PagerModel {
        id: pagerModel
        enabled: root.visible
        screenGeometry: Plasmoid.screenGeometry
        pagerType: PagerModel.VirtualDesktops
    }

    Row {
        id: desktopRow
        spacing: root.cellSpacing
        anchors.centerIn: parent

        width: pagerModel.count > 0
            ? pagerModel.count * root.cellWidth + (pagerModel.count - 1) * root.cellSpacing
            : root.cellWidth
        height: root.cellHeight

        Repeater {
            id: repeater
            model: pagerModel

            Rectangle {
                id: cell

                readonly property bool active: index === pagerModel.currentPage
                readonly property real widthScale: pagerModel.pagerItemSize.width > 0
                    ? root.cellWidth / pagerModel.pagerItemSize.width : 1
                readonly property real heightScale: pagerModel.pagerItemSize.height > 0
                    ? root.cellHeight / pagerModel.pagerItemSize.height : 1

                width: root.cellWidth
                height: root.cellHeight
                color: active ? root.activeColor : root.inactiveColor
                radius: 2

                border.width: (root.displayMode >= 1 && active) ? 1 : 0
                border.color: Qt.lighter(root.activeColor, 1.5)

                // Window thumbnails (mode 2)
                Item {
                    anchors.fill: parent
                    clip: true
                    visible: root.displayMode === 2

                    Repeater {
                        model: TasksModel

                        Rectangle {
                            readonly property rect geom: model.Geometry
                            x: Math.round(geom.x * cell.widthScale)
                            y: Math.round(geom.y * cell.heightScale)
                            width: Math.max(1, Math.round(geom.width * cell.widthScale))
                            height: Math.max(1, Math.round(geom.height * cell.heightScale))
                            visible: model.IsMinimized !== true
                            color: (model.IsActive === true)
                                ? Qt.rgba(1, 1, 1, 0.6)
                                : Qt.rgba(1, 1, 1, 0.3)
                            border.width: 1
                            border.color: (model.IsActive === true)
                                ? Qt.rgba(1, 1, 1, 0.9)
                                : Qt.rgba(1, 1, 1, 0.5)
                            z: 1 + (model.StackingOrder || 0)
                        }
                    }
                }

                // Desktop number label (modes 1 and 2)
                Text {
                    anchors.centerIn: parent
                    text: index + 1
                    color: cell.active ? "white" : Qt.rgba(1, 1, 1, 0.6)
                    font.pixelSize: Math.min(root.cellHeight - 4, 12)
                    font.bold: cell.active
                    visible: root.displayMode >= 1
                    z: 10
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: pagerModel.changePage(index)
                }
            }
        }
    }
}
