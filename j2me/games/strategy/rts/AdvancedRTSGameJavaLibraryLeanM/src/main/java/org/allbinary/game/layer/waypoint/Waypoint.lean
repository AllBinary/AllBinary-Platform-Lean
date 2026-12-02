-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Waypoint

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicArrayListUtil" (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[])
    JR.setField this "endList" (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])
    JR.setField this "paths" (<- JR.getField (<- JR.getField this "basicArrayListUtil") "NULL_ARRAY_OF_ARRAY")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "WaypointBase" this "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
    let mut l_geographicMapCompositeInterface : JV := l_allBinaryGameLayerManager
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let mut l_tiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    if JR.truth (<- JR.ne (<- JR.getField this "paths") (<- JR.getField (<- JR.getField this "basicArrayListUtil") "NULL_ARRAY_OF_ARRAY")) then
        throw (<- JR.new "RuntimeException" #[])
    JR.setField this "endList" (<- JR.call (<- JR.getField this "ownerLayer") "getEndGeographicMapCellPositionList_0" #[])
    JR.setField this "paths" (<- JR.newArray "L" 2 #[(<- JR.call l_tiledLayer "getColumns_0" #[]), (<- JR.call l_tiledLayer "getRows_0" #[])])
    let _ := (<- JR.call this "clearPaths_0" #[])
    pure JV.null


def m_releaseCachedPaths_0 (this : JV) (jargs : Array JV) : JM JV := do
    if true then
        let mut l_columnIndex : JV := (JR.asI (<- JR.alen (<- JR.getField this "paths")))
        repeat
            let jtemp3 : JV := (JR.dec l_columnIndex)
            l_columnIndex := jtemp3
            
            if !(JR.truth (<- JR.ge jtemp3 (JV.int 0))) then break
            if true then
                let mut l_rowIndex : JV := (JR.asI (<- JR.alen (<- JR.getField this "paths")))
                repeat
                    let jtemp2 : JV := (JR.dec l_rowIndex)
                    l_rowIndex := jtemp2
                    
                    if !(JR.truth (<- JR.ge jtemp2 (JV.int 0))) then break
                    let mut l_pathsList : JV := (<- JR.aget (<- JR.aget (<- JR.getField this "paths") l_columnIndex) l_rowIndex)
                    if JR.truth (<- JR.ne l_pathsList (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])) then
                        let _ := (<- JR.call (<- JR.callStatic "BasicGeographicMapExtractedPathsCacheFactory" "getInstance_0" #[]) "release_1" #[l_pathsList])
                        pure ()
                    pure ()
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_getPathsListFromCacheOnly_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    return (<- JR.aget (<- JR.aget (<- JR.getField this "paths") (<- JR.call l_geographicMapCellPosition "getColumn_0" #[])) (<- JR.call l_geographicMapCellPosition "getRow_0" #[]))


def m_getPathsListRunnable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_pathsList : JV := (<- JR.aget (<- JR.aget (<- JR.getField this "paths") (<- JR.call l_geographicMapCellPosition "getColumn_0" #[])) (<- JR.call l_geographicMapCellPosition "getRow_0" #[]))
    if JR.truth (<- JR.eq l_pathsList (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])) then
        l_pathsList := (<- JR.call this "createPaths_1" #[l_geographicMapCellPosition])
        JR.aset (<- JR.aget (<- JR.getField this "paths") (<- JR.call l_geographicMapCellPosition "getColumn_0" #[])) (<- JR.call l_geographicMapCellPosition "getRow_0" #[]) l_pathsList
        pure ()
    return l_pathsList


def m_getEndGeographicMapCellPosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startGeographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_endGeographicMapCellPosition : JV := (<- JR.call (<- JR.getField this "basicArrayListUtil") "getRandom_1" #[(<- JR.getField this "endList")])
    if JR.truth (<- JR.eq l_startGeographicMapCellPosition l_endGeographicMapCellPosition) then
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "endList") "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                l_endGeographicMapCellPosition := (<- JR.call (<- JR.getField this "endList") "get_1" #[l_index])
                if JR.truth (<- JR.ne l_startGeographicMapCellPosition l_endGeographicMapCellPosition) then
                    break
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        pure ()
    return l_endGeographicMapCellPosition


def m_createPaths_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startGeographicMapCellPosition : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "endList") "size_0" #[]) (JV.int 0)) then
        return (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])
    let mut l_endGeographicMapCellPosition : JV := (<- JR.call this "getEndGeographicMapCellPosition_1" #[l_startGeographicMapCellPosition])
    if JR.truth (<- JR.eq l_endGeographicMapCellPosition JV.null) then
        return (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])
    if JR.truth (<- JR.eq l_startGeographicMapCellPosition l_endGeographicMapCellPosition) then
        if JR.truth (<- JR.call (<- JR.getField this "ownerLayer") "shouldHandleStartSameAsEnd_0" #[]) then
            return (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])
        else
            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Start should not be End: ") (<- JR.call (<- JR.getField this "endList") "size_0" #[]))])
        pure ()
    let mut l_geographicMapCompositeInterface : JV := (<- JR.getInherited this "Waypoint" "allBinaryGameLayerManagerP")
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let mut l_raceTrackGeographicMap : JV := l_geographicMapInterface
    let mut l_raceTrackGeographicMapCellTypeFactory : JV := (<- JR.call l_raceTrackGeographicMap "getGeographicMapCellTypeFactory_0" #[])
    let mut l_customMapGenerator : JV := (<- JR.call l_raceTrackGeographicMap "getCustomMapGenerator_0" #[])
    let _ := (<- JR.call l_customMapGenerator "copyMapIntoCustomMap_0" #[])
    let mut l_customMapArray : JV := (<- JR.call l_customMapGenerator "getCustomMapArray_0" #[])
    JR.aset (<- JR.aget l_customMapArray (<- JR.call l_startGeographicMapCellPosition "getRow_0" #[])) (<- JR.call l_startGeographicMapCellPosition "getColumn_0" #[]) (<- JR.call l_raceTrackGeographicMapCellTypeFactory "getStartType_0" #[])
    JR.aset (<- JR.aget l_customMapArray (<- JR.call l_endGeographicMapCellPosition "getRow_0" #[])) (<- JR.call l_endGeographicMapCellPosition "getColumn_0" #[]) (<- JR.call l_raceTrackGeographicMapCellTypeFactory "getEndType_0" #[])
    let mut l_pathFindingInfo : JV := (<- JR.call (<- JR.callStatic "PathFindingInfoFactory" "getInstance_0" #[]) "getInstancePathFindingInfo_2" #[l_raceTrackGeographicMap, l_customMapArray])
    let mut l_list : JV := (<- JR.call (<- JR.callStatic "PathGenerator" "getInstance_0" #[]) "getInstanceNoCache_3" #[l_geographicMapInterface, l_pathFindingInfo, (JV.int 2)])
    if JR.truth (<- JR.lt (<- JR.call l_list "size_0" #[]) (JV.int 1)) then
        throw (<- JR.new "Exception" #[(JV.str "Path may have been cleared by clearing caching")])
    return l_list


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.getField (<- JR.callStatic "EventStrings" "getInstance_0" #[]) "PERFORMANCE_MESSAGE"), this])
    pure JV.null


def m_onBuildingEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "clearPaths_0" #[])
    pure JV.null


def m_clearPaths_0 (this : JV) (jargs : Array JV) : JM JV := do
    if true then
        let mut l_columnIndex : JV := (JR.asI (<- JR.alen (<- JR.getField this "paths")))
        repeat
            let jtemp8 : JV := (JR.dec l_columnIndex)
            l_columnIndex := jtemp8
            
            if !(JR.truth (<- JR.ge jtemp8 (JV.int 0))) then break
            if true then
                let mut l_rowIndex : JV := (JR.asI (<- JR.alen (<- JR.getField this "paths")))
                repeat
                    let jtemp7 : JV := (JR.dec l_rowIndex)
                    l_rowIndex := jtemp7
                    
                    if !(JR.truth (<- JR.ge jtemp7 (JV.int 0))) then break
                    JR.aset (<- JR.aget (<- JR.getField this "paths") l_columnIndex) l_rowIndex (<- JR.call (<- JR.getField this "basicArrayListUtil") "getImmutableInstance_0" #[])
                    pure ()
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.callInherited this "Waypoint" "getConnectedWaypointList_0" #[]) "clear_0" #[])
    let _ := (<- JR.call this "releaseCachedPaths_0" #[])
    pure JV.null


def m_visit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unitLayer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne (<- JR.aget (<- JR.call l_unitLayer "getGroupInterface_0" #[]) (JV.int 0)) (<- JR.aget (<- JR.call (<- JR.getField this "ownerLayer") "getGroupInterface_0" #[]) (JV.int 0))) then
        return JV.null
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.callInherited this "Waypoint" "getConnectedWaypointList_0" #[]) "size_0" #[]))
    if JR.truth (<- JR.gt l_size (JV.int 0)) then
        let mut l_unitWaypointBehavior : JV := (<- JR.call l_unitLayer "getWaypointBehavior_0" #[])
        repeat
            if !(JR.truth (<- JR.gt (<- JR.call (<- JR.callInherited this "Waypoint" "getConnectedWaypointList_0" #[]) "size_0" #[]) (JV.int 0))) then break
            let mut l_rtsLayer : JV := (<- JR.call (<- JR.callInherited this "Waypoint" "getConnectedWaypointList_0" #[]) "get_1" #[(JV.int 0)])
            if JR.truth (<- JR.call l_rtsLayer "isDestroyed_0" #[]) then
                let _ := (<- JR.call (<- JR.callInherited this "Waypoint" "getConnectedWaypointList_0" #[]) "remove_1" #[l_rtsLayer])
                pure ()
            else
                let _ := (<- JR.call l_unitLayer "handleCost_1" #[(<- JR.getField this "ownerLayer")])
                let _ := (<- JR.call l_unitWaypointBehavior "insertWaypoint_2" #[(JV.int 0), l_rtsLayer])
                break
            pure ()
        pure ()
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_sound : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "WaypointBase" this #[l_sound]
    let _ <- jfields this
    JR.setField this "ownerLayer" l_ownerLayer
    pure this

initialize JR.registerClass {
    name := "Waypoint",
    javaName := "org.allbinary.game.layer.waypoint.Waypoint",
    super := "WaypointBase",
    interfaces := #["BuildingEventListenerInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("basicArrayListUtil", JV.null), ("ownerLayer", JV.null), ("endList", JV.null), ("paths", JV.null)],
    statics := #[],
    methods := #[
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("releaseCachedPaths_0", #[], false, m_releaseCachedPaths_0), 
        ("getPathsListFromCacheOnly_1", #["GeographicMapCellPosition"], false, m_getPathsListFromCacheOnly_1), 
        ("getPathsListRunnable_1", #["GeographicMapCellPosition"], false, m_getPathsListRunnable_1), 
        ("getEndGeographicMapCellPosition_1", #["GeographicMapCellPosition"], false, m_getEndGeographicMapCellPosition_1), 
        ("createPaths_1", #["GeographicMapCellPosition"], false, m_createPaths_1), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("onBuildingEvent_1", #["RTSLayerEvent"], false, m_onBuildingEvent_1), 
        ("clearPaths_0", #[], false, m_clearPaths_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("visit_1", #["PathFindingLayerInterface"], false, m_visit_1), 
        ("jinit_2", #["PathFindingLayerInterface", "Sound"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Waypoint


