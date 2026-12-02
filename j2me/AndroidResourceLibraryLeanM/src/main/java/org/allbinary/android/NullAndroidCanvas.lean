-- Generated Code Do Not Modify
-- package org.allbinary.android
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NullAndroidCanvas

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NullAndroidCanvas" "NULL_CANVAS" (<- JR.new "Canvas" #[])
    JR.setStatic "NullAndroidCanvas" "NULL_MEDIA_PLAYER" (<- JR.new "MediaPlayer" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NullAndroidCanvas",
    javaName := "org.allbinary.android.NullAndroidCanvas",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_CANVAS", JV.null), ("NULL_MEDIA_PLAYER", JV.null)],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NullAndroidCanvas


