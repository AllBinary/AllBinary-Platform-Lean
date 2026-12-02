-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MultipassNoCacheWaypoint

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "WaypointBase" this "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
    pure JV.null


def m_releaseCachedPaths_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_getPathFindingInfo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_startGeographicMapCellPosition : JV := l_geographicMapCellPosition
    let mut l_endGeographicMapCellPosition : JV := (<- JR.call this "getEndGeographicMapCellPosition_1" #[l_startGeographicMapCellPosition])
    if JR.truth (<- JR.eq l_endGeographicMapCellPosition JV.null) then
        return (<- JR.getStatic "PathFindingInfo" "NULL_PATH_FINDING_INFO")
    if JR.truth (<- JR.eq l_startGeographicMapCellPosition l_endGeographicMapCellPosition) then
        if JR.truth (<- JR.call (<- JR.getField this "ownerLayer") "shouldHandleStartSameAsEnd_0" #[]) then
            return (<- JR.getStatic "PathFindingInfo" "NULL_PATH_FINDING_INFO")
        else
            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Start should not be End: ") l_endGeographicMapCellPosition)])
        pure ()
    let mut l_geographicMapCompositeInterface : JV := (<- JR.getInherited this "MultipassNoCacheWaypoint" "allBinaryGameLayerManagerP")
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let mut l_raceTrackGeographicMap : JV := l_geographicMapInterface
    let mut l_raceTrackGeographicMapCellTypeFactory : JV := (<- JR.call l_raceTrackGeographicMap "getGeographicMapCellTypeFactory_0" #[])
    let mut l_customMapGenerator : JV := (<- JR.call l_raceTrackGeographicMap "getCustomMapGenerator_0" #[])
    let _ := (<- JR.call l_customMapGenerator "copyMapIntoCustomMap_0" #[])
    let mut l_customMapArray : JV := (<- JR.call l_customMapGenerator "getCustomMapArray_0" #[])
    JR.aset (<- JR.aget l_customMapArray (<- JR.call l_startGeographicMapCellPosition "getRow_0" #[])) (<- JR.call l_startGeographicMapCellPosition "getColumn_0" #[]) (<- JR.call l_raceTrackGeographicMapCellTypeFactory "getStartType_0" #[])
    JR.aset (<- JR.aget l_customMapArray (<- JR.call l_endGeographicMapCellPosition "getRow_0" #[])) (<- JR.call l_endGeographicMapCellPosition "getColumn_0" #[]) (<- JR.call l_raceTrackGeographicMapCellTypeFactory "getEndType_0" #[])
    let mut l_pathFindingInfo : JV := (<- JR.call (<- JR.callStatic "PathFindingInfoFactory" "getInstance_0" #[]) "getInstancePathFindingInfo_2" #[l_raceTrackGeographicMap, l_customMapArray])
    return l_pathFindingInfo


def m_getPathsList_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_pathFindingInfo : JV := (JR.arg jargs 1)
    let mut l_multipassState : JV := (JR.arg jargs 2)
    try
        if JR.truth (<- JR.eq l_pathFindingInfo JV.null) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "pathFindingInfo: ") l_pathFindingInfo), this, (JV.str "getPathsList")])
            return (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[])
        let mut l_geographicMapCompositeInterface : JV := (<- JR.getInherited this "MultipassNoCacheWaypoint" "allBinaryGameLayerManagerP")
        let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
        let mut l_list : JV := (<- JR.call (<- JR.callStatic "PathGenerator" "getInstance_0" #[]) "createN_4" #[l_geographicMapInterface, l_pathFindingInfo, (JV.int 2), l_multipassState])
        if JR.truth (<- JR.cand (<- JR.ne l_list JV.null) (do pure (<- JR.ne l_list (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[])))) then
            if JR.truth (<- JR.lt (<- JR.call l_list "size_0" #[]) (JV.int 1)) then
                throw (<- JR.new "Exception" #[(JV.str "Path may have been cleared by clearing caching")])
            return l_list
        return (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "getPathsList"), l_e])
            return (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[])
        else
            throw jex0
    pure JV.null


def m_getEndGeographicMapCellPosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_startGeographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_endList : JV := (<- JR.call (<- JR.getField this "ownerLayer") "getEndGeographicMapCellPositionList_0" #[])
    let mut l_endGeographicMapCellPosition : JV := (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getRandom_1" #[l_endList])
    if JR.truth (<- JR.eq l_startGeographicMapCellPosition l_endGeographicMapCellPosition) then
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_endList "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                l_endGeographicMapCellPosition := (<- JR.call l_endList "get_1" #[l_index])
                if JR.truth (<- JR.ne l_startGeographicMapCellPosition l_endGeographicMapCellPosition) then
                    break
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        pure ()
    return l_endGeographicMapCellPosition


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.getField (<- JR.callStatic "EventStrings" "getInstance_0" #[]) "PERFORMANCE_MESSAGE"), this])
    pure JV.null


def m_onBuildingEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.callInherited this "MultipassNoCacheWaypoint" "getConnectedWaypointList_0" #[]) "clear_0" #[])
    pure JV.null


def m_visit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unitLayer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne (<- JR.aget (<- JR.call l_unitLayer "getGroupInterface_0" #[]) (JV.int 0)) (<- JR.aget (<- JR.call (<- JR.getField this "ownerLayer") "getGroupInterface_0" #[]) (JV.int 0))) then
        return JV.null
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.callInherited this "MultipassNoCacheWaypoint" "getConnectedWaypointList_0" #[]) "size_0" #[]))
    if JR.truth (<- JR.gt l_size (JV.int 0)) then
        let mut l_unitWaypointBehavior : JV := (<- JR.call l_unitLayer "getWaypointBehavior_0" #[])
        repeat
            if !(JR.truth (<- JR.gt (<- JR.call (<- JR.callInherited this "MultipassNoCacheWaypoint" "getConnectedWaypointList_0" #[]) "size_0" #[]) (JV.int 0))) then break
            let mut l_rtsLayer : JV := (<- JR.call (<- JR.callInherited this "MultipassNoCacheWaypoint" "getConnectedWaypointList_0" #[]) "get_1" #[(JV.int 0)])
            if JR.truth (<- JR.call l_rtsLayer "isDestroyed_0" #[]) then
                let _ := (<- JR.call (<- JR.callInherited this "MultipassNoCacheWaypoint" "getConnectedWaypointList_0" #[]) "remove_1" #[l_rtsLayer])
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
    name := "MultipassNoCacheWaypoint",
    javaName := "org.allbinary.game.layer.waypoint.MultipassNoCacheWaypoint",
    super := "WaypointBase",
    interfaces := #["BuildingEventListenerInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("ownerLayer", JV.null)],
    statics := #[],
    methods := #[
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("releaseCachedPaths_0", #[], false, m_releaseCachedPaths_0), 
        ("getPathFindingInfo_1", #["GeographicMapCellPosition"], false, m_getPathFindingInfo_1), 
        ("getPathsList_3", #["GeographicMapCellPosition", "PathFindingInfo", "MultipassState"], false, m_getPathsList_3), 
        ("getEndGeographicMapCellPosition_1", #["GeographicMapCellPosition"], false, m_getEndGeographicMapCellPosition_1), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("onBuildingEvent_1", #["RTSLayerEvent"], false, m_onBuildingEvent_1), 
        ("reset_0", #[], false, m_reset_0), 
        ("visit_1", #["PathFindingLayerInterface"], false, m_visit_1), 
        ("jinit_2", #["PathFindingLayerInterface", "Sound"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MultipassNoCacheWaypoint


