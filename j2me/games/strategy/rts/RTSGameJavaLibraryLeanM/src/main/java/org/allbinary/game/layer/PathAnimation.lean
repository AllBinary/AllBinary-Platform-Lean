-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathAnimation

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "allBinaryGameLayerManagerP" (<- JR.callStatic "AllBinaryGameLayerManager" "getNullInstance_0" #[])
    JR.setField this "startColor" (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED")
    JR.setField this "middleColor" (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "BLUE")
    JR.setField this "endColor" (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "GREEN")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    JR.setField this "allBinaryGameLayerManagerP" l_allBinaryGameLayerManager
    pure JV.null


def m_nextFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_paintXY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    try
        let mut l_waypointBehaviorBase : JV := (<- JR.call (<- JR.getField this "pathFindingLayer") "getWaypointBehavior_0" #[])
        if JR.truth (<- JR.ne l_waypointBehaviorBase JV.null) then
            let mut l_geographicMapCellHistory : JV := (<- JR.call l_waypointBehaviorBase "getCurrentGeographicMapCellHistory_0" #[])
            let mut l_list : JV := (<- JR.call l_geographicMapCellHistory "getTracked_0" #[])
            let mut l_size : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
            if JR.truth (<- JR.gt l_size (JV.int 0)) then
                let mut l_geographicMapCompositeInterface : JV := (<- JR.getField this "allBinaryGameLayerManagerP")
                let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
                let mut l_tiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
                let mut l_geographicMapCellPosition : JV := (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
                let mut l_nextPoint : JV := JV.null
                let mut l_point : JV := JV.null
                let mut l_start : JV := (JR.asI (<- JR.sub l_size (JV.int 2)))
                if true then
                    let mut l_index : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_index (<- JR.sub l_size (JV.int 1)))) then break
                        if JR.truth (<- JR.eq l_index l_start) then
                            let _ := (<- JR.callInherited this "PathAnimation" "setBasicColorP_1" #[(<- JR.getField this "startColor")])
                            let _ := (<- JR.call (<- JR.getInherited this "PathAnimation" "basicSetColorUtil") "setBasicColorP3_3" #[l_graphics, (<- JR.callInherited this "PathAnimation" "getBasicColorP_0" #[]), (<- JR.callInherited this "PathAnimation" "getColor_0" #[])])
                            pure ()
                        else
                            if JR.truth (<- JR.call l_geographicMapCellHistory "isVisited_1" #[l_geographicMapCellPosition]) then
                                let _ := (<- JR.callInherited this "PathAnimation" "setBasicColorP_1" #[(<- JR.getField this "endColor")])
                                let _ := (<- JR.call (<- JR.getInherited this "PathAnimation" "basicSetColorUtil") "setBasicColorP3_3" #[l_graphics, (<- JR.callInherited this "PathAnimation" "getBasicColorP_0" #[]), (<- JR.callInherited this "PathAnimation" "getColor_0" #[])])
                                pure ()
                            else
                                let _ := (<- JR.callInherited this "PathAnimation" "setBasicColorP_1" #[(<- JR.getField this "middleColor")])
                                let _ := (<- JR.call (<- JR.getInherited this "PathAnimation" "basicSetColorUtil") "setBasicColorP3_3" #[l_graphics, (<- JR.callInherited this "PathAnimation" "getBasicColorP_0" #[]), (<- JR.callInherited this "PathAnimation" "getColor_0" #[])])
                                pure ()
                        l_geographicMapCellPosition := (<- JR.call l_list "get_1" #[l_index])
                        l_point := (<- JR.call l_geographicMapCellPosition "getMidPoint_0" #[])
                        l_geographicMapCellPosition := (<- JR.call l_list "get_1" #[(<- JR.add l_index (JV.int 1))])
                        l_nextPoint := (<- JR.call l_geographicMapCellPosition "getMidPoint_0" #[])
                        let _ := (<- JR.call (<- JR.getField this "linePathAnimation") "paint_4" #[l_graphics, l_point, l_nextPoint, l_tiledLayer])
                        l_index := (JR.inc l_index)
                        pure ()
                    pure ()
                pure ()
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Cleared Target"), this, (<- JR.getField (<- JR.callStatic "CanvasStrings" "getInstance_0" #[]) "PAINT")])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayer : JV := (JR.arg jargs 0)
    let mut l_linePathAnimation : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Animation" this #[]
    let _ <- jfields this
    JR.setField this "pathFindingLayer" l_pathFindingLayer
    JR.setField this "linePathAnimation" l_linePathAnimation
    pure this

initialize JR.registerClass {
    name := "PathAnimation",
    javaName := "org.allbinary.game.layer.PathAnimation",
    super := "Animation",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("linePathAnimation", JV.null), ("pathFindingLayer", JV.null), ("allBinaryGameLayerManagerP", JV.null), ("startColor", JV.null), ("middleColor", JV.null), ("endColor", JV.null)],
    statics := #[],
    methods := #[
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("nextFrame_0", #[], false, m_nextFrame_0), 
        ("paintXY_3", #["Graphics", "int", "int"], false, m_paintXY_3), 
        ("jinit_2", #["PathFindingLayerInterface", "LinePathAnimation"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathAnimation


