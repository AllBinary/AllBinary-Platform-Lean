-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.tools
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PointsDomUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "LINES" (JV.str "lines")
    JR.setField this "POINTONE" (JV.str "pointOne")
    JR.setField this "POINTTWO" (JV.str "pointTwo")
    JR.setField this "ROTATEDPOINTONE" (JV.str "rotatedPointOne")
    JR.setField this "ROTATEDPOINTTWO" (JV.str "rotatedPointTwo")
    JR.setField this "LINE" (JV.str "line")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PointsDomUtil" "instance" (<- JR.new "PointsDomUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PointsDomUtil" "instance")


def m_toDom_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_canvasDom : JV := (JR.arg jargs 0)
    let mut l_pointVector : JV := (JR.arg jargs 1)
    let mut l_tempPointVector : JV := (<- JR.call (<- JR.callStatic "PointsUtil" "getInstance_0" #[]) "doTransforms_3" #[l_pointVector, (<- JR.new "Double" #[(<- JR.call l_canvasDom "getAngle_0" #[])]), (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(<- JR.call (<- JR.call l_canvasDom "getDimension_0" #[]) "getWidth_0" #[]), (<- JR.call (<- JR.call l_canvasDom "getDimension_0" #[]) "getHeight_0" #[])])])
    let mut l_document : JV := (<- JR.callStatic "WorkAreaJPanel" "getDocument_0" #[])
    let mut l_linesNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField this "LINES")])
    let mut l_size2 : JV := (JR.asI (<- JR.call l_tempPointVector "size_0" #[]))
    let mut l_size : JV := (JR.asI (<- JR.call l_pointVector "size_0" #[]))
    let mut l_firstPoint : JV := JV.null
    let mut l_rotatedFirstPoint : JV := JV.null
    let mut l_index : JV := (JR.asI (JV.int 0))
    if JR.truth (<- JR.cand (<- JR.lt l_index l_size) (do pure (<- JR.lt l_index l_size2))) then
        l_rotatedFirstPoint := (<- JR.call l_tempPointVector "get_1" #[l_index])
        l_firstPoint := (<- JR.call l_pointVector "get_1" #[l_index])
        l_index := (JR.inc l_index)
        pure ()
    repeat
        if !(JR.truth (<- JR.cand (<- JR.lt l_index l_size) (do pure (<- JR.lt l_index l_size2)))) then break
        let mut l_lineNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField this "LINE")])
        let mut l_rotatedSecondPoint : JV := (<- JR.call l_tempPointVector "get_1" #[l_index])
        let mut l_secondPoint : JV := (<- JR.call l_pointVector "get_1" #[l_index])
        let mut l_pointOneNode : JV := (<- JR.call this "getPointNode_2" #[l_firstPoint, (<- JR.getField this "POINTONE")])
        let mut l_pointTwoNode : JV := (<- JR.call this "getPointNode_2" #[l_secondPoint, (<- JR.getField this "POINTTWO")])
        let mut l_rotatedPointOneNode : JV := (<- JR.call this "getPointNode_2" #[l_rotatedFirstPoint, (<- JR.getField this "ROTATEDPOINTONE")])
        let mut l_rotatedPointTwoNode : JV := (<- JR.call this "getPointNode_2" #[l_rotatedSecondPoint, (<- JR.getField this "ROTATEDPOINTTWO")])
        let _ := (<- JR.call l_lineNode "appendChild_1" #[l_pointOneNode])
        let _ := (<- JR.call l_lineNode "appendChild_1" #[l_pointTwoNode])
        let _ := (<- JR.call l_lineNode "appendChild_1" #[l_rotatedPointOneNode])
        let _ := (<- JR.call l_lineNode "appendChild_1" #[l_rotatedPointTwoNode])
        l_firstPoint := l_secondPoint
        l_rotatedFirstPoint := l_rotatedSecondPoint
        let _ := (<- JR.call l_linesNode "appendChild_1" #[l_lineNode])
        l_index := (JR.inc l_index)
        pure ()
    return l_linesNode


def m_getPointNode_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    let mut l_pointName : JV := (JR.arg jargs 1)
    let mut l_document : JV := (<- JR.callStatic "WorkAreaJPanel" "getDocument_0" #[])
    let mut l_pointNode : JV := (<- JR.call l_document "createElement_1" #[l_pointName])
    let mut l_xNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField (<- JR.callStatic "PositionStrings" "getInstance_0" #[]) "X")])
    let mut l_xTextNode : JV := (<- JR.call l_document "createTextNode_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_point "getX_0" #[])])])
    let _ := (<- JR.call l_xNode "appendChild_1" #[l_xTextNode])
    let mut l_yNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField (<- JR.callStatic "PositionStrings" "getInstance_0" #[]) "Y")])
    let mut l_yTextNode : JV := (<- JR.call l_document "createTextNode_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_point "getY_0" #[])])])
    let _ := (<- JR.call l_yNode "appendChild_1" #[l_yTextNode])
    let _ := (<- JR.call l_pointNode "appendChild_1" #[l_xNode])
    let _ := (<- JR.call l_pointNode "appendChild_1" #[l_yNode])
    return l_pointNode


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PointsDomUtil",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("LINES", JV.null), ("POINTONE", JV.null), ("POINTTWO", JV.null), ("ROTATEDPOINTONE", JV.null), ("ROTATEDPOINTTWO", JV.null), ("LINE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("toDom_2", #["CanvasDom", "BasicArrayList"], false, m_toDom_2), 
        ("getPointNode_2", #["GPoint", "String"], false, m_getPointNode_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PointsDomUtil


