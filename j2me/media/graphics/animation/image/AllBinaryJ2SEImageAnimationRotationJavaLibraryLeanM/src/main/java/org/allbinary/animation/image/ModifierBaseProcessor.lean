-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ModifierBaseProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ModifierBaseProcessor" "instance" (<- JR.new "ModifierBaseProcessor" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ModifierBaseProcessor" "instance")


def m_updateColor_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageModifierUtil : JV := (JR.arg jargs 0)
    let mut l_originalImage : JV := (JR.arg jargs 1)
    let mut l_imageToShow : JV := (JR.arg jargs 2)
    let mut l_index : JV := (JR.asI (JR.arg jargs 3))
    let mut l_basicColor : JV := (JR.arg jargs 4)
    pure JV.null


def m_updateAlpha_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageModifierUtil : JV := (JR.arg jargs 0)
    let mut l_originalImage : JV := (JR.arg jargs 1)
    let mut l_imageToShow : JV := (JR.arg jargs 2)
    let mut l_index : JV := (JR.asI (JR.arg jargs 3))
    let mut l_alpha : JV := (JR.asI (JR.arg jargs 4))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ModifierBaseProcessor",
    javaName := "org.allbinary.animation.image.ModifierBaseProcessor",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("updateColor_5", #["ImageModifierUtil", "J_javax_microedition_lcdui_Image", "J_javax_microedition_lcdui_Image", "int", "BasicColor"], false, m_updateColor_5), 
        ("updateAlpha_5", #["ImageModifierUtil", "J_javax_microedition_lcdui_Image", "J_javax_microedition_lcdui_Image", "int", "int"], false, m_updateAlpha_5), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ModifierBaseProcessor


