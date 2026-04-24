// Generated from SVG file QH.svg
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
            objectName: "filter3834-6"
            id: _qt_node1_defs
            transformOrigin: Item.TopLeft
            Item {
                objectName: "filter3834-6"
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
                    blur: 0.792548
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
        property rect filterRect: Qt.rect(-0.139344, -0.16242, 1.27869, 1.32484)
        function adaptToFilterRect(sx, sy, sw, sh) {
            return Qt.rect(sx + sw * filterRect.x, sy + sh * filterRect.y, sw * filterRect.width, sh * filterRect.height)
        }
    }
    Component {
        id: _qt_node2_container
        Item {
            objectName: "filter3834-6-3"
            id: _qt_node2_defs
            transformOrigin: Item.TopLeft
            Item {
                objectName: "filter3834-6-3"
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
                    blur: 0.792548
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
        property rect filterRect: Qt.rect(-0.139344, -0.16242, 1.27869, 1.32484)
        function adaptToFilterRect(sx, sy, sw, sh) {
            return Qt.rect(sx + sw * filterRect.x, sy + sh * filterRect.y, sw * filterRect.width, sh * filterRect.height)
        }
    }
    Item { // Structure node
        objectName: "Layer_x0020_1"
        id: _qt_node3
        transformOrigin: Item.TopLeft
        Shape {
            objectName: "path5"
            id: _qt_node4
            transformOrigin: Item.TopLeft
            preferredRendererType: Shape.CurveRenderer
            asynchronous: true
            ShapePath {
                id: _qt_node4_fill_stroke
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
            id: _qt_node5
            transformOrigin: Item.TopLeft
            Item { // Structure node
                objectName: "g9"
                id: _qt_node6
                transformOrigin: Item.TopLeft
            }
        }
        Item { // Structure node
            objectName: "g15"
            id: _qt_node7
            transformOrigin: Item.TopLeft
        }
        Item { // Structure node
            objectName: "g19"
            id: _qt_node8
            transformOrigin: Item.TopLeft
        }
        Item { // Structure node
            objectName: "g23"
            id: _qt_node9
            transformOrigin: Item.TopLeft
            Item { // Structure node
                objectName: "g25"
                id: _qt_node10
                transformOrigin: Item.TopLeft
            }
        }
        Item { // Structure node
            objectName: "g31"
            id: _qt_node11
            transformOrigin: Item.TopLeft
            Item { // Structure node
                objectName: "g33"
                id: _qt_node12
                transformOrigin: Item.TopLeft
            }
        }
    }
    Item {
        objectName: "text3788"
        id: _qt_node13
        transformOrigin: Item.TopLeft
        Item { id: textAlignItem_0; x: 4.64567; y: 28.0133}
        Text {
            id: _qt_textItem_0
            anchors.baseline: textAlignItem_0.top
            anchors.left: textAlignItem_0.left
            color: "#ffdf0000"
            textFormat:Text.RichText
            text: "<span style=\"white-space: pre-wrap\"><font color=\"#df0000\"><span style=\"font-family: Arial;font-size: 32px;\">Q</font></span></span>"
            font.family: "Bitstream Vera Sans"
            font.pixelSize:32
            font.hintingPreference: Font.PreferNoHinting
        }
    }
    Item { // Structure node
        objectName: "g3036"
        id: _qt_node14
        transformOrigin: Item.TopLeft
        transform: TransformGroup {
            id: _qt_node14_transform_base_group
            Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(0.19687, 0, 0, 0.19687, 11.5499, 16.8697)}
        }
        Shape {
            preferredRendererType: Shape.CurveRenderer
            asynchronous: true
            objectName: "layer1-9"
            id: _qt_node15
            transformOrigin: Item.TopLeft
            transform: TransformGroup {
                id: _qt_node15_transform_base_group
                Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(34.6706, 0, 0, 32.4484, 363.651, 535.398)}
            }
            ShapePath {
                id: _qt_node16_fill_stroke
                objectName: "svg_path:hl"
                strokeColor: "transparent"
                fillGradient: RadialGradient {
                    centerX: -0.20602
                    centerY: -4.5787
                    centerRadius: 8
                    focalX:-0.20602
                    focalY:-4.5787
                    GradientStop { position: 0; color: "#ffdf0000" }
                    GradientStop { position: 1; color: "#abdf0000" }
                    spread: ShapeGradient.PadSpread
                }
                fillTransform: PlanarTransform.fromAffineMatrix(-1, 0, 0, -1.72018, -0.412041, -13.0272)
                fillRule: ShapePath.WindingFill
                pathHints: ShapePath.PathQuadratic | ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
                PathSvg { path: "M 3.676 -9 Q 1.64912 -9 0.621875 -7.2615 Q 0.10825 -6.39225 0 -5.523 Q -0.10825 -6.39225 -0.621875 -7.2615 Q -1.64912 -9 -3.676 -9 Q -5.48173 -9 -6.68925 -7.85288 Q -8 -6.60768 -8 -4.5 Q -8 -2.57223 -4.57563 1.51631 Q -0.715993 6.12455 0 9 Q 0.684836 6.11206 4.57867 1.48404 Q 8 -2.58238 8 -4.5 Q 8 -6.60768 6.68925 -7.85288 Q 5.48173 -9 3.676 -9 " }
            }
        }
        Shape {
            objectName: "path3762-6-4"
            id: _qt_node17
            property var originalBounds: Qt.rect(116.353, 463.733, 163.806, 140.533)
            width: originalBounds.width
            height: originalBounds.height
            transformOrigin: Item.TopLeft
            preferredRendererType: Shape.CurveRenderer
            asynchronous: true
            ShapePath {
                id: _qt_node17_fill_stroke
                objectName: "svg_path:path3762-6-4"
                strokeColor: "transparent"
                fillGradient: RadialGradient {
                    centerX: 171.487
                    centerY: 511.223
                    centerRadius: 81.9028
                    focalX:171.487
                    focalY:511.223
                    GradientStop { position: 0; color: "#50ffffff" }
                    GradientStop { position: 1; color: "#00000000" }
                    spread: ShapeGradient.PadSpread
                }
                fillTransform: PlanarTransform.fromAffineMatrix(1.15299, -0.673915, 0.39482, 0.67549, -233.633, 270.401)
                fillRule: ShapePath.WindingFill
                pathHints: ShapePath.PathQuadratic | ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
                PathSvg { path: "M 117.301 604.266 Q 115.284 580.529 117.133 553.303 Q 120.831 498.851 140.158 481.409 Q 161.884 461.803 223.194 463.931 Q 253.849 464.995 280.158 469.98 Q 262.273 476.19 240.831 485.366 Q 197.946 503.718 180.158 518.552 Q 163.152 532.734 138.526 569.918 Q 126.213 588.51 117.301 604.266 " }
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
                Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(1.48425, 0, 0, 1.5371, -80.689, -450.594)}
            }
        }
        Shape {
            objectName: "path3762-6-2-3"
            id: _qt_node18
            property var originalBounds: Qt.rect(116.353, 463.733, 163.806, 140.533)
            width: originalBounds.width
            height: originalBounds.height
            transformOrigin: Item.TopLeft
            preferredRendererType: Shape.CurveRenderer
            asynchronous: true
            ShapePath {
                id: _qt_node18_fill_stroke
                objectName: "svg_path:path3762-6-2-3"
                strokeColor: "transparent"
                fillGradient: RadialGradient {
                    centerX: 159.354
                    centerY: 492.632
                    centerRadius: 81.9028
                    focalX:159.354
                    focalY:492.632
                    GradientStop { position: 0; color: "#4affffff" }
                    GradientStop { position: 1; color: "#00000000" }
                    spread: ShapeGradient.PadSpread
                }
                fillTransform: PlanarTransform.fromAffineMatrix(1.08948, -0.715138, 0.446453, 0.656266, -244.933, 290.918)
                fillRule: ShapePath.WindingFill
                pathHints: ShapePath.PathQuadratic | ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
                PathSvg { path: "M 117.301 604.266 Q 115.284 580.529 117.133 553.303 Q 120.831 498.851 140.158 481.409 Q 161.884 461.803 223.194 463.931 Q 253.849 464.995 280.158 469.98 L 245.055 491.482 Q 206.393 515.951 188.606 530.785 Q 171.599 544.967 142.75 576.035 L 117.301 604.266 " }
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
                Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(1.15329, 0.337826, -0.329283, 1.40164, 422.938, -451.905)}
            }
        }
    }
    Shape {
        preferredRendererType: Shape.CurveRenderer
        asynchronous: true
        objectName: "layer1-9-6"
        id: _qt_node19
        transformOrigin: Item.TopLeft
        transform: TransformGroup {
            id: _qt_node19_transform_base_group
            Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(1.67431, 0, 0, 1.56699, 17.1775, 46.3853)}
        }
        ShapePath {
            id: _qt_node20_fill_stroke
            objectName: "svg_path:hl-8"
            strokeColor: "transparent"
            fillColor: "#ffdf0000"
            fillRule: ShapePath.WindingFill
            pathHints: ShapePath.PathQuadratic | ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
            PathSvg { path: "M 3.676 -9 Q 1.64912 -9 0.621875 -7.2615 Q 0.10825 -6.39225 0 -5.523 Q -0.10825 -6.39225 -0.621875 -7.2615 Q -1.64912 -9 -3.676 -9 Q -5.48173 -9 -6.68925 -7.85288 Q -8 -6.60768 -8 -4.5 Q -8 -2.57223 -4.57563 1.51631 Q -0.715993 6.12455 0 9 Q 0.684836 6.11206 4.57867 1.48404 Q 8 -2.58238 8 -4.5 Q 8 -6.60768 6.68925 -7.85288 Q 5.48173 -9 3.676 -9 " }
        }
    }
    Item {
        objectName: "text3788-4"
        id: _qt_node21
        transformOrigin: Item.TopLeft
        transform: TransformGroup {
            id: _qt_node21_transform_base_group
            Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(-1, 0, 0, -1, 0, 0)}
        }
        Item { id: textAlignItem_1; x: -162.688; y: -213.515}
        Text {
            id: _qt_textItem_1
            anchors.baseline: textAlignItem_1.top
            anchors.left: textAlignItem_1.left
            color: "#ffdf0000"
            textFormat:Text.RichText
            text: "<span style=\"white-space: pre-wrap\"><font color=\"#df0000\"><span style=\"font-family: Arial;font-size: 32px;\">Q</font></span></span>"
            font.family: "Bitstream Vera Sans"
            font.pixelSize:32
            font.hintingPreference: Font.PreferNoHinting
        }
    }
    Shape {
        preferredRendererType: Shape.CurveRenderer
        asynchronous: true
        objectName: "layer1-9-6-5"
        id: _qt_node22
        transformOrigin: Item.TopLeft
        transform: TransformGroup {
            id: _qt_node22_transform_base_group
            Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(-1.67431, 0, 0, -1.56699, 150.156, 195.143)}
        }
        ShapePath {
            id: _qt_node23_fill_stroke
            objectName: "svg_path:hl-8-1"
            strokeColor: "transparent"
            fillColor: "#ffdf0000"
            fillRule: ShapePath.WindingFill
            pathHints: ShapePath.PathQuadratic | ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
            PathSvg { path: "M 3.676 -9 Q 1.64912 -9 0.621875 -7.2615 Q 0.10825 -6.39225 0 -5.523 Q -0.10825 -6.39225 -0.621875 -7.2615 Q -1.64912 -9 -3.676 -9 Q -5.48173 -9 -6.68925 -7.85288 Q -8 -6.60768 -8 -4.5 Q -8 -2.57223 -4.57563 1.51631 Q -0.715993 6.12455 0 9 Q 0.684836 6.11206 4.57867 1.48404 Q 8 -2.58238 8 -4.5 Q 8 -6.60768 6.68925 -7.85288 Q 5.48173 -9 3.676 -9 " }
        }
    }
}
