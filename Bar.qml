import Quickshell
import Quickshell.Wayland
import QtQuick
import "./widgets"

PanelWindow {
    anchors {
        top: true
        left: true
        right: true
    }

    height: 36
    exclusionMode: ExclusionMode.Normal
    aboveWindows: true 


    Rectangle {
        anchors.fill: parent
        color: '#aaaab5'
    }

    // Borda do TOPO
    Rectangle {
        anchors.top: parent.top
        width: parent.width
        height: 2 // Grossura da borda
        color: '#ffffff' // Cor da borda
    }

    // Borda da ESQUERDA
    Rectangle {
        anchors.left: parent.left
        height: parent.height
        width: 3 // Grossura da borda
        color: '#ffffff' // Cor da borda
    }

    Rectangle {
        anchors.bottom: parent.bottom
        width: parent.width
        height: 2
        color: '#000000' // Cor da borda
    }

    Rectangle {
        anchors.right: parent.right
        width: 2                
        height: parent.height   
        color: '#000000'
    }

    Clock {
        anchors.centerIn: parent
    }

    layout

}