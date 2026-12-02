-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.geographic.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LayerPartialCellPositionsUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LayerPartialCellPositionsUtil" "instance" (<- JR.new "LayerPartialCellPositionsUtil" #[])
    pure JV.null


def m_getAll_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_layerInterface : JV := (JR.arg jargs 1)
    let mut l_reusableList : JV := (JR.arg jargs 2)
    let _ := (<- JR.call l_reusableList "clear_0" #[])
    let mut l_topLeftGeographicMapCellPosition : JV := (<- JR.call l_geographicMapInterface "getCellPositionAtXYNoThrow_2" #[(<- JR.call l_layerInterface "getXP_0" #[]), (<- JR.call l_layerInterface "getYP_0" #[])])
    let mut l_topRightGeographicMapCellPosition : JV := (<- JR.call l_geographicMapInterface "getCellPositionAtXYNoThrow_2" #[(<- JR.add (<- JR.call l_layerInterface "getXP_0" #[]) (<- JR.call l_layerInterface "getWidth_0" #[])), (<- JR.call l_layerInterface "getYP_0" #[])])
    let mut l_bottomLeftGeographicMapCellPosition : JV := (<- JR.call l_geographicMapInterface "getCellPositionAtXYNoThrow_2" #[(<- JR.call l_layerInterface "getXP_0" #[]), (<- JR.add (<- JR.call l_layerInterface "getYP_0" #[]) (<- JR.call l_layerInterface "getHeight_0" #[]))])
    let mut l_bottomRightGeographicMapCellPosition : JV := (<- JR.call l_geographicMapInterface "getCellPositionAtXYNoThrow_2" #[(<- JR.add (<- JR.call l_layerInterface "getXP_0" #[]) (<- JR.call l_layerInterface "getWidth_0" #[])), (<- JR.add (<- JR.call l_layerInterface "getYP_0" #[]) (<- JR.call l_layerInterface "getHeight_0" #[]))])
    if JR.truth (<- JR.ne l_topLeftGeographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) then
        let _ := (<- JR.call l_reusableList "add_1" #[l_topLeftGeographicMapCellPosition])
        pure ()
    if JR.truth (<- JR.cand (<- JR.ne l_topRightGeographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) (do pure (<- JR.ne l_topLeftGeographicMapCellPosition l_topRightGeographicMapCellPosition))) then
        let _ := (<- JR.call l_reusableList "add_1" #[l_topRightGeographicMapCellPosition])
        pure ()
    if JR.truth (<- JR.cand (<- JR.ne l_bottomLeftGeographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) (do pure (JR.not (<- JR.call l_reusableList "contains_1" #[l_bottomLeftGeographicMapCellPosition])))) then
        let _ := (<- JR.call l_reusableList "add_1" #[l_bottomLeftGeographicMapCellPosition])
        pure ()
    if JR.truth (<- JR.cand (<- JR.ne l_bottomRightGeographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) (do pure (JR.not (<- JR.call l_reusableList "contains_1" #[l_bottomRightGeographicMapCellPosition])))) then
        let _ := (<- JR.call l_reusableList "add_1" #[l_bottomRightGeographicMapCellPosition])
        pure ()
    return l_reusableList


def m_getAllDXY_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_layerInterface : JV := (JR.arg jargs 1)
    let mut l_dx : JV := (JR.asI (JR.arg jargs 2))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 3))
    let mut l_reusableList : JV := (JR.arg jargs 4)
    let _ := (<- JR.call l_reusableList "clear_0" #[])
    let mut l_topLeftGeographicMapCellPosition : JV := (<- JR.call l_geographicMapInterface "getCellPositionAtXYNoThrow_2" #[(<- JR.add (<- JR.call l_layerInterface "getXP_0" #[]) l_dx), (<- JR.add (<- JR.call l_layerInterface "getYP_0" #[]) l_dy)])
    let mut l_topRightGeographicMapCellPosition : JV := (<- JR.call l_geographicMapInterface "getCellPositionAtXYNoThrow_2" #[(<- JR.add (<- JR.add (<- JR.call l_layerInterface "getXP_0" #[]) (<- JR.call l_layerInterface "getWidth_0" #[])) l_dx), (<- JR.add (<- JR.call l_layerInterface "getYP_0" #[]) l_dy)])
    let mut l_bottomLeftGeographicMapCellPosition : JV := (<- JR.call l_geographicMapInterface "getCellPositionAtXYNoThrow_2" #[(<- JR.add (<- JR.call l_layerInterface "getXP_0" #[]) l_dx), (<- JR.add (<- JR.add (<- JR.call l_layerInterface "getYP_0" #[]) (<- JR.call l_layerInterface "getHeight_0" #[])) l_dy)])
    let mut l_bottomRightGeographicMapCellPosition : JV := (<- JR.call l_geographicMapInterface "getCellPositionAtXYNoThrow_2" #[(<- JR.add (<- JR.add (<- JR.call l_layerInterface "getXP_0" #[]) (<- JR.call l_layerInterface "getWidth_0" #[])) l_dx), (<- JR.add (<- JR.add (<- JR.call l_layerInterface "getYP_0" #[]) (<- JR.call l_layerInterface "getHeight_0" #[])) l_dy)])
    if JR.truth (<- JR.ne l_topLeftGeographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) then
        let _ := (<- JR.call l_reusableList "add_1" #[l_topLeftGeographicMapCellPosition])
        pure ()
    if JR.truth (<- JR.cand (<- JR.ne l_topRightGeographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) (do pure (<- JR.ne l_topLeftGeographicMapCellPosition l_topRightGeographicMapCellPosition))) then
        let _ := (<- JR.call l_reusableList "add_1" #[l_topRightGeographicMapCellPosition])
        pure ()
    if JR.truth (<- JR.cand (<- JR.ne l_bottomLeftGeographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) (do pure (JR.not (<- JR.call l_reusableList "contains_1" #[l_bottomLeftGeographicMapCellPosition])))) then
        let _ := (<- JR.call l_reusableList "add_1" #[l_bottomLeftGeographicMapCellPosition])
        pure ()
    if JR.truth (<- JR.cand (<- JR.ne l_bottomRightGeographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) (do pure (JR.not (<- JR.call l_reusableList "contains_1" #[l_bottomRightGeographicMapCellPosition])))) then
        let _ := (<- JR.call l_reusableList "add_1" #[l_bottomRightGeographicMapCellPosition])
        pure ()
    return l_reusableList


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "LayerPartialCellPositionsUtil" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LayerPartialCellPositionsUtil",
    javaName := "org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getAll_3", #["BasicGeographicMap", "AllBinaryLayer", "BasicArrayList"], false, m_getAll_3), 
        ("getAllDXY_5", #["BasicGeographicMap", "AllBinaryLayer", "int", "int", "BasicArrayList"], false, m_getAllDXY_5), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LayerPartialCellPositionsUtil


