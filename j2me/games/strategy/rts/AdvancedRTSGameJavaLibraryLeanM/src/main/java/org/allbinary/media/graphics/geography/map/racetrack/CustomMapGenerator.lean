-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CustomMapGenerator

def jfields (this : JV) : JM JV := do
    JR.setField this "dropCellPositionHistory" (<- JR.callStatic "DropCellPositionHistory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_copyMapIntoCustomMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mapArray : JV := (<- JR.call (<- JR.call (<- JR.getField this "raceTrackGeographicMap") "getRaceTrackData_0" #[]) "getMapArray_0" #[])
    let mut l_startIndex2 : JV := (JR.asI (<- JR.sub (<- JR.alen (<- JR.aget l_mapArray (JV.int 0))) (JV.int 1)))
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.alen l_mapArray) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            if true then
                let mut l_index2 : JV := (JR.asI l_startIndex2)
                repeat
                    if !(JR.truth (<- JR.ge l_index2 (JV.int 0))) then break
                    JR.aset (<- JR.aget (<- JR.getField this "customMapArray") l_index) l_index2 (<- JR.call this "getCustomType_3" #[l_index2, l_index, (<- JR.aget (<- JR.aget l_mapArray l_index) l_index2)])
                    l_index2 := (JR.dec l_index2)
                    pure ()
                pure ()
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    pure JV.null


def m_getCustomType_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_column : JV := (JR.asI (JR.arg jargs 0))
    let mut l_row : JV := (JR.asI (JR.arg jargs 1))
    let mut l_currentType : JV := (JR.asI (JR.arg jargs 2))
    let mut l_emptyType : JV := (JR.asI (<- JR.call (<- JR.getField this "geographicMapCellTypeFactory") "getEmptyType_0" #[]))
    let mut l_geographicMapCellPositionFactory : JV := (<- JR.call (<- JR.getField this "raceTrackGeographicMap") "getGeographicMapCellPositionFactory_0" #[])
    let mut l_cellPosition : JV := (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[l_column, l_row])
    if JR.truth (<- JR.call (<- JR.getField this "dropCellPositionHistory") "isCellPositionWithDrop_1" #[l_cellPosition]) then
        let mut l_layer : JV := (<- JR.call (<- JR.getField this "dropCellPositionHistory") "getLayerInterface_1" #[l_cellPosition])
        if JR.truth (<- JR.eq l_layer (<- JR.getStatic "AllBinaryLayer" "NULL_ALLBINARY_LAYER")) then
            return (JR.asI l_emptyType)
        let mut l_rtsLayer : JV := l_layer
        if JR.truth (JR.not ((<- JR.eq (<- JR.call l_rtsLayer "getType_0" #[]) (<- JR.callStatic "WaypointLayer" "getStaticType_0" #[])))) then
            return (JR.asI l_emptyType)
        pure ()
    return (JR.asI l_currentType)


def m_getCustomMapArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "customMapArray")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackGeographicMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "CustomMapGeneratorBase" this #[]
    let _ <- jfields this
    JR.setField this "raceTrackGeographicMap" l_raceTrackGeographicMap
    JR.setField this "geographicMapCellTypeFactory" (<- JR.call (<- JR.getField this "raceTrackGeographicMap") "getGeographicMapCellTypeFactory_0" #[])
    let mut l_mapArray : JV := (<- JR.call (<- JR.call l_raceTrackGeographicMap "getRaceTrackData_0" #[]) "getMapArray_0" #[])
    let mut l_size2 : JV := (JR.asI (<- JR.alen (<- JR.aget l_mapArray (JV.int 0))))
    JR.setField this "customMapArray" (<- JR.newArray "I" 2 #[(<- JR.alen l_mapArray), l_size2])
    if JR.truth (<- JR.cor (<- JR.ne (<- JR.alen l_mapArray) (<- JR.alen (<- JR.getField this "customMapArray"))) (do pure (<- JR.ne (<- JR.alen (<- JR.aget l_mapArray (JV.int 0))) (<- JR.alen (<- JR.aget (<- JR.getField this "customMapArray") (JV.int 0)))))) then
        throw (<- JR.new "Exception" #[(JV.str "Array Incorrect")])
    pure this

initialize JR.registerClass {
    name := "CustomMapGenerator",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator",
    super := "CustomMapGeneratorBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("customMapArray", JV.null), ("raceTrackGeographicMap", JV.null), ("geographicMapCellTypeFactory", JV.null), ("dropCellPositionHistory", JV.null)],
    statics := #[],
    methods := #[
        ("copyMapIntoCustomMap_0", #[], false, m_copyMapIntoCustomMap_0), 
        ("getCustomType_3", #["int", "int", "int"], false, m_getCustomType_3), 
        ("getCustomMapArray_0", #[], false, m_getCustomMapArray_0), 
        ("jinit_1", #["RaceTrackGeographicMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CustomMapGenerator


