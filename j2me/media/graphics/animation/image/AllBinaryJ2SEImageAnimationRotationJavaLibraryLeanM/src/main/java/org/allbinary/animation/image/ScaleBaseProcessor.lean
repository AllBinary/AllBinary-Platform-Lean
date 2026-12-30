-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ScaleBaseProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ScaleBaseProcessor" "instance" (<- JR.new "ScaleBaseProcessor" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ScaleBaseProcessor" "instance")


def m_update_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_originalImageArray : JV := (JR.arg jargs 1)
    let mut l_imageToShowArray : JV := (JR.arg jargs 2)
    let mut l_index : JV := (JR.asI (JR.arg jargs 3))
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 4))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 5))
    let mut l_maxScaleX : JV := (JR.asF (JR.arg jargs 6))
    let mut l_maxScaleY : JV := (JR.asF (JR.arg jargs 7))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ScaleBaseProcessor",
    javaName := "org.allbinary.animation.image.ScaleBaseProcessor",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("update_8", #["J_javax_microedition_lcdui_Image", "ImageArr", "ImageArr", "int", "float", "float", "float", "float"], false, m_update_8), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ScaleBaseProcessor


