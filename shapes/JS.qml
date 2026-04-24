// Generated from SVG file JS.svg
import QtQuick
import QtQuick.VectorImage
import QtQuick.VectorImage.Helpers
import QtQuick.Shapes
import QtQuick.Effects

Item {
    implicitWidth: 167
    implicitHeight: 242
    component AnimationsInfo : QtObject
    {
        property bool paused: false
        property int loops: 1
        signal restart()
    }
    property AnimationsInfo animations : AnimationsInfo {}
    Item {
        width: 1
        height: 1
        ItemSpy { id: __qt_toplevel_scale_itemspy; anchors.fill: parent }
    }
    transform: [
        Scale { xScale: width / 167.087; yScale: height / 242.667 }
    ]
    objectName: "svg2"
    id: _qt_node0
    transformOrigin: Item.TopLeft
    Component {
        id: _qt_node1_container
        Item {
            objectName: "filter3803"
            id: _qt_node1_defs
            transformOrigin: Item.TopLeft
            Item {
                objectName: "filter3803"
                id: _qt_node1
                transformOrigin: Item.TopLeft
                property real originalWidth: filterSourceItem.sourceItem.originalBounds.width
                property real originalHeight: filterSourceItem.sourceItem.originalBounds.height
                property rect filterRect: _qt_node1_filterParameters.adaptToFilterRect(0, 0, originalWidth, originalHeight)
                MultiEffect {
                    id: _qt_node1_primitive0
                    visible: false
                    source: filterSourceItem
                    blurEnabled: true
                    width: source.width
                    height: source.height
                    blur: 1
                    blurMax: 64
                }
                ShaderEffectSource {
                    id: _qt_node1_output_0
                    property real fpx1: parent.filterRect.x
                    property real fpy1: parent.filterRect.y
                    property real fpx2: parent.filterRect.x + parent.filterRect.width
                    property real fpy2: parent.filterRect.y + parent.filterRect.height
                    sourceItem: _qt_node1_primitive0
                    sourceRect: Qt.rect(fpx1 - parent.filterRect.x, fpy1 - parent.filterRect.y, width, height)
                    x: fpx1
                    y: fpy1
                    width: fpx2 - fpx1
                    height: fpy2 - fpy1
                    ItemSpy {
                        id: _qt_node1_primitive0_itemspy
                        anchors.fill: parent
                    }
                    textureSize: _qt_node1_primitive0_itemspy.requiredTextureSize
                }
            }
        }
    }
    
    QtObject {
        id: _qt_node1_filterParameters
        property int wrapMode: ShaderEffectSource.ClampToEdge
        property rect filterRect: Qt.rect(-0.330689, -0.164366, 1.66138, 1.32873)
        function adaptToFilterRect(sx, sy, sw, sh) {
            return Qt.rect(sx + sw * filterRect.x, sy + sh * filterRect.y, sw * filterRect.width, sh * filterRect.height)
        }
    }
    Component {
        id: _qt_node2_container
        Item {
            objectName: "filter3803-1"
            id: _qt_node2_defs
            transformOrigin: Item.TopLeft
            Item {
                objectName: "filter3803-1"
                id: _qt_node2
                transformOrigin: Item.TopLeft
                property real originalWidth: filterSourceItem.sourceItem.originalBounds.width
                property real originalHeight: filterSourceItem.sourceItem.originalBounds.height
                property rect filterRect: _qt_node2_filterParameters.adaptToFilterRect(0, 0, originalWidth, originalHeight)
                MultiEffect {
                    id: _qt_node2_primitive0
                    visible: false
                    source: filterSourceItem
                    blurEnabled: true
                    width: source.width
                    height: source.height
                    blur: 1
                    blurMax: 64
                }
                ShaderEffectSource {
                    id: _qt_node2_output_0
                    property real fpx1: parent.filterRect.x
                    property real fpy1: parent.filterRect.y
                    property real fpx2: parent.filterRect.x + parent.filterRect.width
                    property real fpy2: parent.filterRect.y + parent.filterRect.height
                    sourceItem: _qt_node2_primitive0
                    sourceRect: Qt.rect(fpx1 - parent.filterRect.x, fpy1 - parent.filterRect.y, width, height)
                    x: fpx1
                    y: fpy1
                    width: fpx2 - fpx1
                    height: fpy2 - fpy1
                    ItemSpy {
                        id: _qt_node2_primitive0_itemspy
                        anchors.fill: parent
                    }
                    textureSize: _qt_node2_primitive0_itemspy.requiredTextureSize
                }
            }
        }
    }
    
    QtObject {
        id: _qt_node2_filterParameters
        property int wrapMode: ShaderEffectSource.ClampToEdge
        property rect filterRect: Qt.rect(-0.330689, -0.164366, 1.66138, 1.32873)
        function adaptToFilterRect(sx, sy, sw, sh) {
            return Qt.rect(sx + sw * filterRect.x, sy + sh * filterRect.y, sw * filterRect.width, sh * filterRect.height)
        }
    }
    Component {
        id: _qt_node3_container
        Item {
            objectName: "filter3803-73"
            id: _qt_node3_defs
            transformOrigin: Item.TopLeft
            Item {
                objectName: "filter3803-73"
                id: _qt_node3
                transformOrigin: Item.TopLeft
                property real originalWidth: filterSourceItem.sourceItem.originalBounds.width
                property real originalHeight: filterSourceItem.sourceItem.originalBounds.height
                property rect filterRect: _qt_node3_filterParameters.adaptToFilterRect(0, 0, originalWidth, originalHeight)
                MultiEffect {
                    id: _qt_node3_primitive0
                    visible: false
                    source: filterSourceItem
                    blurEnabled: true
                    width: source.width
                    height: source.height
                    blur: 1
                    blurMax: 64
                }
                ShaderEffectSource {
                    id: _qt_node3_output_0
                    property real fpx1: parent.filterRect.x
                    property real fpy1: parent.filterRect.y
                    property real fpx2: parent.filterRect.x + parent.filterRect.width
                    property real fpy2: parent.filterRect.y + parent.filterRect.height
                    sourceItem: _qt_node3_primitive0
                    sourceRect: Qt.rect(fpx1 - parent.filterRect.x, fpy1 - parent.filterRect.y, width, height)
                    x: fpx1
                    y: fpy1
                    width: fpx2 - fpx1
                    height: fpy2 - fpy1
                    ItemSpy {
                        id: _qt_node3_primitive0_itemspy
                        anchors.fill: parent
                    }
                    textureSize: _qt_node3_primitive0_itemspy.requiredTextureSize
                }
            }
        }
    }
    
    QtObject {
        id: _qt_node3_filterParameters
        property int wrapMode: ShaderEffectSource.ClampToEdge
        property rect filterRect: Qt.rect(-0.330689, -0.164366, 1.66138, 1.32873)
        function adaptToFilterRect(sx, sy, sw, sh) {
            return Qt.rect(sx + sw * filterRect.x, sy + sh * filterRect.y, sw * filterRect.width, sh * filterRect.height)
        }
    }
    Item { // Structure node
        objectName: "Layer_x0020_1"
        id: _qt_node4
        transformOrigin: Item.TopLeft
        Shape {
            objectName: "path5"
            id: _qt_node5
            transformOrigin: Item.TopLeft
            preferredRendererType: Shape.CurveRenderer
            asynchronous: true
            ShapePath {
                id: _qt_node5_fill_stroke
                objectName: "svg_path:path5"
                strokeColor: "#ff000000"
                strokeWidth: 0.5
                capStyle: ShapePath.FlatCap
                joinStyle: ShapePath.MiterJoin
                miterLimit: 4
                fillColor: "#ffffffff"
                fillRule: ShapePath.WindingFill
                pathHints: ShapePath.PathQuadratic | ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
                PathSvg { path: "M 166.837 235.548 Q 166.837 238.382 164.82 240.399 Q 162.803 242.417 159.966 242.417 L 7.11084 242.417 Q 4.28003 242.417 2.26483 240.399 Q 0.25 238.381 0.25 235.548 L 0.25 7.12012 Q 0.25 4.28665 2.26483 2.26855 Q 4.28012 0.25 7.11084 0.25 L 159.966 0.25 Q 162.803 0.25 164.82 2.26855 Q 166.837 4.28602 166.837 7.12012 L 166.837 235.548 " }
            }
        }
        Item { // Structure node
            objectName: "g7"
            id: _qt_node6
            transformOrigin: Item.TopLeft
            Item { // Structure node
                objectName: "g9"
                id: _qt_node7
                transformOrigin: Item.TopLeft
            }
        }
        Item { // Structure node
            objectName: "g15"
            id: _qt_node8
            transformOrigin: Item.TopLeft
        }
        Item { // Structure node
            objectName: "g19"
            id: _qt_node9
            transformOrigin: Item.TopLeft
        }
        Item { // Structure node
            objectName: "g23"
            id: _qt_node10
            transformOrigin: Item.TopLeft
            Item { // Structure node
                objectName: "g25"
                id: _qt_node11
                transformOrigin: Item.TopLeft
            }
        }
        Item { // Structure node
            objectName: "g31"
            id: _qt_node12
            transformOrigin: Item.TopLeft
            Item { // Structure node
                objectName: "g33"
                id: _qt_node13
                transformOrigin: Item.TopLeft
            }
        }
    }
    Item { // Structure node
        objectName: "g3886"
        id: _qt_node14
        transformOrigin: Item.TopLeft
        transform: TransformGroup {
            id: _qt_node14_transform_base_group
            Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(0.198611, 0, 0, 0.198611, 10.0835, 15.4289)}
        }
        Shape {
            preferredRendererType: Shape.CurveRenderer
            asynchronous: true
            objectName: "layer1-7-1"
            id: _qt_node15
            transformOrigin: Item.TopLeft
            transform: TransformGroup {
                id: _qt_node15_transform_base_group
                Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(31.7541, 0, 0, 29.0331, 371.738, 526.709)}
            }
            ShapePath {
                id: _qt_node16_fill_stroke
                objectName: "svg_path:sl-5"
                strokeColor: "transparent"
                fillGradient: RadialGradient {
                    centerX: -0.15782
                    centerY: -8.83454
                    centerRadius: 7.9997
                    focalX:-0.15782
                    focalY:-8.83454
                    GradientStop { position: 0; color: "#ff000000" }
                    GradientStop { position: 1; color: "#a5000000" }
                    spread: ShapeGradient.PadSpread
                }
                fillTransform: PlanarTransform.fromAffineMatrix(-1.58427, -0.0234981, 0.0307198, -2.47757, -0.248564, -26.7135)
                fillRule: ShapePath.WindingFill
                pathHints: ShapePath.PathQuadratic | ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
                PathSvg { path: "M 7.989 3.103 Q 7.84249 0.646794 2.78644 -6.13626 Q 0.0954873 -9.74636 0 -10.5 Q -0.0954615 -9.74696 -2.78525 -6.13857 Q -7.84246 0.645755 -7.989 3.103 Q -8.1064 5.0953 -6.993 6.207 Q -6.03855 7.16 -4.599 7.16 Q -3.65503 7.1489 -2.62043 6.15645 Q -2.03793 5.59767 -1.18635 4.41791 Q -0.836832 3.93369 -0.726 3.819 Q -0.537662 4.37623 -1.50875 7.4285 Q -2.48628 10.501 -2.905 10.501 L 2.906 10.501 Q 2.48728 10.501 1.50975 7.4285 Q 0.538662 4.37623 0.727 3.819 Q 0.818254 3.91807 1.10514 4.34767 Q 2.93871 7.09343 4.601 7.16 Q 6.04001 7.15915 6.99363 6.20662 Q 8.10639 5.09513 7.989 3.103 " }
            }
        }
        Shape {
            objectName: "path3762-6"
            id: _qt_node17
            property var originalBounds: Qt.rect(119.591, 410.214, 170.679, 164.169)
            width: originalBounds.width
            height: originalBounds.height
            transformOrigin: Item.TopLeft
            preferredRendererType: Shape.CurveRenderer
            asynchronous: true
            ShapePath {
                id: _qt_node17_fill_stroke
                objectName: "svg_path:path3762-6"
                strokeColor: "transparent"
                fillGradient: RadialGradient {
                    centerX: 168.025
                    centerY: 509.476
                    centerRadius: 81.9028
                    focalX:168.025
                    focalY:509.476
                    GradientStop { position: 0; color: "#6fffffff" }
                    GradientStop { position: 1; color: "#00000000" }
                    spread: ShapeGradient.PadSpread
                }
                fillTransform: PlanarTransform.fromAffineMatrix(1.25656, -0.777406, 0.336638, 0.536126, -221.202, 359.243)
                fillRule: ShapePath.WindingFill
                pathHints: ShapePath.PathQuadratic | ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
                PathSvg { path: "M 122.357 574.383 Q 119.076 558.116 119.661 538.361 Q 120.831 498.851 140.158 481.409 Q 161.884 461.803 228.249 434.048 Q 261.432 420.17 290.27 410.214 L 245.886 455.483 Q 197.946 503.718 180.158 518.552 Q 163.152 532.734 141.054 554.977 L 122.357 574.383 " }
            }
        }
        ShaderEffectSource {
            id: _qt_node17_se
            ItemSpy {
                id: _qt_node17_itemspy
                anchors.fill: parent
            }
            hideSource: true
            wrapMode: _qt_node1_filterParameters.wrapMode
            sourceItem: _qt_node17
            sourceRect: _qt_node1_filterParameters.adaptToFilterRect(_qt_node17.originalBounds.x, _qt_node17.originalBounds.y, _qt_node17.originalBounds.width, _qt_node17.originalBounds.height)
            textureSize: _qt_node17_itemspy.requiredTextureSize
            width: sourceRect.width
            height: sourceRect.height
            visible: false
        }
        Loader {
            id: _qt_node1__qt_node17_effect
            property var filterSourceItem: _qt_node17_se
            sourceComponent: _qt_node1_container
            property real sourceX: _qt_node17.originalBounds.x
            property real sourceY: _qt_node17.originalBounds.y
            width: _qt_node17.originalBounds.width
            height: _qt_node17.originalBounds.height
            transform: TransformGroup {
                id: _qt_node1__qt_node17_effect_transform_base_group
                Translate { x: _qt_node1__qt_node17_effect.sourceX; y: _qt_node1__qt_node17_effect.sourceY }
                Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(1.64246, -1.08237, 1.34478, 1.57955, -783.504, -14.7517)}
            }
        }
        Shape {
            objectName: "path3762-6-0"
            id: _qt_node18
            property var originalBounds: Qt.rect(119.591, 410.214, 170.679, 164.169)
            width: originalBounds.width
            height: originalBounds.height
            transformOrigin: Item.TopLeft
            preferredRendererType: Shape.CurveRenderer
            asynchronous: true
            ShapePath {
                id: _qt_node18_fill_stroke
                objectName: "svg_path:path3762-6-0"
                strokeColor: "transparent"
                fillGradient: RadialGradient {
                    centerX: 168.025
                    centerY: 509.476
                    centerRadius: 81.9028
                    focalX:168.025
                    focalY:509.476
                    GradientStop { position: 0; color: "#7dffffff" }
                    GradientStop { position: 1; color: "#00000000" }
                    spread: ShapeGradient.PadSpread
                }
                fillTransform: PlanarTransform.fromAffineMatrix(1.25656, -0.777406, 0.336638, 0.536126, -221.202, 359.243)
                fillRule: ShapePath.WindingFill
                pathHints: ShapePath.PathQuadratic | ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
                PathSvg { path: "M 122.357 574.383 Q 119.076 558.116 119.661 538.361 Q 120.831 498.851 140.158 481.409 Q 161.884 461.803 228.249 434.048 Q 261.432 420.17 290.27 410.214 L 245.886 455.483 Q 197.946 503.718 180.158 518.552 Q 163.152 532.734 141.054 554.977 L 122.357 574.383 " }
            }
        }
        ShaderEffectSource {
            id: _qt_node18_se
            ItemSpy {
                id: _qt_node18_itemspy
                anchors.fill: parent
            }
            hideSource: true
            wrapMode: _qt_node2_filterParameters.wrapMode
            sourceItem: _qt_node18
            sourceRect: _qt_node2_filterParameters.adaptToFilterRect(_qt_node18.originalBounds.x, _qt_node18.originalBounds.y, _qt_node18.originalBounds.width, _qt_node18.originalBounds.height)
            textureSize: _qt_node18_itemspy.requiredTextureSize
            width: sourceRect.width
            height: sourceRect.height
            visible: false
        }
        Loader {
            id: _qt_node2__qt_node18_effect
            property var filterSourceItem: _qt_node18_se
            sourceComponent: _qt_node2_container
            property real sourceX: _qt_node18.originalBounds.x
            property real sourceY: _qt_node18.originalBounds.y
            width: _qt_node18.originalBounds.width
            height: _qt_node18.originalBounds.height
            transform: TransformGroup {
                id: _qt_node2__qt_node18_effect_transform_base_group
                Translate { x: _qt_node2__qt_node18_effect.sourceX; y: _qt_node2__qt_node18_effect.sourceY }
                Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(2.48953, -0.123763, 1.12846, 2.89224, -742.116, -945.228)}
            }
        }
        Shape {
            objectName: "path3762-6-2"
            id: _qt_node19
            property var originalBounds: Qt.rect(119.591, 410.214, 170.679, 164.169)
            width: originalBounds.width
            height: originalBounds.height
            transformOrigin: Item.TopLeft
            preferredRendererType: Shape.CurveRenderer
            asynchronous: true
            ShapePath {
                id: _qt_node19_fill_stroke
                objectName: "svg_path:path3762-6-2"
                strokeColor: "transparent"
                fillGradient: RadialGradient {
                    centerX: 168.025
                    centerY: 509.476
                    centerRadius: 81.9028
                    focalX:168.025
                    focalY:509.476
                    GradientStop { position: 0; color: "#3cffffff" }
                    GradientStop { position: 1; color: "#00000000" }
                    spread: ShapeGradient.PadSpread
                }
                fillTransform: PlanarTransform.fromAffineMatrix(1.25656, -0.777406, 0.336638, 0.536126, -221.202, 359.243)
                fillRule: ShapePath.WindingFill
                pathHints: ShapePath.PathQuadratic | ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
                PathSvg { path: "M 122.357 574.383 Q 119.076 558.116 119.661 538.361 Q 120.831 498.851 140.158 481.409 Q 161.884 461.803 228.249 434.048 Q 261.432 420.17 290.27 410.214 L 245.886 455.483 Q 197.946 503.718 180.158 518.552 Q 163.152 532.734 141.054 554.977 L 122.357 574.383 " }
            }
        }
        ShaderEffectSource {
            id: _qt_node19_se
            ItemSpy {
                id: _qt_node19_itemspy
                anchors.fill: parent
            }
            hideSource: true
            wrapMode: _qt_node3_filterParameters.wrapMode
            sourceItem: _qt_node19
            sourceRect: _qt_node3_filterParameters.adaptToFilterRect(_qt_node19.originalBounds.x, _qt_node19.originalBounds.y, _qt_node19.originalBounds.width, _qt_node19.originalBounds.height)
            textureSize: _qt_node19_itemspy.requiredTextureSize
            width: sourceRect.width
            height: sourceRect.height
            visible: false
        }
        Loader {
            id: _qt_node3__qt_node19_effect
            property var filterSourceItem: _qt_node19_se
            sourceComponent: _qt_node3_container
            property real sourceX: _qt_node19.originalBounds.x
            property real sourceY: _qt_node19.originalBounds.y
            width: _qt_node19.originalBounds.width
            height: _qt_node19.originalBounds.height
            transform: TransformGroup {
                id: _qt_node3__qt_node19_effect_transform_base_group
                Translate { x: _qt_node3__qt_node19_effect.sourceX; y: _qt_node3__qt_node19_effect.sourceY }
                Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(1.9427, -0.30841, 0.573402, 1.99365, -290.378, -568.346)}
            }
        }
        Shape {
            objectName: "rect3865"
            id: _qt_node20
            transformOrigin: Item.TopLeft
            preferredRendererType: Shape.CurveRenderer
            asynchronous: true
            ShapePath {
                id: _qt_node20_fill_stroke
                objectName: "svg_path:rect3865"
                strokeColor: "transparent"
                fillColor: "#fffffeff"
                fillRule: ShapePath.WindingFill
                pathHints: ShapePath.PathQuadratic | ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
                PathSvg { path: "M 19.9932 106.65 L 19.9932 960.931 L 697.15 960.931 L 697.15 106.65 L 19.9932 106.65 M 371.743 221.869 Q 374.775 243.749 460.214 348.561 Q 620.747 545.495 625.4 616.806 Q 629.127 674.645 593.802 706.911 Q 563.53 734.563 517.837 734.588 Q 465.05 732.655 406.812 652.932 Q 397.703 640.463 394.806 637.588 Q 388.825 653.766 419.659 742.383 Q 450.697 831.588 463.993 831.588 L 279.493 831.588 Q 292.789 831.588 323.828 742.383 Q 354.661 653.766 348.681 637.588 Q 345.162 640.917 334.065 654.971 Q 307.018 689.224 288.517 705.448 Q 255.657 734.265 225.681 734.588 Q 179.971 734.588 149.672 706.922 Q 114.328 674.65 118.056 616.806 Q 122.709 545.465 283.299 348.495 Q 368.712 243.732 371.743 221.869 " }
            }
        }
    }
    Item {
        objectName: "text3788-2"
        id: _qt_node21
        transformOrigin: Item.TopLeft
        transform: TransformGroup {
            id: _qt_node21_transform_base_group
            Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(-1, 0, 0, -1, 0, 0)}
        }
        Item { id: textAlignItem_0; x: -157.421; y: -215.794}
        Text {
            id: _qt_textItem_0
            anchors.baseline: textAlignItem_0.top
            anchors.left: textAlignItem_0.left
            color: "#ff000000"
            textFormat:Text.RichText
            text: "<span style=\"white-space: pre-wrap\"><span style=\"font-family: Arial;font-size: 32px;\">J</span></span>"
            font.family: "Bitstream Vera Sans"
            font.pixelSize:32
            font.hintingPreference: Font.PreferNoHinting
        }
    }
    Shape {
        preferredRendererType: Shape.CurveRenderer
        asynchronous: true
        objectName: "layer1-7-8"
        id: _qt_node22
        transformOrigin: Item.TopLeft
        transform: TransformGroup {
            id: _qt_node22_transform_base_group
            Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(-1.50859, 0, 0, -1.37933, 150.225, 198.044)}
        }
        ShapePath {
            id: _qt_node23_fill_stroke
            objectName: "svg_path:sl-0"
            strokeColor: "transparent"
            fillColor: "#ff000000"
            fillRule: ShapePath.WindingFill
            pathHints: ShapePath.PathQuadratic | ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
            PathSvg { path: "M 7.989 3.103 Q 7.84249 0.646794 2.78644 -6.13626 Q 0.0954873 -9.74636 0 -10.5 Q -0.0954615 -9.74696 -2.78525 -6.13857 Q -7.84246 0.645755 -7.989 3.103 Q -8.1064 5.0953 -6.993 6.207 Q -6.03855 7.16 -4.599 7.16 Q -3.65503 7.1489 -2.62043 6.15645 Q -2.03793 5.59767 -1.18635 4.41791 Q -0.836832 3.93369 -0.726 3.819 Q -0.537662 4.37623 -1.50875 7.4285 Q -2.48628 10.501 -2.905 10.501 L 2.906 10.501 Q 2.48728 10.501 1.50975 7.4285 Q 0.538662 4.37623 0.727 3.819 Q 0.818254 3.91807 1.10514 4.34767 Q 2.93871 7.09343 4.601 7.16 Q 6.04001 7.15915 6.99363 6.20662 Q 8.10639 5.09513 7.989 3.103 " }
        }
    }
    Item {
        objectName: "text3788"
        id: _qt_node24
        transformOrigin: Item.TopLeft
        Item { id: textAlignItem_1; x: 9.49982; y: 28.0133}
        Text {
            id: _qt_textItem_1
            anchors.baseline: textAlignItem_1.top
            anchors.left: textAlignItem_1.left
            color: "#ff000000"
            textFormat:Text.RichText
            text: "<span style=\"white-space: pre-wrap\"><span style=\"font-family: Arial;font-size: 32px;\">J</span></span>"
            font.family: "Bitstream Vera Sans"
            font.pixelSize:32
            font.hintingPreference: Font.PreferNoHinting
        }
    }
    Shape {
        preferredRendererType: Shape.CurveRenderer
        asynchronous: true
        objectName: "layer1-7"
        id: _qt_node25
        transformOrigin: Item.TopLeft
        transform: TransformGroup {
            id: _qt_node25_transform_base_group
            Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(1.50859, 0, 0, 1.37933, 16.929, 45.0662)}
        }
        ShapePath {
            id: _qt_node26_fill_stroke
            objectName: "svg_path:sl"
            strokeColor: "transparent"
            fillColor: "#ff000000"
            fillRule: ShapePath.WindingFill
            pathHints: ShapePath.PathQuadratic | ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
            PathSvg { path: "M 7.989 3.103 Q 7.84249 0.646794 2.78644 -6.13626 Q 0.0954873 -9.74636 0 -10.5 Q -0.0954615 -9.74696 -2.78525 -6.13857 Q -7.84246 0.645755 -7.989 3.103 Q -8.1064 5.0953 -6.993 6.207 Q -6.03855 7.16 -4.599 7.16 Q -3.65503 7.1489 -2.62043 6.15645 Q -2.03793 5.59767 -1.18635 4.41791 Q -0.836832 3.93369 -0.726 3.819 Q -0.537662 4.37623 -1.50875 7.4285 Q -2.48628 10.501 -2.905 10.501 L 2.906 10.501 Q 2.48728 10.501 1.50975 7.4285 Q 0.538662 4.37623 0.727 3.819 Q 0.818254 3.91807 1.10514 4.34767 Q 2.93871 7.09343 4.601 7.16 Q 6.04001 7.15915 6.99363 6.20662 Q 8.10639 5.09513 7.989 3.103 " }
        }
    }
}
