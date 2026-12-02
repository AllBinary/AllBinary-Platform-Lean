-- Generated Code Do Not Modify
-- package org.allbinary.game.input.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_VisibleCellPositionsSingleton

def jfields (this : JV) : JM JV := do
    JR.setField this "stationaryVisibleCellPositions" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_SHORT_ARRAY_ARRAY")
    JR.setField this "visibleCellPositions" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_SHORT_ARRAY_ARRAY")
    JR.setField this "currentlyVisibleCellPositions" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_SHORT_ARRAY_ARRAY")
    JR.setField this "ALL_VISIBLE_TILEDLAYER" (<- JR.new "SimpleTiledLayer" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])
    JR.setField this "simpleTiledLayer" (<- JR.getField this "ALL_VISIBLE_TILEDLAYER")
    JR.setField this "paintSimpleTiledLayer" (<- JR.getField this "ALL_VISIBLE_TILEDLAYER")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "VisibleCellPositionsSingleton" "instance" (<- JR.new "VisibleCellPositionsSingleton" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "VisibleCellPositionsSingleton" "instance")


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_simpleTiledLayer : JV := (JR.arg jargs 0)
    JR.setField this "paintSimpleTiledLayer" (<- JR.getField this "ALL_VISIBLE_TILEDLAYER")
    JR.setField this "currentIndex" (JR.asI (JV.int 0))
    let mut l_rows : JV := (JR.asI (<- JR.call l_simpleTiledLayer "getRows_0" #[]))
    let mut l_columns : JV := (JR.asI (<- JR.call l_simpleTiledLayer "getColumns_0" #[]))
    JR.setField this "stationaryVisibleCellPositions" (<- JR.newArray "S" 2 #[l_rows, l_columns])
    JR.setField this "visibleCellPositions" (<- JR.newArray "S" 2 #[l_rows, l_columns])
    JR.setField this "currentlyVisibleCellPositions" (<- JR.newArray "S" 2 #[l_rows, l_columns])
    let _ := (<- JR.call this "setSimpleTiledLayer_1" #[l_simpleTiledLayer])
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.getField (<- JR.callStatic "EventStrings" "getInstance_0" #[]) "PERFORMANCE_MESSAGE"), this])
    pure JV.null


def m_onBuildingEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    JR.setField this "paintSimpleTiledLayer" (<- JR.getField this "simpleTiledLayer")
    pure JV.null


def m_onMoveEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scrollMapEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "move_2" #[(<- JR.call l_scrollMapEvent "getDx_0" #[]), (<- JR.call l_scrollMapEvent "getDy_0" #[])])
    pure JV.null


def m_addStationaryCellPositions_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_list "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_cellPosition : JV := (<- JR.call l_list "get_1" #[l_index])
            JR.aset (<- JR.aget (<- JR.getField this "stationaryVisibleCellPositions") (<- JR.call l_cellPosition "getRow_0" #[])) (<- JR.call l_cellPosition "getColumn_0" #[]) (JR.inc (<- JR.aget (<- JR.aget (<- JR.getField this "stationaryVisibleCellPositions") (<- JR.call l_cellPosition "getRow_0" #[])) (<- JR.call l_cellPosition "getColumn_0" #[])))
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    pure JV.null


def m_removeStationaryCellPositions_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_list "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_cellPosition : JV := (<- JR.call l_list "get_1" #[l_index])
            JR.aset (<- JR.aget (<- JR.getField this "stationaryVisibleCellPositions") (<- JR.call l_cellPosition "getRow_0" #[])) (<- JR.call l_cellPosition "getColumn_0" #[]) (JR.dec (<- JR.aget (<- JR.aget (<- JR.getField this "stationaryVisibleCellPositions") (<- JR.call l_cellPosition "getRow_0" #[])) (<- JR.call l_cellPosition "getColumn_0" #[])))
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "currentIndex") (JV.int 0)) then
        let mut l_temp : JV := (<- JR.getField this "currentlyVisibleCellPositions")
        JR.setField this "currentlyVisibleCellPositions" (<- JR.getField this "visibleCellPositions")
        JR.setField this "visibleCellPositions" l_temp
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.alen (<- JR.getField this "visibleCellPositions")) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                if true then
                    let mut l_index2 : JV := (JR.asI (<- JR.sub (<- JR.alen (<- JR.aget (<- JR.getField this "visibleCellPositions") (JV.int 0))) (JV.int 1)))
                    repeat
                        if !(JR.truth (<- JR.ge l_index2 (JV.int 0))) then break
                        JR.aset (<- JR.aget (<- JR.getField this "visibleCellPositions") l_index) l_index2 (<- JR.aget (<- JR.aget (<- JR.getField this "stationaryVisibleCellPositions") l_index) l_index2)
                        l_index2 := (JR.dec l_index2)
                        pure ()
                    pure ()
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        pure ()
    JR.setField this "currentIndex" (JR.inc (<- JR.getField this "currentIndex"))
    if JR.truth (<- JR.gt (<- JR.getField this "currentIndex") (JV.int 10)) then
        JR.setField this "currentIndex" (JR.asI (JV.int 0))
        pure ()
    pure JV.null


def m_shouldProcess_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "currentIndex") (JV.int 0)) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_addCellPositions_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_list "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_cellPosition : JV := (<- JR.call l_list "get_1" #[l_index])
            JR.aset (<- JR.aget (<- JR.getField this "visibleCellPositions") (<- JR.call l_cellPosition "getRow_0" #[])) (<- JR.call l_cellPosition "getColumn_0" #[]) (JR.inc (<- JR.aget (<- JR.aget (<- JR.getField this "visibleCellPositions") (<- JR.call l_cellPosition "getRow_0" #[])) (<- JR.call l_cellPosition "getColumn_0" #[])))
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    pure JV.null


def m_isVisible_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellPosition : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.gt (<- JR.aget (<- JR.aget (<- JR.getField this "visibleCellPositions") (<- JR.call l_cellPosition "getRow_0" #[])) (<- JR.call l_cellPosition "getColumn_0" #[])) (JV.int 0)) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_move_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dx : JV := (JR.asI (JR.arg jargs 0))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.call this "getSimpleTiledLayer_0" #[]) "moveDXY_2" #[l_dx, l_dy])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "paintSimpleTiledLayer") "paint_2" #[l_graphics, (<- JR.getField this "currentlyVisibleCellPositions")])
    pure JV.null


def m_setSimpleTiledLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_simpleTiledLayer : JV := (JR.arg jargs 0)
    JR.setField this "simpleTiledLayer" l_simpleTiledLayer
    pure JV.null


def m_getSimpleTiledLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "simpleTiledLayer")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.callStatic "LocalPlayerBuildingEventHandler" "getInstance_0" #[]) "addListenerInterface_1" #[this])
    let _ := (<- JR.call (<- JR.callStatic "ScrollMapEventHandler" "getInstance_0" #[]) "addListenerInterface_1" #[this])
    pure this

initialize JR.registerClass {
    name := "VisibleCellPositionsSingleton",
    javaName := "org.allbinary.game.input.form.VisibleCellPositionsSingleton",
    super := "Object",
    interfaces := #["BuildingEventListenerInterface", "ScrollMapEventListenerInterface"],
    isInterface := false,
    fields := #[("stationaryVisibleCellPositions", JV.null), ("visibleCellPositions", JV.null), ("currentlyVisibleCellPositions", JV.null), ("ALL_VISIBLE_TILEDLAYER", JV.null), ("simpleTiledLayer", JV.null), ("paintSimpleTiledLayer", JV.null), ("currentIndex", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_1", #["SimpleTiledLayer"], false, m_init_1), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("onBuildingEvent_1", #["RTSLayerEvent"], false, m_onBuildingEvent_1), 
        ("onMoveEvent_1", #["ScrollMapEvent"], false, m_onMoveEvent_1), 
        ("addStationaryCellPositions_1", #["BasicArrayList"], false, m_addStationaryCellPositions_1), 
        ("removeStationaryCellPositions_1", #["BasicArrayList"], false, m_removeStationaryCellPositions_1), 
        ("update_0", #[], false, m_update_0), 
        ("shouldProcess_0", #[], false, m_shouldProcess_0), 
        ("addCellPositions_1", #["BasicArrayList"], false, m_addCellPositions_1), 
        ("isVisible_1", #["CellPosition"], false, m_isVisible_1), 
        ("move_2", #["int", "int"], false, m_move_2), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("setSimpleTiledLayer_1", #["SimpleTiledLayer"], false, m_setSimpleTiledLayer_1), 
        ("getSimpleTiledLayer_0", #[], false, m_getSimpleTiledLayer_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_VisibleCellPositionsSingleton


