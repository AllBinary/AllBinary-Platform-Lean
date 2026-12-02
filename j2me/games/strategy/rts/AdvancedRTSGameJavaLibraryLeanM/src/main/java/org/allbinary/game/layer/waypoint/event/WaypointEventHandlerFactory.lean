-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WaypointEventHandlerFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "WaypointEventHandlerFactory" "eventHandlerArray" (<- JR.arrayOf "L" #[(<- JR.new "WaypointEventHandler" #[]), (<- JR.new "WaypointEventHandler" #[]), (<- JR.new "WaypointEventHandler" #[]), (<- JR.new "WaypointEventHandler" #[]), (<- JR.new "WaypointEventHandler" #[]), (<- JR.new "WaypointEventHandler" #[]), (<- JR.new "WaypointEventHandler" #[]), (<- JR.new "WaypointEventHandler" #[]), (<- JR.new "WaypointEventHandler" #[]), (<- JR.new "WaypointEventHandler" #[])])
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_groupInterface : JV := (JR.arg jargs 0)
    let mut l_groupId : JV := (JR.asI (JR.toI (<- JR.call l_groupInterface "getGroupId_0" #[])))
    return (<- JR.aget (<- JR.getStatic "WaypointEventHandlerFactory" "eventHandlerArray") l_groupId)


def m_removeAll_0 (this : JV) (jargs : Array JV) : JM JV := do
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.alen (<- JR.getStatic "WaypointEventHandlerFactory" "eventHandlerArray")) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let _ := (<- JR.call (<- JR.aget (<- JR.getStatic "WaypointEventHandlerFactory" "eventHandlerArray") l_index) "removeAllListeners_0" #[])
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WaypointEventHandlerFactory",
    javaName := "org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("eventHandlerArray", JV.null)],
    methods := #[
        ("getInstance_1", #["Group"], true, m_getInstance_1), 
        ("removeAll_0", #[], true, m_removeAll_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WaypointEventHandlerFactory


