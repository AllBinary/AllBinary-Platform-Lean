-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.topview
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicTopViewGeographicMapStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "DEFAULT" (JV.str "Default")
    JR.setField this "OTHER" (JV.str "Other")
    JR.setField this "WALL" (JV.str "Wall")
    JR.setField this "OFF_MAP" (JV.str "OffMap")
    JR.setField this "FLOOR" (JV.str "Floor")
    JR.setField this "DOOR" (JV.str "Door")
    JR.setField this "STAIRS_UP" (JV.str "StairsUp")
    JR.setField this "STAIRS_DOWN" (JV.str "StairsDown")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BasicTopViewGeographicMapStrings" "instance" (<- JR.new "BasicTopViewGeographicMapStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "BasicTopViewGeographicMapStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicTopViewGeographicMapStrings",
    javaName := "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("DEFAULT", JV.null), ("OTHER", JV.null), ("WALL", JV.null), ("OFF_MAP", JV.null), ("FLOOR", JV.null), ("DOOR", JV.null), ("STAIRS_UP", JV.null), ("STAIRS_DOWN", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicTopViewGeographicMapStrings


