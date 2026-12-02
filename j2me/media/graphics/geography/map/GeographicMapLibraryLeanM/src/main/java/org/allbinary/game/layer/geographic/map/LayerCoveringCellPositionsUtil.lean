-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.geographic.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LayerCoveringCellPositionsUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "cellPositionsUtil" (<- JR.callStatic "CellPositionsUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LayerCoveringCellPositionsUtil" "instance" (<- JR.new "LayerCoveringCellPositionsUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "LayerCoveringCellPositionsUtil" "instance")


def m_getAllXY_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_layerInterface : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let mut l_reusableList : JV := (JR.arg jargs 4)
    let mut l_topLeftGeographicMapCellPosition : JV := (<- JR.call l_geographicMapInterface "getCellPositionAtXY_2" #[l_x, l_y])
    return (<- JR.call this "getAll_4" #[l_geographicMapInterface, l_topLeftGeographicMapCellPosition, l_layerInterface, l_reusableList])


def m_getAll_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_topLeftGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_layerInterface : JV := (JR.arg jargs 2)
    let mut l_reusableList : JV := (JR.arg jargs 3)
    let _ := (<- JR.call l_reusableList "clear_0" #[])
    let mut l_columns : JV := (JR.asI (<- JR.div (<- JR.call l_layerInterface "getWidth_0" #[]) (<- JR.call (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[]) "getCellWidth_0" #[])))
    let mut l_rows : JV := (JR.asI (<- JR.div (<- JR.call l_layerInterface "getHeight_0" #[]) (<- JR.call (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[]) "getCellHeight_0" #[])))
    if JR.truth (<- JR.eq l_columns (JV.int 0)) then
        l_columns := (JR.asI (JV.int 1))
        pure ()
    if JR.truth (<- JR.eq l_rows (JV.int 0)) then
        l_rows := (JR.asI (JV.int 1))
        pure ()
    return (<- JR.call (<- JR.getField this "cellPositionsUtil") "getAll_5" #[l_geographicMapInterface, l_topLeftGeographicMapCellPosition, l_columns, l_rows, l_reusableList])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LayerCoveringCellPositionsUtil",
    javaName := "org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("cellPositionsUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getAllXY_5", #["BasicGeographicMap", "AllBinaryLayer", "int", "int", "BasicArrayList"], false, m_getAllXY_5), 
        ("getAll_4", #["BasicGeographicMap", "GeographicMapCellPosition", "AllBinaryLayer", "BasicArrayList"], false, m_getAll_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LayerCoveringCellPositionsUtil


