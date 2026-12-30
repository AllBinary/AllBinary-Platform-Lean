-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ScaleProcessor

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "imageScaleUtil" (<- JR.callStatic "ImageScaleUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ScaleProcessor" "instanceC" (<- JR.new "ScaleProcessor" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ScaleProcessor" "instanceC")


def m_update_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_originalImageArray : JV := (JR.arg jargs 1)
    let mut l_ximageToShowArray : JV := (JR.arg jargs 2)
    let mut l_unused : JV := (JR.asI (JR.arg jargs 3))
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 4))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 5))
    let mut l_maxScaleX : JV := (JR.asF (JR.arg jargs 6))
    let mut l_maxScaleY : JV := (JR.asF (JR.arg jargs 7))
    try
        let _ := (<- JR.call (<- JR.getField this "imageScaleUtil") "scale2_8" #[l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "UPDATE"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ScaleBaseProcessor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ScaleProcessor",
    javaName := "org.allbinary.animation.image.ScaleProcessor",
    super := "ScaleBaseProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("imageScaleUtil", JV.null)],
    statics := #[("instanceC", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("update_8", #["J_javax_microedition_lcdui_Image", "ImageArr", "ImageArr", "int", "float", "float", "float", "float"], false, m_update_8), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ScaleProcessor


