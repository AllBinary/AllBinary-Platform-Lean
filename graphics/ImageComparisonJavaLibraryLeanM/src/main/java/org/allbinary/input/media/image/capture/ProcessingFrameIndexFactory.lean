-- Generated Code Do Not Modify
-- package org.allbinary.input.media.image.capture
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ProcessingFrameIndexFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_next_0 (this : JV) (jargs : Array JV) : JM JV := do
    let jtemp1 : JV := (<- JR.getStatic "ProcessingFrameIndexFactory" "currentFrame")
    JR.setStatic "ProcessingFrameIndexFactory" "currentFrame" (JR.inc jtemp1)
    return (JR.asJ jtemp1)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ProcessingFrameIndexFactory",
    javaName := "org.allbinary.input.media.image.capture.ProcessingFrameIndexFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("currentFrame", (JR.asJ (JV.long 0)))],
    methods := #[
        ("next_0", #[], true, m_next_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ProcessingFrameIndexFactory


