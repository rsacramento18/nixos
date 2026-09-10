import Quickshell
import QtQuick
import Quickshell.WindowManager
import Quickshell.Services.SystemTray
import Quickshell.Widgets

PanelWindow {
  id: overlay
  anchors { 
    top: true; 
    left: true; 
    right: true 
  }

  visible: true
  aboveWindows: true
  exclusionMode: ExclusionMode.Ignore   // don't reserve space
  focusable: false
  color: "transparent"

  // collapsed to a thin strip; expands to reveal content
  property int triggerHeight: 4     // hit area at the very top border
  property int expandedHeight: 110
  property bool pillExpanded: false
  property bool pillFixed: false
  property bool menuOpen: false

  function resetPill() {
    pillFixed = false
    pillExpanded = false
    menuOpen = false
    implicitHeight = triggerHeight          // collapse → content hidden
    clockItem.width = 120
    clockItem.height = 50
  }

  implicitHeight: triggerHeight

  Behavior on implicitHeight {
    NumberAnimation { 
      duration: 150; 
      easing.type: Easing.OutCubic
    }
  }
  MouseArea {
    id: panelArea
    anchors.top: overlay.top       // was: parent.top (i.e. below trigger)
    anchors.left: parent.left
    anchors.right: parent.right
    height: overlay.expandedHeight // covers trigger + content = whole panel
    hoverEnabled: true
    onEntered: {
      overlay.implicitHeight = overlay.expandedHeight
      expandPill(mouseX, mouseY)
    }
    onPositionChanged: expandPill(mouseX, mouseY)
    onExited: {
      if (!overlay.pillFixed && !overlay.menuOpen) {
        overlay.implicitHeight = overlay.triggerHeight
        clockItem.width = 120
        overlay.pillExpanded = false
      }
    }
    onClicked: {
      var pos = clockItem.mapToItem(panelArea, 0, 0)
      var over = mouseX >= pos.x && mouseX <= pos.x + clockItem.width
              && mouseY >= pos.y && mouseY <= pos.y + clockItem.height
      overlay.pillFixed = over          // clock → pin, anywhere else → unpin
      expandPill(mouseX, mouseY)        // update clock size/state right away
    }

    function expandPill(x, y) {
      var pos = clockItem.mapToItem(panelArea, 0, 0)
      var over = overlay.pillFixed || x >= pos.x && x <= pos.x + clockItem.width
              && y >= pos.y && y <= pos.y + clockItem.height
      clockItem.width = over ? 400 : 120
      clockItem.height = over ? 80 : 50
      overlay.pillExpanded = over;
    }
  }

  Rectangle {
    id: trigger
    anchors { 
      top: parent.top;
      left: parent.left;
      right: parent.right
    }
    height: overlay.triggerHeight
    color: "transparent"

  }

  // The visible overlay content (revealed once expanded)
  Rectangle {
    id: content
    anchors { 
      top: trigger.bottom; 
      left: parent.left; 
      right: parent.right 
    }
    height: overlay.expandedHeight - overlay.triggerHeight
    color: "transparent"
    visible: overlay.implicitHeight > overlay.triggerHeight


    Item {
      id: clockItem
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.top: content.top
      anchors.topMargin: 15
      width: 120
      height: 50

      Behavior on width {
        NumberAnimation {
          duration: 200
          easing.type: Easing.Linear
        }
      }

      Behavior on height{
        NumberAnimation {
          duration: 200
          easing.type: Easing.Linear
        }
      }

      Rectangle {
        id: clockRectangle
        anchors.fill: parent
        color: "black"
        radius: 5


        SystemClock {
          id: clock
          precision: SystemClock.Seconds
        }

        Column {
          visible: overlay.pillExpanded
          anchors.left: parent.left
          anchors.top: parent.top
          anchors.topMargin: 35
          anchors.leftMargin: 35

          Item {
            id: root
            property int currentTag: 1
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
                    }
                  }
                }
              }
            }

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

        Column {
          anchors.centerIn: parent
          spacing: 2

          Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatDateTime(clock.date, "hh:mm")
            color: "white"
            font.pixelSize: 18
            font.bold: true
          }

          Text {
            visible: overlay.pillExpanded
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatDateTime(clock.date, "d MMM yyyy")
            color: "#a9b1d6"
            font.pixelSize: 14
          }
        }

        Column {
          visible: overlay.pillExpanded
          anchors.right: parent.right
          anchors.rightMargin: 15
          anchors.verticalCenter: parent.verticalCenter

          Row {
            spacing: 6
            Repeater {
              model: SystemTray.items
              delegate: Item {
                id: trayItem
                required property var modelData
                width: 24
                height: 24

                IconImage {
                  anchors.centerIn: parent
                  width: 20
                  height: 20
                  source: trayItem.modelData.icon
                }

                QsMenuAnchor {
                  id: menuAnchor
                  menu: trayItem.modelData.menu
                  anchor.item: trayItem
                  anchor.edges: Edges.Bottom | Edges.Left
                  anchor.gravity: Edges.Bottom | Edges.Right
                  onOpened: overlay.menuOpen = true
                  onClosed: {
                    overlay.resetPill() 
                  }
                }

                MouseArea {
                  anchors.fill: parent
                  acceptedButtons: Qt.LeftButton | Qt.RightButton
                  onPressed: (mouse) => {
                    if (mouse.button === Qt.RightButton) overlay.menuOpen = true
                  }
                  onClicked: (event) => {
                    if (event.button === Qt.RightButton) menuAnchor.open()
                    else trayItem.modelData.activate()
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}
