-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "PNG" (JV.str "PNG")
    JR.setField this "PNG_EXTENSION" (JV.str ".png")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageStrings" "instance" (<- JR.new "ImageStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageStrings",
    javaName := "org.allbinary.media.image.ImageStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("PNG", JV.null), ("PNG_EXTENSION", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageStrings


