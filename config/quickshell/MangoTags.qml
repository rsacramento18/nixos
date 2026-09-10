import Quickshell
import Quickshell.WindowManager
import QtQuick

Item {
  id: root
  property int currentTag: 1
  property bool tagsVisible: false
  implicitWidth: 136      // 5 * 24 + 4 * spacing
  implicitHeight: 24

  Repeater {
    model: WindowManager.windowsets
    delegate: Item {
      required property var modelData
      Connections {
        target: modelData
        function onActiveChanged() {
          if (modelData.active) {
            root.currentTag = parseInt(modelData.name) || 1
            root.tagsVisible = false
          }
        }
      }
    }
  }

  Behavior on  tagsVisible{
    NumberAnimation { 
      duration: 150; 
      easing.type: Easing.OutCubic
    }
  }


  Rectangle {
    id: mangoTags
    width: 120
    height: 50
    radius: 5
    color: "black"
    visible: root.tagsVisible

    Item {
      anchors.fill: parent
      anchors.topMargin: 35
      anchors.leftMargin: 35

      Row {
        anchors.top: parent.top
        spacing: 4
        Repeater {
          model: 5
          Rectangle {
            width: index + 1 === root.currentTag ? 21 : 11;
            height: 11;
            radius: 100
            color: index + 1 === root.currentTag ? "#a9b1d6" : "#2b2b2b"
            border.color: "#2b2b2b"
          }
        }
      }
    }
  }
}
