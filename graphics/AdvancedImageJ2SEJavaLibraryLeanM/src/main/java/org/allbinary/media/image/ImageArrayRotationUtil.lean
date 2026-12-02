-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageArrayRotationUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "TOTAL_ANGLE" (JV.str "totalAngle: ")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageArrayRotationUtil" "instance" (<- JR.new "ImageArrayRotationUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageArrayRotationUtil" "instance")


def m_process_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageProcessorInput : JV := (JR.arg jargs 0)
    let mut l_input : JV := (JR.arg jargs 1)
    let mut l_visitor : JV := (JR.arg jargs 2)
    let mut l_totalAngle : JV := JV.null
    if JR.truth (<- JR.eq l_input (<- JR.getField (<- JR.getField this "commonStrings") "UP")) then
        l_totalAngle := (<- JR.callStatic "Integer" "valueOf_1" #[(JV.int (-90))])
        pure ()
    else
        if JR.truth (<- JR.eq l_input (<- JR.getField (<- JR.getField this "commonStrings") "DOWN")) then
            l_totalAngle := (<- JR.callStatic "Integer" "valueOf_1" #[(JV.int 90)])
            pure ()
        else
            l_totalAngle := (<- JR.callStatic "Integer" "valueOf_1" #[l_input])
            pure ()
    let mut l_generatedBufferedImage : JV := JV.null
    let mut l_bufferedImageArray : JV := (<- JR.call l_imageProcessorInput "getBufferedImageArray_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_bufferedImageArray))) then break
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "TOTAL_ANGLE") l_totalAngle), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
            l_generatedBufferedImage := (<- JR.call (<- JR.callStatic "ImageJ2SERotationUtil" "getInstance_0" #[]) "getRotatedImage_2" #[(<- JR.aget l_bufferedImageArray l_index), (<- JR.call l_totalAngle "intValue_0" #[])])
            let _ := (<- JR.call l_visitor "visit_3" #[l_generatedBufferedImage, l_input, l_index])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageArrayRotationUtil",
    javaName := "org.allbinary.media.image.ImageArrayRotationUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("TOTAL_ANGLE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_3", #["ImageProcessorInput", "String", "ImageProcessedVisitor"], false, m_process_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageArrayRotationUtil


