-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicMapCellPositionTracking

def jfields (this : JV) : JM JV := do
    JR.setField this "currentGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    JR.setField this "previousGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    JR.setField this "newGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    JR.setField this "currentCellType" (<- JR.getStatic "GeographicMapCellType" "NULL_GEOGRAPHIC_MAP_CELL_TYPE")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getCurrentOverCellType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMap : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPosition : JV := (<- JR.getField this "currentGeographicMapCellPosition")
    if JR.truth (<- JR.ne l_geographicMapCellPosition (<- JR.getField this "previousGeographicMapCellPosition")) then
        JR.setField this "currentCellType" (<- JR.call l_geographicMap "getCellTypeAt_1" #[l_geographicMapCellPosition])
        pure ()
    return (<- JR.getField this "currentCellType")


def m_updateStart_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameCanvasInterface : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.ne l_gameCanvasInterface (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) then
        let mut l_geographicMapCompositeInterface : JV := (<- JR.call l_gameCanvasInterface "getLayerManager_0" #[])
        let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
        JR.setField this "newGeographicMapCellPosition" (<- JR.call l_geographicMapInterface "getCellPositionAtXY_2" #[(<- JR.add (<- JR.call l_layer "getXP_0" #[]) (<- JR.call l_layer "getHalfWidth_0" #[])), (<- JR.add (<- JR.call l_layer "getYP_0" #[]) (<- JR.call l_layer "getHalfHeight_0" #[]))])
        if JR.truth (<- JR.ne (<- JR.getField this "newGeographicMapCellPosition") (<- JR.getField this "currentGeographicMapCellPosition")) then
            JR.setField this "currentGeographicMapCellPosition" (<- JR.getField this "newGeographicMapCellPosition")
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_updateEnd_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.getField this "currentGeographicMapCellPosition") (<- JR.getField this "previousGeographicMapCellPosition")) then
        JR.setField this "previousGeographicMapCellPosition" (<- JR.getField this "currentGeographicMapCellPosition")
        return (JV.bool true)
    return (JV.bool false)


def m_getPreviousGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "previousGeographicMapCellPosition")


def m_getCurrentGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "currentGeographicMapCellPosition")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GeographicMapCellPositionTracking",
    javaName := "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("currentGeographicMapCellPosition", JV.null), ("previousGeographicMapCellPosition", JV.null), ("newGeographicMapCellPosition", JV.null), ("currentCellType", JV.null)],
    statics := #[],
    methods := #[
        ("getCurrentOverCellType_1", #["BasicGeographicMap"], false, m_getCurrentOverCellType_1), 
        ("updateStart_2", #["AllBinaryGameCanvasInterface", "AllBinaryLayer"], false, m_updateStart_2), 
        ("updateEnd_0", #[], false, m_updateEnd_0), 
        ("getPreviousGeographicMapCellPosition_0", #[], false, m_getPreviousGeographicMapCellPosition_0), 
        ("getCurrentGeographicMapCellPosition_0", #[], false, m_getCurrentGeographicMapCellPosition_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicMapCellPositionTracking


