-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSGameStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "DRAG_TO_SPOT" (JV.str "Please Drag")
    JR.setField this "NOT_YOURS" (JV.str "Not Yours")
    JR.setField this "NEW_UNIT" (JV.str "New Unit")
    JR.setField this "NEW_WAYPOINT" (JV.str "New Waypoint")
    JR.setField this "BUILDING" (JV.str "Building")
    JR.setField this "UPGRADE" (JV.str "Upgrading")
    JR.setField this "DOWNGRADE" (JV.str "Downgrading")
    JR.setField this "NO_MONEY" (JV.str "Not Enough Money")
    JR.setField this "SPOT_TAKEN" (JV.str "Spot Taken")
    JR.setField this "BUILDING_COLLISION" (JV.str "Building Collision")
    JR.setField this "STRUCTURE_TO_CLOSE" (JV.str "Building To Close")
    JR.setField this "MAP_EDGE" (JV.str "Map Edge")
    JR.setField this "ROAD_COLLISION" (JV.str "Road Collision")
    JR.setField this "SELECT_BUILD_SPOT" (JV.str "Select Build Spot")
    JR.setField this "BUILD_ON_PATH" (JV.str "Not On Path")
    JR.setField this "DRAGGABLE" (JV.str "Draggable")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RTSGameStrings" "instance" (<- JR.new "RTSGameStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "RTSGameStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RTSGameStrings",
    javaName := "org.allbinary.game.layer.RTSGameStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("DRAG_TO_SPOT", JV.null), ("NOT_YOURS", JV.null), ("NEW_UNIT", JV.null), ("NEW_WAYPOINT", JV.null), ("BUILDING", JV.null), ("UPGRADE", JV.null), ("DOWNGRADE", JV.null), ("NO_MONEY", JV.null), ("SPOT_TAKEN", JV.null), ("BUILDING_COLLISION", JV.null), ("STRUCTURE_TO_CLOSE", JV.null), ("MAP_EDGE", JV.null), ("ROAD_COLLISION", JV.null), ("SELECT_BUILD_SPOT", JV.null), ("BUILD_ON_PATH", JV.null), ("DRAGGABLE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSGameStrings


