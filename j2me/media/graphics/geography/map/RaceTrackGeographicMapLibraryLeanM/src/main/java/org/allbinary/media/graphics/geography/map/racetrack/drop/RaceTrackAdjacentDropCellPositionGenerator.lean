-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack.drop
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RaceTrackAdjacentDropCellPositionGenerator

def jfields (this : JV) : JM JV := do
    JR.setField this "layerCoveringCellPositionsUtil" (<- JR.callStatic "LayerCoveringCellPositionsUtil" "getInstance_0" #[])
    JR.setField this "groupCommonFactory" (<- JR.callStatic "GroupCommonFactory" "getInstance_0" #[])
    JR.setField this "surroundingCellPositions" (<- JR.newArray "L" 1 #[(JV.int 4)])
    JR.setField this "hashtable" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])
    JR.setField this "geographicMapDirectionUtil" (<- JR.callStatic "GeographicMapDirectionUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RaceTrackAdjacentDropCellPositionGenerator" "SINGLETON" (<- JR.new "RaceTrackAdjacentDropCellPositionGenerator" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "RaceTrackAdjacentDropCellPositionGenerator" "SINGLETON")


def m_getFirstNonRoadAdjacentCellPosition_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_column : JV := (JR.asI (JR.arg jargs 0))
    let mut l_row : JV := (JR.asI (JR.arg jargs 1))
    let mut l_nonRoadGeographicMapCellPosition : JV := (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    let mut l_geographicMapCellPositionFactory : JV := (<- JR.call (<- JR.getInherited this "RaceTrackAdjacentDropCellPositionGenerator" "raceTrackGeographicMap") "getGeographicMapCellPositionFactory_0" #[])
    JR.aset (<- JR.getField this "surroundingCellPositions") (JV.int 0) (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[l_column, (<- JR.sub l_row (JV.int 1))])
    JR.aset (<- JR.getField this "surroundingCellPositions") (JV.int 1) (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[l_column, (<- JR.add l_row (JV.int 1))])
    JR.aset (<- JR.getField this "surroundingCellPositions") (JV.int 2) (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[(<- JR.sub l_column (JV.int 1)), l_row])
    JR.aset (<- JR.getField this "surroundingCellPositions") (JV.int 3) (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[(<- JR.add l_column (JV.int 1)), l_row])
    let mut l_baseRaceTrackGeographicMap : JV := (<- JR.getInherited this "RaceTrackAdjacentDropCellPositionGenerator" "raceTrackGeographicMap")
    let mut l_raceTrackGeographicMapCellTypeFactory : JV := (<- JR.call l_baseRaceTrackGeographicMap "getGeographicMapCellTypeFactory_0" #[])
    let mut l_geographicMapCellPosition : JV := JV.null
    let mut l_raceTrackGeographicMapCellType : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (<- JR.alen (<- JR.getField this "surroundingCellPositions")))
        repeat
            let jtemp1 : JV := (JR.dec l_index)
            l_index := jtemp1
            
            if !(JR.truth (<- JR.ge jtemp1 (JV.int 0))) then break
            l_geographicMapCellPosition := (<- JR.aget (<- JR.getField this "surroundingCellPositions") l_index)
            l_raceTrackGeographicMapCellType := (<- JR.call (<- JR.getInherited this "RaceTrackAdjacentDropCellPositionGenerator" "raceTrackGeographicMap") "getCellTypeAt_1" #[l_geographicMapCellPosition])
            if JR.truth (JR.not (<- JR.call l_raceTrackGeographicMapCellTypeFactory "isPath_1" #[l_raceTrackGeographicMapCellType])) then
                l_nonRoadGeographicMapCellPosition := l_geographicMapCellPosition
                break
            pure ()
        pure ()
    return l_nonRoadGeographicMapCellPosition


def m_update_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let mut l_geographicMapInterface : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "hashtable") "put_2" #[(<- JR.getStatic "AllBinaryGameLayerManager" "ID"), l_allBinaryGameLayerManager])
    let _ := (<- JR.callSuper "RaceTrackDropCellPositionGenerator" this "update_2" #[l_allBinaryGameLayerManager, l_geographicMapInterface])
    pure JV.null


def m_drop_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_geographicMapCellPosition : JV := (<- JR.call (<- JR.getInherited this "RaceTrackAdjacentDropCellPositionGenerator" "list") "get_1" #[l_index])
    let mut l_randomGeographicMapCellPosition : JV := (<- JR.call this "getFirstNonRoadAdjacentCellPosition_2" #[(<- JR.call l_geographicMapCellPosition "getColumn_0" #[]), (<- JR.call l_geographicMapCellPosition "getRow_0" #[])])
    if JR.truth (<- JR.eq l_randomGeographicMapCellPosition JV.null) then
        return JV.null
    let mut l_dropCellPositionHistory : JV := (<- JR.callStatic "DropCellPositionHistory" "getInstance_0" #[])
    if JR.truth (JR.not (<- JR.call l_dropCellPositionHistory "isCellPositionWithDrop_1" #[l_geographicMapCellPosition])) then
        let mut l_direction : JV := (<- JR.call (<- JR.getField this "geographicMapDirectionUtil") "getDirectionFromCellPositionToAdjacentCellPosition_2" #[l_randomGeographicMapCellPosition, l_geographicMapCellPosition])
        let mut l_objectCanBeNull : JV := (<- JR.call (<- JR.getField this "hashtable") "get_1" #[(<- JR.getField (<- JR.getField this "groupCommonFactory") "ID")])
        if JR.truth (<- JR.ne l_objectCanBeNull JV.null) then
            pure ()
        else
            let _ := (<- JR.call (<- JR.getField this "hashtable") "put_2" #[(<- JR.getField (<- JR.getField this "groupCommonFactory") "ID"), (<- JR.getField (<- JR.callStatic "BasicGroupFactory" "getInstance_0" #[]) "NONE_ARRAY")])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "hashtable") "put_2" #[(<- JR.getField (<- JR.callStatic "DirectionFactory" "getInstance_0" #[]) "NAME"), l_direction])
        let mut l_point : JV := (<- JR.call l_randomGeographicMapCellPosition "getPoint_0" #[])
        let mut l_x : JV := (JR.asI (<- JR.call l_point "getX_0" #[]))
        let mut l_y : JV := (JR.asI (<- JR.call l_point "getY_0" #[]))
        let mut l_z : JV := (JR.asI (<- JR.call l_point "getZ_0" #[]))
        let mut l_layerInterface : JV := (<- JR.call (<- JR.call (<- JR.callStatic "RaceTrackAdjacentDropLayerFactory" "getInstance_0" #[]) "getRandomInstance_0" #[]) "getNextInstance_4" #[(<- JR.getField this "hashtable"), l_x, l_y, l_z])
        let mut l_baseRaceTrackGeographicMap : JV := (<- JR.getInherited this "RaceTrackAdjacentDropCellPositionGenerator" "raceTrackGeographicMap")
        let mut l_list : JV := (<- JR.call (<- JR.getField this "layerCoveringCellPositionsUtil") "getAll_4" #[l_baseRaceTrackGeographicMap, l_randomGeographicMapCellPosition, l_layerInterface, (<- JR.new "BasicArrayListD" #[])])
        if JR.truth (<- JR.call l_dropCellPositionHistory "anyCellPositionWithDrop_1" #[l_list]) then
            return JV.null
        let mut l_geographicMapCellType : JV := JV.null
        if true then
            let mut l_index2 : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
            repeat
                let jtemp7 : JV := (JR.dec l_index2)
                l_index2 := jtemp7
                
                if !(JR.truth (<- JR.ge jtemp7 (JV.int 0))) then break
                l_geographicMapCellType := (<- JR.call (<- JR.getInherited this "RaceTrackAdjacentDropCellPositionGenerator" "raceTrackGeographicMap") "getCellTypeAt_1" #[(<- JR.call l_list "get_1" #[l_index2])])
                if JR.truth (<- JR.call (<- JR.getInherited this "RaceTrackAdjacentDropCellPositionGenerator" "raceTrackGeographicMapCellTypeFactory") "isPath_1" #[l_geographicMapCellType]) then
                    return JV.null
                pure ()
            pure ()
        let _ := (<- JR.call l_dropCellPositionHistory "addAll_2" #[l_list, l_layerInterface])
        let _ := (<- JR.call l_allBinaryLayerManager "append_1" #[l_layerInterface])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "RaceTrackDropCellPositionGenerator" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RaceTrackAdjacentDropCellPositionGenerator",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropCellPositionGenerator",
    super := "RaceTrackDropCellPositionGenerator",
    interfaces := #[],
    isInterface := false,
    fields := #[("layerCoveringCellPositionsUtil", JV.null), ("groupCommonFactory", JV.null), ("surroundingCellPositions", JV.null), ("hashtable", JV.null), ("geographicMapDirectionUtil", JV.null)],
    statics := #[("SINGLETON", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getFirstNonRoadAdjacentCellPosition_2", #["int", "int"], false, m_getFirstNonRoadAdjacentCellPosition_2), 
        ("update_2", #["AllBinaryGameLayerManager", "BasicGeographicMap"], false, m_update_2), 
        ("drop_2", #["AllBinaryLayerManager", "int"], false, m_drop_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RaceTrackAdjacentDropCellPositionGenerator


