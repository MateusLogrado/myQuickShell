import Quickshell
import Quickshell.Wayland
import QtQuick
import "./widgets"

PanelWindow {
    id: root

    property var modelData

    anchors {
        top: true
        left: true
        right: true
    }

    implicitHeight: 36
    exclusionMode: ExclusionMode.Normal
    aboveWindows: true 
    screen: modelData


    Rectangle {
        anchors.fill: parent
        color: '#aaaab5'
    }

    Rectangle {
        anchors.top: parent.top
        width: parent.width
        height: 2 
        color: '#ffffff' 
    }

    
    Rectangle {
        anchors.left: parent.left
        height: parent.height
        width: 3 
        color: '#ffffff' 
    }

    Rectangle {
        anchors.bottom: parent.bottom
        width: parent.width
        height: 2
        color: '#000000' 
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

}