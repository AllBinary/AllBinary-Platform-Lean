-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.media
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MediaTypeData

def jfields (this : JV) : JM JV := do
    JR.setField this "RESIZABLE_MEDIA" (JV.str "RESIZABLE_MEDIA")
    JR.setField this "NOT_RESIZABLE_MEDIA" (JV.str "NOT_RESIZABLE_MEDIA")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "MediaTypeData" "instance" (<- JR.new "MediaTypeData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "MediaTypeData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MediaTypeData",
    javaName := "org.allbinary.logic.visual.media.MediaTypeData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("RESIZABLE_MEDIA", JV.null), ("NOT_RESIZABLE_MEDIA", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MediaTypeData


