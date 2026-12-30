-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_J_org_allbinary_media_graphics_geography_map_PathData

def jfields (this : JV) : JM JV := do
    JR.setField this "OFFSET" (JR.asI (JV.int 400))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "J_org_allbinary_media_graphics_geography_map_PathData" "instance" (<- JR.new "J_org_allbinary_media_graphics_geography_map_PathData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "J_org_allbinary_media_graphics_geography_map_PathData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "J_org_allbinary_media_graphics_geography_map_PathData",
    javaName := "org.allbinary.media.graphics.geography.map.PathData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("OFFSET", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_J_org_allbinary_media_graphics_geography_map_PathData


