import QtQuick 2.5
import QtQuick.Controls 2.5 as QQC2
import org.kde.kirigami 2.5 as Kirigami
import org.kde.kquickcontrols 2.0 as KQuickControls

Kirigami.FormLayout {
    anchors.left: parent.left
    anchors.right: parent.right

    property alias cfg_cellWidth: cellWidth.value
    property alias cfg_cellHeight: cellHeight.value
    property alias cfg_cellSpacing: cellSpacing.value
    property alias cfg_displayMode: displayMode.currentIndex
    property alias cfg_activeColor: activeColorButton.color
    property alias cfg_inactiveColor: inactiveColorButton.color

    QQC2.SpinBox {
        id: cellWidth
        Kirigami.FormData.label: "Cell width (px):"
        from: 8
        to: 200
    }

    QQC2.SpinBox {
        id: cellHeight
        Kirigami.FormData.label: "Cell height (px):"
        from: 8
        to: 200
    }

    QQC2.SpinBox {
        id: cellSpacing
        Kirigami.FormData.label: "Cell spacing (px):"
        from: 0
        to: 20
    }

    Item { Kirigami.FormData.isSection: true }

    QQC2.ComboBox {
        id: displayMode
        Kirigami.FormData.label: "Display mode:"
        model: ["Color only", "Number + color", "Thumbnails"]
    }

    Item { Kirigami.FormData.isSection: true }

    KQuickControls.ColorButton {
        id: activeColorButton
        Kirigami.FormData.label: "Active desktop color:"
        showAlphaChannel: false
    }

    KQuickControls.ColorButton {
        id: inactiveColorButton
        Kirigami.FormData.label: "Inactive desktop color:"
        showAlphaChannel: false
    }
}
