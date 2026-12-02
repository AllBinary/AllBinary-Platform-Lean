-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicMapCellPositionArea

def jfields (this : JV) : JM JV := do
    JR.setField this "cellPositionsUtil" (<- JR.callStatic "CellPositionsUtil" "getInstance_0" #[])
    JR.setField this "layerCoveringCellPositionsUtil" (<- JR.callStatic "LayerCoveringCellPositionsUtil" "getInstance_0" #[])
    JR.setField this "reusableOccupyingGeographicMapCellPositionList" (<- JR.new "BasicArrayListS" #[(JV.int 4)])
    JR.setField this "reusableSurroundingGeographicMapCellPositionList" (<- JR.new "BasicArrayListS" #[(JV.int 12)])
    JR.setField this "surroundingCircularIndexUtil" (<- JR.callStatic "CircularIndexUtil" "createInstance_1" #[(JV.int 0)])
    JR.setField this "LIST" (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[])
    JR.setField this "occupyingGeographicMapCellPositionList" (<- JR.getField this "LIST")
    JR.setField this "surroundingGeographicMapCellPositionList" (<- JR.getField this "LIST")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    JR.setField this "occupyingGeographicMapCellPositionList" (<- JR.call (<- JR.getField this "layerCoveringCellPositionsUtil") "getAllXY_5" #[l_geographicMapInterface, (<- JR.getField this "layerInterface"), (<- JR.call (<- JR.getField this "layerInterface") "getXP_0" #[]), (<- JR.call (<- JR.getField this "layerInterface") "getYP_0" #[]), (<- JR.getField this "reusableOccupyingGeographicMapCellPositionList")])
    JR.setField this "surroundingGeographicMapCellPositionList" (<- JR.call (<- JR.getField this "cellPositionsUtil") "getAllSurrounding_3" #[l_geographicMapInterface, (<- JR.getField this "occupyingGeographicMapCellPositionList"), (<- JR.getField this "reusableSurroundingGeographicMapCellPositionList")])
    let _ := (<- JR.call (<- JR.getField this "surroundingCircularIndexUtil") "setSize_1" #[(<- JR.call (<- JR.getField this "surroundingGeographicMapCellPositionList") "size_0" #[])])
    pure JV.null


def m_getOccupyingGeographicMapCellPositionList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "occupyingGeographicMapCellPositionList")


def m_getSurroundingGeographicMapCellPositionList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "surroundingGeographicMapCellPositionList")


def m_getNextSurroundingGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (<- JR.call (<- JR.getField this "surroundingGeographicMapCellPositionList") "get_1" #[(<- JR.call (<- JR.getField this "surroundingCircularIndexUtil") "getIndex_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "surroundingCircularIndexUtil") "next_0" #[])
    return l_geographicMapCellPosition


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "GeographicMapCellPositionAreaBase" this #[]
    let _ <- jfields this
    JR.setField this "layerInterface" l_layerInterface
    pure this

initialize JR.registerClass {
    name := "GeographicMapCellPositionArea",
    javaName := "org.allbinary.game.layer.GeographicMapCellPositionArea",
    super := "GeographicMapCellPositionAreaBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("cellPositionsUtil", JV.null), ("layerCoveringCellPositionsUtil", JV.null), ("reusableOccupyingGeographicMapCellPositionList", JV.null), ("reusableSurroundingGeographicMapCellPositionList", JV.null), ("surroundingCircularIndexUtil", JV.null), ("layerInterface", JV.null), ("LIST", JV.null), ("occupyingGeographicMapCellPositionList", JV.null), ("surroundingGeographicMapCellPositionList", JV.null)],
    statics := #[],
    methods := #[
        ("update_1", #["BasicGeographicMap"], false, m_update_1), 
        ("getOccupyingGeographicMapCellPositionList_0", #[], false, m_getOccupyingGeographicMapCellPositionList_0), 
        ("getSurroundingGeographicMapCellPositionList_0", #[], false, m_getSurroundingGeographicMapCellPositionList_0), 
        ("getNextSurroundingGeographicMapCellPosition_0", #[], false, m_getNextSurroundingGeographicMapCellPosition_0), 
        ("jinit_1", #["AllBinaryLayer"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicMapCellPositionArea


