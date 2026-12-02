-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WorkWaypoint

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "WorkWaypoint" "ID" (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 25)])
    pure JV.null


def m_visit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unitLayer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne (<- JR.aget (<- JR.call l_unitLayer "getGroupInterface_0" #[]) (JV.int 0)) (<- JR.aget (<- JR.call (<- JR.getInherited this "WorkWaypoint" "ownerLayer") "getGroupInterface_0" #[]) (JV.int 0))) then
        return JV.null
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.callInherited this "WorkWaypoint" "getConnectedWaypointList_0" #[]) "size_0" #[]))
    if JR.truth (<- JR.gt l_size (JV.int 0)) then
        let mut l_occupyList : JV := (<- JR.call (<- JR.call (<- JR.getInherited this "WorkWaypoint" "ownerLayer") "getGeographicMapCellPositionArea_0" #[]) "getOccupyingGeographicMapCellPositionList_0" #[])
        let mut l_outOfResources : JV := (JV.bool true)
        let mut l_geologicalGeographicMapCellPosition : JV := JV.null
        let mut l_geologicalResource : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (<- JR.call l_occupyList "size_0" #[]))
            repeat
                let jtemp4 : JV := (JR.dec l_index)
                l_index := jtemp4
                
                if !(JR.truth (<- JR.ge jtemp4 (JV.int 0))) then break
                l_geologicalGeographicMapCellPosition := (<- JR.call l_occupyList "get_1" #[l_index])
                l_geologicalResource := (<- JR.call l_geologicalGeographicMapCellPosition "getGeologicalResource_0" #[])
                if JR.truth (<- JR.ge (<- JR.call l_geologicalResource "getTotal_0" #[]) (JV.int 1)) then
                    l_outOfResources := (JV.bool false)
                    let mut l_maxResourceLoad : JV := (JR.asI (JR.toI (<- JR.call l_unitLayer "getMaxResourceLoad_0" #[])))
                    let _ := (<- JR.call l_geologicalResource "remove_1" #[l_maxResourceLoad])
                    let _ := (<- JR.call l_unitLayer "setLoad_1" #[l_maxResourceLoad])
                    pure ()
                pure ()
            pure ()
        let mut l_waypointInfoHudPaintable : JV := (<- JR.call (<- JR.getInherited this "WorkWaypoint" "ownerLayer") "getHudPaintable_0" #[])
        if JR.truth (<- JR.eq (<- JR.getInherited this "WorkWaypoint" "ownerLayer") (<- JR.call l_waypointInfoHudPaintable "getRtsLayer_0" #[])) then
            let _ := (<- JR.call l_waypointInfoHudPaintable "updateSelectionInfo_0" #[])
            pure ()
        if JR.truth (JR.not l_outOfResources) then
            let mut l_unitWaypointBehavior : JV := (<- JR.call l_unitLayer "getWaypointBehavior_0" #[])
            let mut l_rtsLayer : JV := JV.null
            repeat
                if !(JR.truth (<- JR.gt (<- JR.call (<- JR.callInherited this "WorkWaypoint" "getConnectedWaypointList_0" #[]) "size_0" #[]) (JV.int 0))) then break
                l_rtsLayer := (<- JR.call (<- JR.callInherited this "WorkWaypoint" "getConnectedWaypointList_0" #[]) "get_1" #[(JV.int 0)])
                if JR.truth (<- JR.call l_rtsLayer "isDestroyed_0" #[]) then
                    let _ := (<- JR.call (<- JR.callInherited this "WorkWaypoint" "getConnectedWaypointList_0" #[]) "remove_1" #[l_rtsLayer])
                    pure ()
                else
                    let _ := (<- JR.call l_unitWaypointBehavior "insertWaypoint_2" #[(JV.int 0), l_rtsLayer])
                    break
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_getType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 2))


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Waypoint" this #[l_ownerLayer, (<- JR.callStatic "WorkSound" "getInstance_0" #[])]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WorkWaypoint",
    javaName := "org.allbinary.game.layer.waypoint.WorkWaypoint",
    super := "Waypoint",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("ID", JV.null)],
    methods := #[
        ("visit_1", #["UnitLayer"], false, m_visit_1), 
        ("getType_0", #[], false, m_getType_0), 
        ("jinit_1", #["PathFindingLayerInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WorkWaypoint


