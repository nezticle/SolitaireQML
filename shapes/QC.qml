// Generated from SVG file QC.svg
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
            objectName: "filter3834-7"
            id: _qt_node2_defs
            transformOrigin: Item.TopLeft
            Item {
                objectName: "filter3834-7"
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
    Component {
        id: _qt_node3_container
        Item {
            objectName: "filter3834"
            id: _qt_node3_defs
            transformOrigin: Item.TopLeft
            Item {
                objectName: "filter3834"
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
                    blur: 0.792548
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
        property rect filterRect: Qt.rect(-0.139344, -0.16242, 1.27869, 1.32484)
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
    Item {
        objectName: "text3788"
        id: _qt_node14
        transformOrigin: Item.TopLeft
        Item { id: textAlignItem_0; x: 5.11055; y: 27.5484}
        Text {
            id: _qt_textItem_0
            anchors.baseline: textAlignItem_0.top
            anchors.left: textAlignItem_0.left
            color: "#ff000000"
            textFormat:Text.RichText
            text: "<span style=\"white-space: pre-wrap\"><span style=\"font-family: Arial;font-size: 32px;\">Q</span></span>"
            font.family: "Bitstream Vera Sans"
            font.pixelSize:32
            font.hintingPreference: Font.PreferNoHinting
        }
    }
    Item { // Structure node
        objectName: "g3804"
        id: _qt_node15
        transformOrigin: Item.TopLeft
        transform: TransformGroup {
            id: _qt_node15_transform_base_group
            Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(0.206146, 0, 0, 0.206146, 8.87055, 16.5128)}
        }
        Shape {
            preferredRendererType: Shape.CurveRenderer
            asynchronous: true
            objectName: "layer1-1"
            id: _qt_node16
            transformOrigin: Item.TopLeft
            transform: TransformGroup {
                id: _qt_node16_transform_base_group
                Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(28.9699, 0, 0, 28.9699, -1031.54, -187.377)}
            }
            ShapePath {
                id: _qt_node17_fill
                objectName: "svg_fill_path:cl"
                strokeColor: "transparent"
                fillGradient: RadialGradient {
                    centerX: 48.2311
                    centerY: 18.1379
                    centerRadius: 9.5
                    focalX:48.2311
                    focalY:18.1379
                    GradientStop { position: 0; color: "#ff000000" }
                    GradientStop { position: 1; color: "#a7000000" }
                    spread: ShapeGradient.PadSpread
                }
                fillTransform: PlanarTransform.fromAffineMatrix(-1.56053, 0.0182829, -0.0268406, -2.29095, 123.984, 58.8091)
                fillRule: ShapePath.WindingFill
                pathHints: ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
                PathSvg { path: "M 50.2915 22.6982 Q 52.3744 21.0756 54.9512 22.115 Q 57.6325 23.1965 57.6325 26.1532 Q 57.6325 27.7996 56.4631 29.0829 Q 55.1979 30.4712 53.3145 30.4712 Q 51.3363 30.4712 49.8606 28.7437 Q 49.1227 27.88 48.7805 27.0162 Q 48.68 28.001 48.8726 29.2491 Q 49.2578 31.7454 50.7235 33.0622 L 45.5415 33.0622 Q 47.0071 31.7447 47.3923 29.2487 Q 47.585 28.0007 47.4845 27.0162 Q 47.1422 27.88 46.4043 28.7437 Q 44.9286 30.4712 42.9505 30.4712 Q 41.0674 30.4712 39.8022 29.0832 Q 38.6325 27.8 38.6325 26.1532 Q 38.6325 23.1965 41.3137 22.115 Q 43.8904 21.0757 45.9733 22.6981 Q 45.3796 22.2231 44.786 21.419 Q 43.5985 19.8105 43.5985 18.1642 Q 43.5985 16.7545 44.6786 15.5354 Q 45.9837 14.0622 48.1325 14.0622 Q 50.2814 14.0622 51.5863 15.535 Q 52.6665 16.754 52.6665 18.1642 Q 52.6665 19.8105 51.479 21.419 Q 50.8852 22.2232 50.2915 22.6982 " }
            }
        }
        Shape {
            objectName: "path3762"
            id: _qt_node18
            property var originalBounds: Qt.rect(116.353, 463.733, 163.806, 140.533)
            width: originalBounds.width
            height: originalBounds.height
            transformOrigin: Item.TopLeft
            preferredRendererType: Shape.CurveRenderer
            asynchronous: true
            ShapePath {
                id: _qt_node18_fill_stroke
                objectName: "svg_path:path3762"
                strokeColor: "transparent"
                fillGradient: RadialGradient {
                    centerX: 171.487
                    centerY: 511.223
                    centerRadius: 81.9028
                    focalX:171.487
                    focalY:511.223
                    GradientStop { position: 0; color: "#88ffffff" }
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
            id: _qt_node18_se
            ItemSpy {
                id: _qt_node18_itemspy
                anchors.fill: parent
            }
            hideSource: true
            wrapMode: _qt_node3_filterParameters.wrapMode
            sourceItem: _qt_node18
            sourceRect: _qt_node3_filterParameters.adaptToFilterRect(_qt_node18.originalBounds.x, _qt_node18.originalBounds.y, _qt_node18.originalBounds.width, _qt_node18.originalBounds.height)
            textureSize: _qt_node18_itemspy.requiredTextureSize
            width: sourceRect.width
            height: sourceRect.height
            visible: false
        }
        Loader {
            id: _qt_node3__qt_node18_effect
            property var filterSourceItem: _qt_node18_se
            sourceComponent: _qt_node3_container
            property real sourceX: _qt_node18.originalBounds.x
            property real sourceY: _qt_node18.originalBounds.y
            width: _qt_node18.originalBounds.width
            height: _qt_node18.originalBounds.height
            transform: TransformGroup {
                id: _qt_node3__qt_node18_effect_transform_base_group
                Translate { x: _qt_node3__qt_node18_effect.sourceX; y: _qt_node3__qt_node18_effect.sourceY }
                Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(1.10913, 0, 0, 1.20717, -37.3491, -111.342)}
            }
        }
        Shape {
            objectName: "path3762-6"
            id: _qt_node19
            property var originalBounds: Qt.rect(116.353, 463.733, 163.806, 140.533)
            width: originalBounds.width
            height: originalBounds.height
            transformOrigin: Item.TopLeft
            preferredRendererType: Shape.CurveRenderer
            asynchronous: true
            ShapePath {
                id: _qt_node19_fill_stroke
                objectName: "svg_path:path3762-6"
                strokeColor: "transparent"
                fillGradient: RadialGradient {
                    centerX: 171.487
                    centerY: 511.223
                    centerRadius: 81.9028
                    focalX:171.487
                    focalY:511.223
                    GradientStop { position: 0; color: "#84ffffff" }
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
            id: _qt_node19_se
            ItemSpy {
                id: _qt_node19_itemspy
                anchors.fill: parent
            }
            hideSource: true
            wrapMode: _qt_node1_filterParameters.wrapMode
            sourceItem: _qt_node19
            sourceRect: _qt_node1_filterParameters.adaptToFilterRect(_qt_node19.originalBounds.x, _qt_node19.originalBounds.y, _qt_node19.originalBounds.width, _qt_node19.originalBounds.height)
            textureSize: _qt_node19_itemspy.requiredTextureSize
            width: sourceRect.width
            height: sourceRect.height
            visible: false
        }
        Loader {
            id: _qt_node1__qt_node19_effect
            property var filterSourceItem: _qt_node19_se
            sourceComponent: _qt_node1_container
            property real sourceX: _qt_node19.originalBounds.x
            property real sourceY: _qt_node19.originalBounds.y
            width: _qt_node19.originalBounds.width
            height: _qt_node19.originalBounds.height
            transform: TransformGroup {
                id: _qt_node1__qt_node19_effect_transform_base_group
                Translate { x: _qt_node1__qt_node19_effect.sourceX; y: _qt_node1__qt_node19_effect.sourceY }
                Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(1.10913, 0, 0, 1.20717, 117.252, -332.265)}
            }
        }
        Shape {
            objectName: "path3762-7"
            id: _qt_node20
            property var originalBounds: Qt.rect(116.353, 463.733, 163.806, 140.533)
            width: originalBounds.width
            height: originalBounds.height
            transformOrigin: Item.TopLeft
            preferredRendererType: Shape.CurveRenderer
            asynchronous: true
            ShapePath {
                id: _qt_node20_fill_stroke
                objectName: "svg_path:path3762-7"
                strokeColor: "transparent"
                fillGradient: RadialGradient {
                    centerX: 181.694
                    centerY: 461.841
                    centerRadius: 81.9028
                    focalX:181.694
                    focalY:461.841
                    GradientStop { position: 0; color: "#b3ffffff" }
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
            id: _qt_node20_se
            ItemSpy {
                id: _qt_node20_itemspy
                anchors.fill: parent
            }
            hideSource: true
            wrapMode: _qt_node2_filterParameters.wrapMode
            sourceItem: _qt_node20
            sourceRect: _qt_node2_filterParameters.adaptToFilterRect(_qt_node20.originalBounds.x, _qt_node20.originalBounds.y, _qt_node20.originalBounds.width, _qt_node20.originalBounds.height)
            textureSize: _qt_node20_itemspy.requiredTextureSize
            width: sourceRect.width
            height: sourceRect.height
            visible: false
        }
        Loader {
            id: _qt_node2__qt_node20_effect
            property var filterSourceItem: _qt_node20_se
            sourceComponent: _qt_node2_container
            property real sourceX: _qt_node20.originalBounds.x
            property real sourceY: _qt_node20.originalBounds.y
            width: _qt_node20.originalBounds.width
            height: _qt_node20.originalBounds.height
            transform: TransformGroup {
                id: _qt_node2__qt_node20_effect_transform_base_group
                Translate { x: _qt_node2__qt_node20_effect.sourceX; y: _qt_node2__qt_node20_effect.sourceY }
                Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(1.14204, 0.702908, -0.841885, 1.36784, 729.372, -305.075)}
            }
        }
        Shape {
            objectName: "rect3015"
            id: _qt_node21
            transformOrigin: Item.TopLeft
            preferredRendererType: Shape.CurveRenderer
            asynchronous: true
            ShapePath {
                id: _qt_node21_fill_stroke
                objectName: "svg_path:rect3015"
                strokeColor: "transparent"
                fillColor: "#fffffeff"
                fillRule: ShapePath.WindingFill
                pathHints: ShapePath.PathQuadratic | ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
                PathSvg { path: "M 28.3555 122.025 L 28.3555 856.306 L 695.512 856.306 L 695.512 122.025 L 28.3555 122.025 M 362.637 219.65 Q 424.892 219.65 462.708 262.32 Q 494.012 297.642 494.012 338.494 Q 494.012 386.186 459.606 432.781 Q 442.402 456.078 425.199 469.838 Q 485.542 422.831 560.186 452.942 Q 637.856 484.274 637.856 569.931 Q 637.856 617.627 603.978 654.803 Q 567.325 695.025 512.762 695.025 Q 455.456 695.025 412.706 644.978 Q 391.332 619.955 381.418 594.931 Q 378.505 623.461 384.083 659.62 Q 395.24 731.938 437.699 770.088 L 287.574 770.088 Q 330.033 731.92 341.206 659.609 Q 346.792 623.453 343.887 594.931 Q 333.973 619.955 312.599 644.978 Q 269.849 695.025 212.543 695.025 Q 157.992 695.025 121.338 654.814 Q 87.4493 617.638 87.4493 569.931 Q 87.4493 484.274 165.119 452.942 Q 239.763 422.831 300.106 469.838 Q 282.902 456.078 265.699 432.781 Q 231.293 386.186 231.293 338.494 Q 231.293 297.653 262.581 262.331 Q 300.388 219.65 362.637 219.65 " }
            }
        }
    }
    Shape {
        preferredRendererType: Shape.CurveRenderer
        asynchronous: true
        objectName: "layer1-1-4"
        id: _qt_node22
        transformOrigin: Item.TopLeft
        transform: TransformGroup {
            id: _qt_node22_transform_base_group
            Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(1.48565, 0, 0, 1.48565, -54.0247, 10.0181)}
        }
        ShapePath {
            id: _qt_node23_fill
            objectName: "svg_fill_path:cl-9"
            strokeColor: "transparent"
            fillColor: "#ff000000"
            fillRule: ShapePath.WindingFill
            pathHints: ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
            PathSvg { path: "M 50.2915 22.6982 Q 52.3744 21.0756 54.9512 22.115 Q 57.6325 23.1965 57.6325 26.1532 Q 57.6325 27.7996 56.4631 29.0829 Q 55.1979 30.4712 53.3145 30.4712 Q 51.3363 30.4712 49.8606 28.7437 Q 49.1227 27.88 48.7805 27.0162 Q 48.68 28.001 48.8726 29.2491 Q 49.2578 31.7454 50.7235 33.0622 L 45.5415 33.0622 Q 47.0071 31.7447 47.3923 29.2487 Q 47.585 28.0007 47.4845 27.0162 Q 47.1422 27.88 46.4043 28.7437 Q 44.9286 30.4712 42.9505 30.4712 Q 41.0674 30.4712 39.8022 29.0832 Q 38.6325 27.8 38.6325 26.1532 Q 38.6325 23.1965 41.3137 22.115 Q 43.8904 21.0757 45.9733 22.6981 Q 45.3796 22.2231 44.786 21.419 Q 43.5985 19.8105 43.5985 18.1642 Q 43.5985 16.7545 44.6786 15.5354 Q 45.9837 14.0622 48.1325 14.0622 Q 50.2814 14.0622 51.5863 15.535 Q 52.6665 16.754 52.6665 18.1642 Q 52.6665 19.8105 51.479 21.419 Q 50.8852 22.2232 50.2915 22.6982 " }
        }
    }
    Item {
        objectName: "text3788-8"
        id: _qt_node24
        transformOrigin: Item.TopLeft
        transform: TransformGroup {
            id: _qt_node24_transform_base_group
            Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(-1, 0, 0, -1, 0, 0)}
        }
        Item { id: textAlignItem_1; x: -162.064; y: -214.467}
        Text {
            id: _qt_textItem_1
            anchors.baseline: textAlignItem_1.top
            anchors.left: textAlignItem_1.left
            color: "#ff000000"
            textFormat:Text.RichText
            text: "<span style=\"white-space: pre-wrap\"><span style=\"font-family: Arial;font-size: 32px;\">Q</span></span>"
            font.family: "Bitstream Vera Sans"
            font.pixelSize:32
            font.hintingPreference: Font.PreferNoHinting
        }
    }
    Shape {
        preferredRendererType: Shape.CurveRenderer
        asynchronous: true
        objectName: "layer1-1-4-1"
        id: _qt_node25
        transformOrigin: Item.TopLeft
        transform: TransformGroup {
            id: _qt_node25_transform_base_group
            Matrix4x4 { matrix: PlanarTransform.fromAffineMatrix(-1.48565, 0, 0, -1.48565, 221.199, 232.462)}
        }
        ShapePath {
            id: _qt_node26_fill
            objectName: "svg_fill_path:cl-9-7"
            strokeColor: "transparent"
            fillColor: "#ff000000"
            fillRule: ShapePath.WindingFill
            pathHints: ShapePath.PathNonIntersecting | ShapePath.PathNonOverlappingControlPointTriangles
            PathSvg { path: "M 50.2915 22.6982 Q 52.3744 21.0756 54.9512 22.115 Q 57.6325 23.1965 57.6325 26.1532 Q 57.6325 27.7996 56.4631 29.0829 Q 55.1979 30.4712 53.3145 30.4712 Q 51.3363 30.4712 49.8606 28.7437 Q 49.1227 27.88 48.7805 27.0162 Q 48.68 28.001 48.8726 29.2491 Q 49.2578 31.7454 50.7235 33.0622 L 45.5415 33.0622 Q 47.0071 31.7447 47.3923 29.2487 Q 47.585 28.0007 47.4845 27.0162 Q 47.1422 27.88 46.4043 28.7437 Q 44.9286 30.4712 42.9505 30.4712 Q 41.0674 30.4712 39.8022 29.0832 Q 38.6325 27.8 38.6325 26.1532 Q 38.6325 23.1965 41.3137 22.115 Q 43.8904 21.0757 45.9733 22.6981 Q 45.3796 22.2231 44.786 21.419 Q 43.5985 19.8105 43.5985 18.1642 Q 43.5985 16.7545 44.6786 15.5354 Q 45.9837 14.0622 48.1325 14.0622 Q 50.2814 14.0622 51.5863 15.535 Q 52.6665 16.754 52.6665 18.1642 Q 52.6665 19.8105 51.479 21.419 Q 50.8852 22.2232 50.2915 22.6982 " }
        }
    }
}
