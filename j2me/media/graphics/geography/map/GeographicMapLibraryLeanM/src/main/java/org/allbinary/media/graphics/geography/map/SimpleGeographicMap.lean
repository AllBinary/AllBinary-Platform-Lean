-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SimpleGeographicMap

def jfields (this : JV) : JM JV := do
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "foregroundBasicColor" (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "NULL_COLOR")
    JR.setField this "backgroundBasicColor" (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "NULL_COLOR")
    JR.setField this "geographicMapCellTypeFactory" (<- JR.callStatic "GeographicMapCellTypeFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "id")


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_getAllBinaryTiledLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "tiledLayer")


def m_getCellTypeAt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellPosition : JV := (JR.arg jargs 0)
    let mut l_i_column : JV := (JR.asI (<- JR.call l_cellPosition "getColumn_0" #[]))
    let mut l_i_row : JV := (JR.asI (<- JR.call l_cellPosition "getRow_0" #[]))
    let mut l_cellTypeId : JV := (JR.asI (<- JR.call (<- JR.getField this "tiledLayer") "getCell_2" #[l_i_column, l_i_row]))
    if JR.truth (<- JR.lt l_cellTypeId (JV.int 0)) then
        l_cellTypeId := (JR.asI (<- JR.call (<- JR.getField this "tiledLayer") "getAnimatedTile_1" #[l_cellTypeId]))
        pure ()
    return (<- JR.call (<- JR.getField this "geographicMapCellTypeFactory") "get_1" #[(<- JR.aget (<- JR.getField this "cellTypeIdToGeographicMapCellType") l_cellTypeId)])


def m_getCellTypeFromMapCellTypeInt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellTypeId : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.aget (<- JR.getField this "cellTypeIdToGeographicMapCellType") l_cellTypeId))


def m_getForegroundBasicColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "foregroundBasicColor")


def m_setForegroundBasicColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_foregroundBasicColor : JV := (JR.arg jargs 0)
    JR.setField this "foregroundBasicColor" l_foregroundBasicColor
    pure JV.null


def m_getBackgroundBasicColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "backgroundBasicColor")


def m_setBackgroundBasicColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_backgroundBasicColor : JV := (JR.arg jargs 0)
    JR.setField this "backgroundBasicColor" l_backgroundBasicColor
    pure JV.null


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_cellTypeIdToGeographicMapCellType : JV := (JR.arg jargs 2)
    let mut l_tiledLayer : JV := (JR.arg jargs 3)
    let mut l_foregroundBasicColor : JV := (JR.arg jargs 4)
    let mut l_backgroundBasicColor : JV := (JR.arg jargs 5)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "id" l_id
    JR.setField this "name" l_name
    JR.setField this "cellTypeIdToGeographicMapCellType" l_cellTypeIdToGeographicMapCellType
    JR.setField this "tiledLayer" l_tiledLayer
    let _ := (<- JR.call this "setBackgroundBasicColor_1" #[l_backgroundBasicColor])
    let _ := (<- JR.call this "setForegroundBasicColor_1" #[l_foregroundBasicColor])
    pure this

initialize JR.registerClass {
    name := "SimpleGeographicMap",
    javaName := "org.allbinary.media.graphics.geography.map.SimpleGeographicMap",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("commonStrings", JV.null), ("id", JV.null), ("name", JV.null), ("cellTypeIdToGeographicMapCellType", JV.null), ("tiledLayer", JV.null), ("foregroundBasicColor", JV.null), ("backgroundBasicColor", JV.null), ("geographicMapCellTypeFactory", JV.null)],
    statics := #[],
    methods := #[
        ("getId_0", #[], false, m_getId_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("getAllBinaryTiledLayer_0", #[], false, m_getAllBinaryTiledLayer_0), 
        ("getCellTypeAt_1", #["GeographicMapCellPosition"], false, m_getCellTypeAt_1), 
        ("getCellTypeFromMapCellTypeInt_1", #["int"], false, m_getCellTypeFromMapCellTypeInt_1), 
        ("getForegroundBasicColor_0", #[], false, m_getForegroundBasicColor_0), 
        ("setForegroundBasicColor_1", #["BasicColor"], false, m_setForegroundBasicColor_1), 
        ("getBackgroundBasicColor_0", #[], false, m_getBackgroundBasicColor_0), 
        ("setBackgroundBasicColor_1", #["BasicColor"], false, m_setBackgroundBasicColor_1), 
        ("jinit_6", #["Integer", "String", "intArr", "AllBinaryTiledLayer", "BasicColor", "BasicColor"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SimpleGeographicMap


