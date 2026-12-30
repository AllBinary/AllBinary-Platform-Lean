-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RaceTrackData

def jfields (this : JV) : JM JV := do
    JR.setField this "tileSetImage" (<- JR.getStatic "NullImage" "NULL_IMAGE")
    JR.setField this "miniTileSetImage" (<- JR.getStatic "NullImage" "NULL_IMAGE")
    JR.setField this "cellWidth" (JR.asI (JV.int 0))
    JR.setField this "cellHeight" (JR.asI (JV.int 0))
    JR.setField this "miniCellWidth" (JR.asI (JV.int 0))
    JR.setField this "miniCellHeight" (JR.asI (JV.int 0))
    JR.setField this "mapArray" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_INT_ARRAY_ARRAY")
    JR.setField this "cellTypeIdToGeographicMapCellTypeArray" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_INT_ARRAY")
    JR.setField this "NO_OVER_PASSES_ARRAY" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setField this "overPassGeographicMapCellPositionArray" (<- JR.getField this "NO_OVER_PASSES_ARRAY")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setMapArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mapArray : JV := (JR.arg jargs 0)
    JR.setField this "mapArray" l_mapArray
    pure JV.null


def m_getMapArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "mapArray")


def m_setCellTypeIdToGeographicMapCellTypeArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellTypeIdToGeographicMapCellTypeArray : JV := (JR.arg jargs 0)
    JR.setField this "cellTypeIdToGeographicMapCellTypeArray" l_cellTypeIdToGeographicMapCellTypeArray
    pure JV.null


def m_getCellTypeIdToGeographicMapCellTypeArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "cellTypeIdToGeographicMapCellTypeArray")


def m_setCellWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellWidth : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "cellWidth" (JR.asI l_cellWidth)
    pure JV.null


def m_getCellWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "cellWidth"))


def m_setCellHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellHeight : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "cellHeight" (JR.asI l_cellHeight)
    pure JV.null


def m_getCellHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "cellHeight"))


def m_getOverPassGeographicMapCellPositionArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "overPassGeographicMapCellPositionArray")


def m_setOverPassGeographicMapCellPositionArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_overPassGeographicMapCellPositionArray : JV := (JR.arg jargs 0)
    JR.setField this "overPassGeographicMapCellPositionArray" l_overPassGeographicMapCellPositionArray
    pure JV.null


def m_getTileSetImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "tileSetImage")


def m_setTileSetImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tileSetImage : JV := (JR.arg jargs 0)
    JR.setField this "tileSetImage" l_tileSetImage
    pure JV.null


def m_getMiniTileSetImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "miniTileSetImage")


def m_setMiniTileSetImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_miniTileSetImage : JV := (JR.arg jargs 0)
    JR.setField this "miniTileSetImage" l_miniTileSetImage
    pure JV.null


def m_getMiniCellWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "miniCellWidth"))


def m_setMiniCellWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_miniCellWidth : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "miniCellWidth" (JR.asI l_miniCellWidth)
    pure JV.null


def m_getMiniCellHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "miniCellHeight"))


def m_setMiniCellHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_miniCellHeight : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "miniCellHeight" (JR.asI l_miniCellHeight)
    pure JV.null


def m_setId_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    JR.setField this "id" l_id
    pure JV.null


def m_getId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "id")


def jinit_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_cellWidth : JV := (JR.asI (JR.arg jargs 1))
    let mut l_cellHeight : JV := (JR.asI (JR.arg jargs 2))
    let mut l_miniCellWidth : JV := (JR.asI (JR.arg jargs 3))
    let mut l_miniCellHeight : JV := (JR.asI (JR.arg jargs 4))
    let mut l_cellTypeIdToGeographicMapCellTypeArray : JV := (JR.arg jargs 5)
    let mut l_mapArray : JV := (JR.arg jargs 6)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "id" l_id
    JR.setField this "cellWidth" (JR.asI l_cellWidth)
    JR.setField this "cellHeight" (JR.asI l_cellHeight)
    JR.setField this "miniCellWidth" (JR.asI l_miniCellWidth)
    JR.setField this "miniCellHeight" (JR.asI l_miniCellHeight)
    JR.setField this "mapArray" l_mapArray
    JR.setField this "cellTypeIdToGeographicMapCellTypeArray" l_cellTypeIdToGeographicMapCellTypeArray
    pure this

initialize JR.registerClass {
    name := "RaceTrackData",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("tileSetImage", JV.null), ("miniTileSetImage", JV.null), ("cellWidth", (JV.int 0)), ("cellHeight", (JV.int 0)), ("miniCellWidth", (JV.int 0)), ("miniCellHeight", (JV.int 0)), ("mapArray", JV.null), ("cellTypeIdToGeographicMapCellTypeArray", JV.null), ("NO_OVER_PASSES_ARRAY", JV.null), ("overPassGeographicMapCellPositionArray", JV.null), ("id", JV.null)],
    statics := #[],
    methods := #[
        ("setMapArray_1", #["intArrArr"], false, m_setMapArray_1), 
        ("getMapArray_0", #[], false, m_getMapArray_0), 
        ("setCellTypeIdToGeographicMapCellTypeArray_1", #["intArr"], false, m_setCellTypeIdToGeographicMapCellTypeArray_1), 
        ("getCellTypeIdToGeographicMapCellTypeArray_0", #[], false, m_getCellTypeIdToGeographicMapCellTypeArray_0), 
        ("setCellWidth_1", #["int"], false, m_setCellWidth_1), 
        ("getCellWidth_0", #[], false, m_getCellWidth_0), 
        ("setCellHeight_1", #["int"], false, m_setCellHeight_1), 
        ("getCellHeight_0", #[], false, m_getCellHeight_0), 
        ("getOverPassGeographicMapCellPositionArray_0", #[], false, m_getOverPassGeographicMapCellPositionArray_0), 
        ("setOverPassGeographicMapCellPositionArray_1", #["CellPositionArr"], false, m_setOverPassGeographicMapCellPositionArray_1), 
        ("getTileSetImage_0", #[], false, m_getTileSetImage_0), 
        ("setTileSetImage_1", #["J_javax_microedition_lcdui_Image"], false, m_setTileSetImage_1), 
        ("getMiniTileSetImage_0", #[], false, m_getMiniTileSetImage_0), 
        ("setMiniTileSetImage_1", #["J_javax_microedition_lcdui_Image"], false, m_setMiniTileSetImage_1), 
        ("getMiniCellWidth_0", #[], false, m_getMiniCellWidth_0), 
        ("setMiniCellWidth_1", #["int"], false, m_setMiniCellWidth_1), 
        ("getMiniCellHeight_0", #[], false, m_getMiniCellHeight_0), 
        ("setMiniCellHeight_1", #["int"], false, m_setMiniCellHeight_1), 
        ("setId_1", #["Integer"], false, m_setId_1), 
        ("getId_0", #[], false, m_getId_0), 
        ("jinit_7", #["Integer", "int", "int", "int", "int", "intArr", "intArrArr"], false, jinit_7)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RaceTrackData


