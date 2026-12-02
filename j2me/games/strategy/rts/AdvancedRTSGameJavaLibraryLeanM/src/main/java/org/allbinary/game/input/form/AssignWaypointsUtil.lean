-- Generated Code Do Not Modify
-- package org.allbinary.game.input.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AssignWaypointsUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "WAYPOINT_EVENT" (<- JR.new "RTSLayerEvent" #[(<- JR.getStatic "NullPathFindingLayer" "NULL_PATH_FINDING_LAYER")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AssignWaypointsUtil" "instance" (<- JR.new "AssignWaypointsUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AssignWaypointsUtil" "instance")


def m_set_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unitLayer : JV := (JR.arg jargs 0)
    let mut l_ownerAdvancedRTSGameLayer : JV := (JR.arg jargs 1)
    try
        let mut l_list : JV := (<- JR.call (<- JR.call l_ownerAdvancedRTSGameLayer "getWaypointBehavior_0" #[]) "getOwnedWaypointList_0" #[])
        let mut l_unitWaypointBehavior : JV := (<- JR.call l_unitLayer "getWaypointBehavior_0" #[])
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_list "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                let mut l_ownedWaypointLayer : JV := (<- JR.call l_list "get_1" #[l_index])
                let _ := (<- JR.call (<- JR.getField this "WAYPOINT_EVENT") "setRtsLayer_1" #[l_ownedWaypointLayer])
                let _ := (<- JR.call l_unitWaypointBehavior "onWaypointEvent_1" #[(<- JR.getField this "WAYPOINT_EVENT")])
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        let mut l_waypointLayer : JV := (<- JR.call (<- JR.callStatic "PrimaryWaypointHelper" "getInstance_0" #[]) "getWaypointLayer_0" #[])
        if JR.truth (<- JR.ne l_waypointLayer (<- JR.getStatic "NullPathFindingLayer" "NULL_PATH_FINDING_LAYER")) then
            let _ := (<- JR.call (<- JR.getField this "WAYPOINT_EVENT") "setRtsLayer_1" #[l_waypointLayer])
            let _ := (<- JR.call l_unitWaypointBehavior "onWaypointEvent_1" #[(<- JR.getField this "WAYPOINT_EVENT")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "set"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AssignWaypointsUtil",
    javaName := "org.allbinary.game.input.form.AssignWaypointsUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("WAYPOINT_EVENT", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("set_2", #["UnitLayer", "AdvancedRTSGameLayer"], false, m_set_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AssignWaypointsUtil


