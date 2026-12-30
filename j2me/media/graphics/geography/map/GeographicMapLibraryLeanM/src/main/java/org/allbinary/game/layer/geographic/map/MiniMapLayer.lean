-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.geographic.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MiniMapLayer

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "allBinaryTiledLayer") "setPosition_3" #[(<- JR.getInherited this "MiniMapLayer" "x"), (<- JR.getInherited this "MiniMapLayer" "y"), (<- JR.getInherited this "MiniMapLayer" "z")])
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.getField (<- JR.callStatic "EventStrings" "getInstance_0" #[]) "PERFORMANCE_MESSAGE"), this])
    pure JV.null


def m_onRemoveGeographicMapCellPositionEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPositionEvent : JV := (JR.arg jargs 0)
    let mut l_colorCompositeInterface : JV := (<- JR.call l_geographicMapCellPositionEvent "getSource_0" #[])
    let mut l_index : JV := (JR.asI (<- JR.call (<- JR.getField this "list") "indexOf_1" #[l_colorCompositeInterface]))
    if JR.truth (<- JR.ge l_index (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "list") "removeAt_1" #[l_index])
        let _ := (<- JR.call (<- JR.getField this "basicColorList") "removeAt_1" #[l_index])
        let _ := (<- JR.call (<- JR.getField this "positionList") "removeAt_1" #[l_index])
        pure ()
    pure JV.null


def m_onGeographicMapCellPositionEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPositionEvent : JV := (JR.arg jargs 0)
    let mut l_colorCompositeInterface : JV := (<- JR.call l_geographicMapCellPositionEvent "getSource_0" #[])
    let mut l_layerIndex : JV := (JR.asI (JV.int (-1)))
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "list") "size_0" #[]))
    let mut l_nextColorCompositeInterface : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextColorCompositeInterface := (<- JR.call (<- JR.getField this "list") "get_1" #[l_index])
            if JR.truth (<- JR.eq l_nextColorCompositeInterface l_colorCompositeInterface) then
                l_layerIndex := (JR.asI l_index)
                break
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_geographicMapCellPosition : JV := (<- JR.call (<- JR.getField this "geographicMapCellPositionFactory") "getInstance_1" #[(<- JR.call l_geographicMapCellPositionEvent "getGeographicMapCellPosition_0" #[])])
    let mut l_point : JV := (<- JR.call l_geographicMapCellPosition "getPoint_0" #[])
    if JR.truth (<- JR.eq l_layerIndex (JV.int (-1))) then
        let _ := (<- JR.call (<- JR.getField this "list") "add_1" #[l_colorCompositeInterface])
        let mut l_basicColor : JV := (<- JR.call l_colorCompositeInterface "getBasicColorP_0" #[])
        let _ := (<- JR.call (<- JR.getField this "basicColorList") "add_1" #[l_basicColor])
        let _ := (<- JR.call (<- JR.getField this "positionList") "add_1" #[l_point])
        l_layerIndex := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "basicColorList") "size_0" #[]) (JV.int 1)))
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "positionList") "set_2" #[l_layerIndex, l_point])
        pure ()
    pure JV.null


def m_paintDots_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_localPositionList : JV := (<- JR.getField this "positionList")
    let mut l_localBasicColorList : JV := (<- JR.getField this "basicColorList")
    let mut l_length : JV := (JR.asI (<- JR.call l_localPositionList "size_0" #[]))
    let mut l_point : JV := JV.null
    let mut l_basicColor : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI l_length)
        repeat
            let jtemp8 : JV := (JR.dec l_index)
            l_index := jtemp8
            
            if !(JR.truth (<- JR.ge jtemp8 (JV.int 0))) then break
            l_point := (<- JR.call l_localPositionList "get_1" #[l_index])
            l_basicColor := (<- JR.call l_localBasicColorList "get_1" #[l_index])
            let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.call l_basicColor "intValue_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "animationInterface") "setBasicColorP_1" #[l_basicColor])
            let _ := (<- JR.call (<- JR.getField this "animationInterface") "paintXY_3" #[l_graphics, (<- JR.add (<- JR.call l_point "getX_0" #[]) (<- JR.getInherited this "MiniMapLayer" "x")), (<- JR.add (<- JR.call l_point "getY_0" #[]) (<- JR.getInherited this "MiniMapLayer" "y"))])
            pure ()
        pure ()
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "allBinaryTiledLayer") "paint_1" #[l_graphics])
    let _ := (<- JR.call this "paintDots_1" #[l_graphics])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_viewPosition : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "AllBinaryLayer" this #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.new "J_org_allbinary_graphics_Rectangle" #[(<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(JV.int 0), (<- JR.call l_viewPosition "getY_0" #[])]), (<- JR.call (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[]) "getWidth_0" #[]), (<- JR.call (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[]) "getHeight_0" #[])]), l_viewPosition]
    let _ <- jfields this
    JR.setField this "allBinaryTiledLayer" (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    JR.setField this "geographicMapCellPositionFactory" (<- JR.call l_geographicMapInterface "getGeographicMapCellPositionFactory_0" #[])
    JR.setField this "animationInterface" (<- JR.new "CircleFilledAnimation" #[(<- JR.call (<- JR.getField this "allBinaryTiledLayer") "getCellWidth_0" #[]), (<- JR.call (<- JR.getField this "allBinaryTiledLayer") "getCellHeight_0" #[]), (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "WHITE")])
    JR.setField this "list" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "basicColorList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "positionList" (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call (<- JR.callStatic "GeographicMapCellPositionEventHandler" "getInstance_0" #[]) "addListener_1" #[this])
    let _ := (<- JR.call this "init_0" #[])
    pure this

initialize JR.registerClass {
    name := "MiniMapLayer",
    javaName := "org.allbinary.game.layer.geographic.map.MiniMapLayer",
    super := "AllBinaryLayer",
    interfaces := #["GeographicMapCellPositionEventListenerInterface"],
    isInterface := false,
    fields := #[("allBinaryTiledLayer", JV.null), ("geographicMapCellPositionFactory", JV.null), ("list", JV.null), ("basicColorList", JV.null), ("positionList", JV.null), ("animationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("onRemoveGeographicMapCellPositionEvent_1", #["GeographicMapCellPositionEvent"], false, m_onRemoveGeographicMapCellPositionEvent_1), 
        ("onGeographicMapCellPositionEvent_1", #["GeographicMapCellPositionEvent"], false, m_onGeographicMapCellPositionEvent_1), 
        ("paintDots_1", #["Graphics"], false, m_paintDots_1), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("jinit_2", #["BasicGeographicMap", "ViewPositionBase"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MiniMapLayer


