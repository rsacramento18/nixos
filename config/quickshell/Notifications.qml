import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts

Scope {
  id: root
  property bool centerOpen: false
  ListModel { id: history }

  NotificationServer {
    id: server
    actionsSupported: true
    bodySupported: true
    imageSupported: true
    onNotification: n => {
      history.insert(0, {
        summary: n.summary,
        body: n.body,
        appName: n.appName,
        urgency: n.urgency,
        time: Qt.formatDateTime(new Date(), "HH:mm")
      })
      n.tracked = true
    }
  }

  IpcHandler {
    target: "notifications"
    function toggle(): void { root.centerOpen = !root.centerOpen }
    function show(): void { root.centerOpen = true }
    function hide(): void { root.centerOpen = false }
  }

  // this is a single notification
  PanelWindow {
    anchors { top: true; right: true }
    margins { top: 12; right: 12 }

    implicitWidth: 380
    implicitHeight: Math.max(1, column.implicitHeight)
    color: "transparent"

    exclusionMode: ExclusionMode.Ignore

    ColumnLayout {
      id: column
      width: parent.width
      spacing: 10

      Repeater {
        model: server.trackedNotifications
        delegate: Rectangle {
          id: card
          required property var modelData

          Timer {
            running: card.modelData.urgency !== NotificationUrgency.Critical
            interval: 5000
            onTriggered: card.modelData.dismiss()
          }

          Layout.fillWidth: true
          Layout.preferredHeight: 60
          // Layout.preferredHeight: layout.implicitHeight + 20
          radius: 5
          color: "black"
          border.width: 2
          border.color:  modelData.urgency === NotificationUrgency.Critical
            ? "red" : "black"

          RowLayout {
            id: layout
            anchors.fill: parent
            anchors.margins: 10
            spacing: 10

            Image {
              Layout.preferredHeight: 36
              Layout.preferredWidth: 36
              Layout.alignment: Qt.AlignTop
              fillMode: Image.PreserveAspectFit
              visible: source.toString() !== ""
              source: card.modelData.image || card.modelData.appIcon || ""
            }

            ColumnLayout {
              Layout.fillWidth: true
              spacing: 2

              Text {
                Layout.fillWidth: true
                text: card.modelData.summary
                color: "white"
                font.family: "Berkeley Mono"
                font.pixelSize: 16 
                font.bold: true
                elide: Text.ElideRight
              }

              Text {
                Layout.fillWidth: true
                visible: text !== ""
                text: card.modelData.body
                color: "#a9b1d6"
                font.family: "Berkeley Mono"
                font.pixelSize: 14 
                font.bold: true
                wrapMode: Text.WordWrap
              }
            }
          }

          MouseArea {
            anchors.fill: parent
            onClicked: card.modelData.dismiss()
          }
        }
      }
    }
  }

  // notification center
  PanelWindow {
    visible: root.centerOpen
    anchors { top: true; right: true }
    margins { top: 12; right: 12 }

    exclusionMode: ExclusionMode.Ignore

    implicitWidth: 380
    implicitHeight: centerCol.implicitHeight + 24
    color: "transparent"

    Rectangle {
      anchors.fill: parent
      radius: 10
      color: "black"

      ColumnLayout {
        id: centerCol
        anchors.fill: parent
        anchors.margins: 12
        spacing: 10

        RowLayout {
          Layout.fillWidth: true

          Text {
            Layout.fillWidth: true
            text: "Notifications"
            color: "white"
            font.family: "Berkeley Mono"
            font.pixelSize: 18
            font.bold: true
            elide: Text.ElideRight
          }

          Text {
            text: "Clear all"
            visible: history.count > 0
            color: "#a9b1d6"
            font.family: "Berkeley Mono"
            font.pixelSize: 14

            MouseArea {
              anchors.fill: parent
              onClicked: history.clear()
            }
          }
        }

        RowLayout {
          Layout.fillWidth: true
          // anchors.fill: parent
          anchors.margins: 20

          Text {
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            text: "no notifications"
            visible: history.count === 0
            color: "#a9b1d6"
            font.family: "Berkeley Mono"
            font.pixelSize: 14
          }
        }


        ColumnLayout {
          width: parent.width
          spacing: 10

          Repeater {
            model: history
              delegate: Rectangle {
                id: cardCol
                required property var modelData
                required property int index 
                Layout.fillWidth: true
                // Layout.preferredHeight: 60
                Layout.preferredHeight: layoutNotification.implicitHeight + 20
                radius: 5
                color: "black"
                border.width: 2
                border.color:  modelData.urgency === NotificationUrgency.Critical
                  ? "red" : "#444b6a"

                RowLayout {
                  id: layoutNotification
                  anchors.fill: parent
                  anchors.margins: 10
                  spacing: 10

                  ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    RowLayout {
                      Text {
                        Layout.fillWidth: true
                        text: modelData.summary
                        color: "white"
                        font.family: "Berkeley Mono"
                        font.pixelSize: 16 
                        font.bold: true
                        elide: Text.ElideRight
                      }

                      Text {
                        text: modelData.time
                        color: "#444b6a"
                        font.family: "Berkeley Mono"
                        font.pixelSize: 13 
                      }

                      Text {
                        text: "x"
                        color: "#444b6a"
                        font.family: "Berkeley Mono"
                        font.pixelSize: 15 
                        MouseArea {
                          anchors.fill:parent
                          onClicked: history.remove(index)
                        }
                      }
                    }

                    Text {
                      Layout.fillWidth: true
                      visible: text !== ""
                      text: modelData.body
                      color: "#a9b1d6"
                      font.family: "Berkeley Mono"
                      font.pixelSize: 14 
                      font.bold: true
                      wrapMode: Text.WordWrap
                    }

                    Text {
                      visible: modelData !== ""
                      text: modelData.appName
                      color: "#444b6a"
                      font.family: "Berkeley Mono"
                      font.pixelSize: 15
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



