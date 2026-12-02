-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageJ2SEUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "TRANSPARENT_COLOR" (<- JR.new "Color" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageJ2SEUtil" "instance" (<- JR.new "ImageJ2SEUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageJ2SEUtil" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageJ2SEUtil",
    javaName := "org.allbinary.media.image.ImageJ2SEUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("TRANSPARENT_COLOR", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageJ2SEUtil


