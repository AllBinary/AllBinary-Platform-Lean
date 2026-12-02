-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack.drop
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RaceTrackDropCellPositionGenerator

def jfields (this : JV) : JM JV := do
    JR.setField this "list" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "STRAIGHTAWAY" (JR.asI (JV.int 4))
    JR.setField this "raceTrackGeographicMap" (<- JR.getStatic "NullRaceTrackGeographicMap" "NULL_RACE_TRACK_GEOGRAPHIC_MAP")
    JR.setField this "raceTrackGeographicMapCellTypeFactory" (<- JR.callStatic "GeographicMapCellTypeFactory" "getInstance_0" #[])
    JR.setField this "basicArrayListUtil" (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "list") "clear_0" #[])
    pure JV.null


def m_isDropAllowedAt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_raceTrackGeographicMapCellType : JV := (<- JR.call (<- JR.getField this "raceTrackGeographicMap") "getCellTypeAt_1" #[l_geographicMapCellPosition])
    let mut l_raceTrackGeographicMapCellTypeFactory : JV := (<- JR.getField this "raceTrackGeographicMapCellTypeFactory")
    if JR.truth (<- JR.cor (<- JR.eq l_raceTrackGeographicMapCellType (<- JR.getField l_raceTrackGeographicMapCellTypeFactory "HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE")) (do pure (<- JR.eq l_raceTrackGeographicMapCellType (<- JR.getField l_raceTrackGeographicMapCellTypeFactory "VERTICAL_STRAIGHT_ROAD_CELL_TYPE")))) then
        return (JV.bool true)
    return (JV.bool false)


def m_update_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let mut l_geographicMapInterface : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "init_0" #[])
    let mut l_baseRaceTrackGeographicMap : JV := l_geographicMapInterface
    JR.setField this "raceTrackGeographicMap" l_baseRaceTrackGeographicMap
    JR.setField this "raceTrackGeographicMapCellTypeFactory" (<- JR.call l_baseRaceTrackGeographicMap "getGeographicMapCellTypeFactory_0" #[])
    let mut l_roadGeographicMapCellHistory : JV := (<- JR.callStatic "RaceTrackRoadsGeographicMapCellHistoryFactory" "getInstance_0" #[])
    let mut l_trackedList : JV := (<- JR.call l_roadGeographicMapCellHistory "getTracked_0" #[])
    let mut l_geographicMapCellPosition : JV := JV.null
    let mut l_lastIndex : JV := (JR.asI (<- JR.sub (<- JR.call l_trackedList "size_0" #[]) (JV.int 1)))
    let mut l_total : JV := (JR.asI (JV.int 0))
    let mut l_ahead : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI l_lastIndex)
        repeat
            if !(JR.truth (<- JR.gt l_index (JV.int 0))) then break
            l_geographicMapCellPosition := (<- JR.call l_trackedList "get_1" #[l_index])
            l_total := (JR.asI (JV.int 0))
            l_ahead := (JR.asI l_index)
            repeat
                if !(JR.truth (<- JR.call this "isDropAllowedAt_1" #[(<- JR.call l_trackedList "get_1" #[l_ahead])])) then break
                l_total := (JR.inc l_total)
                if JR.truth (<- JR.gt l_total (<- JR.getField this "STRAIGHTAWAY")) then
                    let _ := (<- JR.call (<- JR.getField this "list") "add_1" #[l_geographicMapCellPosition])
                    break
                l_ahead := (JR.inc l_ahead)
                if JR.truth (<- JR.gt l_ahead l_lastIndex) then
                    break
                pure ()
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "list") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub l_size (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let _ := (<- JR.call this "drop_2" #[l_allBinaryGameLayerManager, l_index])
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    pure JV.null


def m_processTick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryLayerManager : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getField this "timeDelayHelper") "isTime_1" #[(<- JR.getField (<- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[]) "startTime")]) then
        let mut l_index : JV := (JR.asI (<- JR.call (<- JR.getField this "basicArrayListUtil") "getRandomIndex_1" #[(<- JR.getField this "list")]))
        let _ := (<- JR.call this "drop_2" #[l_allBinaryLayerManager, l_index])
        pure ()
    pure JV.null


def m_drop_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    throw (<- JR.new "Exception" #[(<- JR.getField (<- JR.callStatic "CommonStrings" "getInstance_0" #[]) "NOT_IMPLEMENTED")])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BaseDropCellPositionGenerator" this #[]
    let _ <- jfields this
    JR.setField this "timeDelayHelper" (<- JR.new "TimeDelayHelper" #[(JV.int 10000)])
    pure this

initialize JR.registerClass {
    name := "RaceTrackDropCellPositionGenerator",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackDropCellPositionGenerator",
    super := "BaseDropCellPositionGenerator",
    interfaces := #[],
    isInterface := false,
    fields := #[("list", JV.null), ("timeDelayHelper", JV.null), ("STRAIGHTAWAY", (JV.int 0)), ("raceTrackGeographicMap", JV.null), ("raceTrackGeographicMapCellTypeFactory", JV.null), ("basicArrayListUtil", JV.null)],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("isDropAllowedAt_1", #["GeographicMapCellPosition"], false, m_isDropAllowedAt_1), 
        ("update_2", #["AllBinaryGameLayerManager", "BasicGeographicMap"], false, m_update_2), 
        ("processTick_1", #["AllBinaryLayerManager"], false, m_processTick_1), 
        ("drop_2", #["AllBinaryLayerManager", "int"], false, m_drop_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RaceTrackDropCellPositionGenerator


