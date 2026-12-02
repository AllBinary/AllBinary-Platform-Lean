-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CanvasDom

def jfields (this : JV) : JM JV := do
    JR.setField this "graphicsStrings" (<- JR.callStatic "GraphicsStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getAngle_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "angle"))


def m_getGraphicItemHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "graphicItemHashMap")


def m_setAngle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asD (JR.arg jargs 0))
    JR.setField this "angle" (JR.asD l_angle)
    pure JV.null


def m_setWorkArea_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call this "setDimension_1" #[(<- JR.new "IntegerDimension" #[l_x, l_y])])
    pure JV.null


def m_setGrid_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gridX : JV := (JR.asI (JR.arg jargs 0))
    let mut l_gridY : JV := (JR.asI (JR.arg jargs 1))
    JR.setField (<- JR.getField this "grid") "grid" (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[l_gridX, l_gridY])
    pure JV.null


def m_getPointNode_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    let mut l_pointName : JV := (JR.arg jargs 1)
    let mut l_document : JV := (<- JR.callStatic "WorkAreaJPanel" "getDocument_0" #[])
    let mut l_pointNode : JV := (<- JR.call l_document "createElement_1" #[l_pointName])
    let mut l_xNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "CanvasDom" "X")])
    let mut l_xTextNode : JV := (<- JR.call l_document "createTextNode_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_point "getX_0" #[])])])
    let _ := (<- JR.call l_xNode "appendChild_1" #[l_xTextNode])
    let mut l_yNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "CanvasDom" "Y")])
    let mut l_yTextNode : JV := (<- JR.call l_document "createTextNode_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_point "getY_0" #[])])])
    let _ := (<- JR.call l_yNode "appendChild_1" #[l_yTextNode])
    let _ := (<- JR.call l_pointNode "appendChild_1" #[l_xNode])
    let _ := (<- JR.call l_pointNode "appendChild_1" #[l_yNode])
    return l_pointNode


def m_toDom_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (<- JR.callStatic "WorkAreaJPanel" "getDocument_0" #[])
    let mut l_frameNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "CanvasDom" "FRAME")])
    let mut l_angleNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "CanvasDom" "ROTATE")])
    let mut l_angleTextNode : JV := (<- JR.call l_document "createTextNode_1" #[(<- JR.call (<- JR.new "Double" #[(<- JR.call this "getAngle_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_angleNode "appendChild_1" #[l_angleTextNode])
    let mut l_sizeNode : JV := (<- JR.call this "getPointNode_2" #[(<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(<- JR.call (<- JR.call this "getDimension_0" #[]) "getWidth_0" #[]), (<- JR.call (<- JR.call this "getDimension_0" #[]) "getHeight_0" #[])]), (<- JR.getStatic "CanvasDom" "SIZE")])
    let mut l_zoomNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "CanvasDom" "ZOOM")])
    let mut l_zoomTextNode : JV := (<- JR.call l_document "createTextNode_1" #[(<- JR.call (<- JR.new "Integer" #[(<- JR.call (<- JR.call this "getGrid_0" #[]) "getZoom_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_zoomNode "appendChild_1" #[l_zoomTextNode])
    let mut l_gridNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "CanvasDom" "GRID")])
    let mut l_gridSizeNode : JV := (<- JR.call this "getPointNode_2" #[(<- JR.getField (<- JR.call this "getGrid_0" #[]) "grid"), (<- JR.getStatic "CanvasDom" "SIZE")])
    let _ := (<- JR.call l_gridNode "appendChild_1" #[l_gridSizeNode])
    let mut l_enableNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "CanvasDom" "ENABLED")])
    let mut l_enableTextNode : JV := (<- JR.call l_document "createTextNode_1" #[(<- JR.call (<- JR.new "Boolean" #[(<- JR.call (<- JR.call this "getGrid_0" #[]) "isGridOn_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_enableNode "appendChild_1" #[l_enableTextNode])
    let _ := (<- JR.call l_gridNode "appendChild_1" #[l_enableNode])
    let mut l_possibleNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "CanvasDom" "POSSIBLE")])
    let mut l_possibleTextNode : JV := (<- JR.call l_document "createTextNode_1" #[(<- JR.call (<- JR.new "Boolean" #[(<- JR.call (<- JR.call this "getGrid_0" #[]) "isGridPossible_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_possibleNode "appendChild_1" #[l_possibleTextNode])
    let _ := (<- JR.call l_gridNode "appendChild_1" #[l_possibleNode])
    let mut l_realSizeNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "CanvasDom" "REAL_SIZE")])
    let mut l_vectorCenterGenerator : JV := (<- JR.new "VectorCenterGenerator" #[])
    let _ := (<- JR.call l_vectorCenterGenerator "calculate_1" #[(<- JR.call this "getGraphicItemHashMap_0" #[])])
    let mut l_widthNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField (<- JR.getField this "graphicsStrings") "WIDTH")])
    let mut l_widthTextNode : JV := (<- JR.call l_document "createTextNode_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_vectorCenterGenerator "getWidth_0" #[])])])
    let _ := (<- JR.call l_widthNode "appendChild_1" #[l_widthTextNode])
    let _ := (<- JR.call l_realSizeNode "appendChild_1" #[l_widthNode])
    let mut l_heightNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField (<- JR.getField this "graphicsStrings") "HEIGHT")])
    let mut l_heightTextNode : JV := (<- JR.call l_document "createTextNode_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_vectorCenterGenerator "getHeight_0" #[])])])
    let _ := (<- JR.call l_heightNode "appendChild_1" #[l_heightTextNode])
    let _ := (<- JR.call l_realSizeNode "appendChild_1" #[l_heightNode])
    let _ := (<- JR.call l_frameNode "appendChild_1" #[l_angleNode])
    let _ := (<- JR.call l_frameNode "appendChild_1" #[l_sizeNode])
    let _ := (<- JR.call l_frameNode "appendChild_1" #[l_zoomNode])
    let _ := (<- JR.call l_frameNode "appendChild_1" #[l_gridNode])
    let _ := (<- JR.call l_frameNode "appendChild_1" #[l_realSizeNode])
    let mut l_graphicItemNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "CanvasDom" "GRAPHICITEMS")])
    let mut l_graphicItemArray : JV := (<- JR.call (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "keySet_0" #[]) "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_graphicItemArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_item : JV := (<- JR.call (<- JR.getField this "graphicItemHashMap") "get_1" #[(<- JR.aget l_graphicItemArray l_index)])
            if JR.truth (<- JR.eq (<- JR.call l_item "getName_0" #[]) (<- JR.callStatic "LinesGraphicItem" "getStaticName_0" #[])) then
                if JR.truth (<- JR.call l_item "isValid_0" #[]) then
                    let _ := (<- JR.call l_graphicItemNode "appendChild_1" #[(<- JR.call l_item "toDom_1" #[this])])
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_frameNode "appendChild_1" #[l_graphicItemNode])
    return l_frameNode


def m_getDimension_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "dimension")


def m_setDimension_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dimension : JV := (JR.arg jargs 0)
    JR.setField this "dimension" l_dimension
    pure JV.null


def m_getGrid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "grid")


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_canvasNode : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "grid" (<- JR.new "Grid" #[])
    JR.setField (<- JR.getField this "grid") "grid" (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(JV.int 0), (JV.int 0)])
    JR.setField this "dimension" (<- JR.new "IntegerDimension" #[(JV.int 0), (JV.int 0)])
    let mut l_name : JV := (<- JR.call l_canvasNode "getNodeName_0" #[])
    if JR.truth (<- JR.eq (<- JR.call l_name "compareTo_1" #[(<- JR.getStatic "CanvasDom" "FRAME")]) (JV.int 0)) then
        JR.setField this "graphicItemHashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let mut l_angleNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getStatic "CanvasDom" "ROTATE"), (<- JR.call l_canvasNode "getChildNodes_0" #[])])
        let mut l_angleTextNode : JV := (<- JR.call l_angleNode "getFirstChild_0" #[])
        let mut l_angle : JV := (JR.asD (<- JR.call (<- JR.new "Double" #[(<- JR.call l_angleTextNode "getNodeValue_0" #[])]) "doubleValue_0" #[]))
        let _ := (<- JR.call this "setAngle_1" #[l_angle])
        let mut l_sizeNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getStatic "CanvasDom" "SIZE"), (<- JR.call l_canvasNode "getChildNodes_0" #[])])
        let mut l_xNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getStatic "CanvasDom" "X"), (<- JR.call l_sizeNode "getChildNodes_0" #[])])
        let mut l_xTextNode : JV := (<- JR.call l_xNode "getFirstChild_0" #[])
        let mut l_x : JV := (JR.asI (<- JR.call (<- JR.new "Integer" #[(<- JR.call l_xTextNode "getNodeValue_0" #[])]) "intValue_0" #[]))
        let mut l_yNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getStatic "CanvasDom" "Y"), (<- JR.call l_sizeNode "getChildNodes_0" #[])])
        let mut l_yTextNode : JV := (<- JR.call l_yNode "getFirstChild_0" #[])
        let mut l_y : JV := (JR.asI (<- JR.call (<- JR.new "Integer" #[(<- JR.call l_yTextNode "getNodeValue_0" #[])]) "intValue_0" #[]))
        let _ := (<- JR.call this "setWorkArea_2" #[l_x, l_y])
        let mut l_zoomNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getStatic "CanvasDom" "ZOOM"), (<- JR.call l_canvasNode "getChildNodes_0" #[])])
        let mut l_zoomTextNode : JV := (<- JR.call l_zoomNode "getFirstChild_0" #[])
        let _ := (<- JR.call (<- JR.getField this "grid") "setZoom_1" #[(<- JR.call (<- JR.new "Integer" #[(<- JR.call l_zoomTextNode "getNodeValue_0" #[])]) "intValue_0" #[])])
        let mut l_gridNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getStatic "CanvasDom" "GRID"), (<- JR.call l_canvasNode "getChildNodes_0" #[])])
        let mut l_gridSizeNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getStatic "CanvasDom" "SIZE"), (<- JR.call l_gridNode "getChildNodes_0" #[])])
        let mut l_gridXNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getStatic "CanvasDom" "X"), (<- JR.call l_gridSizeNode "getChildNodes_0" #[])])
        let mut l_gridXTextNode : JV := (<- JR.call l_gridXNode "getFirstChild_0" #[])
        let mut l_gridX : JV := (JR.asI (<- JR.call (<- JR.new "Integer" #[(<- JR.call l_gridXTextNode "getNodeValue_0" #[])]) "intValue_0" #[]))
        let mut l_gridYNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getStatic "CanvasDom" "Y"), (<- JR.call l_gridSizeNode "getChildNodes_0" #[])])
        let mut l_gridYTextNode : JV := (<- JR.call l_gridYNode "getFirstChild_0" #[])
        let mut l_gridY : JV := (JR.asI (<- JR.call (<- JR.new "Integer" #[(<- JR.call l_gridYTextNode "getNodeValue_0" #[])]) "intValue_0" #[]))
        let _ := (<- JR.call this "setGrid_2" #[l_gridX, l_gridY])
        let mut l_enableNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getStatic "CanvasDom" "ENABLED"), (<- JR.call l_gridNode "getChildNodes_0" #[])])
        let mut l_enableTextNode : JV := (<- JR.call l_enableNode "getFirstChild_0" #[])
        let _ := (<- JR.call (<- JR.getField this "grid") "showGrid_1" #[(<- JR.call (<- JR.new "Boolean" #[(<- JR.call l_enableTextNode "getNodeValue_0" #[])]) "booleanValue_0" #[])])
        let mut l_possibleNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getStatic "CanvasDom" "POSSIBLE"), (<- JR.call l_gridNode "getChildNodes_0" #[])])
        let mut l_possibleTextNode : JV := (<- JR.call l_possibleNode "getFirstChild_0" #[])
        JR.setField (<- JR.getField this "grid") "isGridPossible" (<- JR.call (<- JR.new "Boolean" #[(<- JR.call l_possibleTextNode "getNodeValue_0" #[])]) "booleanValue_0" #[])
        let mut l_graphicItemNodeList : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "getChildrenWithoutTextNodes_2" #[(<- JR.getStatic "CanvasDom" "GRAPHICITEMS"), (<- JR.call l_canvasNode "getChildNodes_0" #[])])
        if JR.truth (<- JR.ne l_graphicItemNodeList JV.null) then
            JR.setField this "graphicItemHashMap" (<- JR.call (<- JR.callStatic "GraphicItemFactory" "getInstance_0" #[]) "getInstance_1" #[l_graphicItemNodeList])
            pure ()
        pure ()
    else
        throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Frame Element Not Found but Found: ") l_name)])
    pure this


def jinit_1_CanvasJPanel (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_canvasJPanel : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "angle" (JR.asD (<- JR.call l_canvasJPanel "getAngle_0" #[]))
    JR.setField this "graphicItemHashMap" (<- JR.call l_canvasJPanel "getGraphicItemHashMap_0" #[])
    JR.setField this "dimension" (<- JR.call l_canvasJPanel "getCanvasDimension_0" #[])
    JR.setField this "grid" (<- JR.new "Grid" #[(<- JR.call l_canvasJPanel "getGrid_0" #[])])
    JR.setField this "angle" (JR.asD (<- JR.call l_canvasJPanel "getAngle_0" #[]))
    pure this

initialize JR.registerClass {
    name := "CanvasDom",
    javaName := "org.allbinary.graphics.j2me.workarea.canvas.CanvasDom",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("graphicsStrings", JV.null), ("graphicItemHashMap", JV.null), ("angle", (JV.double 0.0)), ("dimension", JV.null), ("grid", JV.null)],
    statics := #[("FRAME", (JV.str "frame")), ("ROTATE", (JV.str "rotate")), ("SIZE", (JV.str "size")), ("X", (JV.str "X")), ("Y", (JV.str "Y")), ("ZOOM", (JV.str "zoom")), ("GRID", (JV.str "grid")), ("ENABLED", (JV.str "enabled")), ("POSSIBLE", (JV.str "possible")), ("GRAPHICITEMS", (JV.str "graphicItems")), ("REAL_SIZE", (JV.str "realSize"))],
    methods := #[
        ("getAngle_0", #[], false, m_getAngle_0), 
        ("getGraphicItemHashMap_0", #[], false, m_getGraphicItemHashMap_0), 
        ("setAngle_1", #["double"], false, m_setAngle_1), 
        ("setWorkArea_2", #["int", "int"], false, m_setWorkArea_2), 
        ("setGrid_2", #["int", "int"], false, m_setGrid_2), 
        ("getPointNode_2", #["GPoint", "String"], false, m_getPointNode_2), 
        ("toDom_0", #[], false, m_toDom_0), 
        ("getDimension_0", #[], false, m_getDimension_0), 
        ("setDimension_1", #["IntegerDimension"], false, m_setDimension_1), 
        ("getGrid_0", #[], false, m_getGrid_0), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["CanvasJPanel"], false, jinit_1_CanvasJPanel)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CanvasDom


