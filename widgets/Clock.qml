import QtQuick

Rectangle {
    // propriedade customizada (tipos e herança)
    property string timeText: ""


    color: "#313244"
    width: label.width + 16
    height: 28

        // Borda do TOPO
    Rectangle {
        anchors.top: parent.top
        width: parent.width
        height: 2 // Grossura da borda
        color: '#000000' // Cor da borda
    }

    // Borda da ESQUERDA
    Rectangle {
        anchors.left: parent.left
        height: parent.height
        width: 2 // Grossura da borda
        color: '#000000' // Cor da borda
    }

    Rectangle {
        anchors.bottom: parent.bottom
        width: parent.width
        height: 2
        color: '#ffffff' // Cor da borda
    }

    Rectangle {
        anchors.right: parent.right
        width: 2                
        height: parent.height   
        color: '#ffffff'
    }


    Text {
        id: label
        font.family: "Fixedsys Excelsior 3.01"
        text: timeText             
        color: "#cdd6f4"
        font.pixelSize: 13
        anchors.centerIn: parent   
    }


    // Timer — dispara onTriggered a cada 1s
    Timer {
        interval: 1000
        repeat: true
        running: true
        onTriggered: {              
            const d = new Date()
            timeText = d.toLocaleTimeString("pt-BR", {
                hour: "2-digit",
                minute: "2-digit"
            })
        }
    }


    Component.onCompleted: {
        const d = new Date()
        timeText = d.toLocaleTimeString("pt-BR", {
            hour: "2-digit", minute: "2-digit"
        })
    }
}
