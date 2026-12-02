-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AlphaProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AlphaProcessor" "instanceC" (<- JR.new "AlphaProcessor" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AlphaProcessor" "instanceC")


def m_setAlpha_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageModifierUtil : JV := (JR.arg jargs 0)
    let mut l_originalImage : JV := (JR.arg jargs 1)
    let mut l_imageToShow : JV := (JR.arg jargs 2)
    let mut l_alpha : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call l_imageModifierUtil "setAlpha3_2" #[l_imageToShow, l_alpha])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AlphaBaseProcessor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AlphaProcessor",
    javaName := "org.allbinary.animation.image.AlphaProcessor",
    super := "AlphaBaseProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instanceC", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("setAlpha_4", #["ImageModifierUtil", "Image", "Image", "int"], false, m_setAlpha_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AlphaProcessor


