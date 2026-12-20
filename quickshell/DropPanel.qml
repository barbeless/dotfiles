import QtQuick
import QtQuick.Shapes

Item {
  id: root

  property bool open: false
  property color color: "black"
  property real r: 24

  default property alias content: holder.data
  property alias background: bg
  property alias  hitArea: hit

  readonly property real fullW: holder.childrenRect.width
  readonly property real fullH: holder.childrenRect.height
  property real h: open ? fullH : 0

  Behavior on h {
    NumberAnimation { duration: 350; easing.type: Easing.OutCubic }
  }

  width: fullW
  height: h

  Shape {
    id: bg
    x: -root.r
    width: root.fullW + 2 * root.r
    height: root.h
    visible: root.h > 1
    preferredRendererType: Shape.CurveRenderer

    ShapePath {
      id: path
      readonly property real r: root.r
      readonly property real w: root.fullW
      readonly property real h: Math.max(root.h, 2 * r)
      fillColor: root.color
      strokeWidth: -1

      startX: 0; startY: 0
      PathLine { x: path.w + 2 * path.r; y: 0 }
      PathArc { x: path.w + path.r; y: path.r; radiusX: path.r; radiusY: path.r; direction: PathArc.Counterclockwise }
      PathLine { x: path.w + path.r; y: path.h - path.r }
      PathArc { x: path.w; y: path.h; radiusX: path.r; radiusY: path.r }
      PathLine { x: 2 * path.r; y: path.h }
      PathArc { x: path.r; y: path.h - path.r; radiusX: path.r; radiusY: path.r }
      PathLine { x: path.r; y: path.r }
      PathArc { x: 0; y: 0; radiusX: path.r; radiusY: path.r; direction: PathArc.Counterclockwise }
    }

  }

  Item {
    id: holder
    width: root.fullW
    height: root.h
    clip: true
    opacity: root.h / Math.max(root.fullH, 1)
  }
  Item {
  id: hit
  x: -root.r
  width: root.fullW + 2 * root.r
  height: root.h
}
}
