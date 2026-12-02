-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageJ2MEScaleUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageJ2MEScaleUtil" "instance" (<- JR.new "ImageJ2MEScaleUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageJ2MEScaleUtil" "instance")


def m_scaleArray_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_images : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_images))) then break
            let mut l_image : JV := (<- JR.aget l_images l_index)
            JR.aset l_images l_index (<- JR.call (<- JR.callStatic "ImageScaleUtil" "getInstance_0" #[]) "createImage2_7" #[(<- JR.callStatic "GameFeatureImageCacheFactory" "getInstance_0" #[]), l_image, (<- JR.div (JR.toF l_width) (JV.float 2.0)), (JR.toF (<- JR.call l_image "getWidth_0" #[])), (JR.toF l_height), (JR.toF (<- JR.call l_image "getHeight_0" #[])), (JV.bool false)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_images


def m_scale_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    return (<- JR.call (<- JR.callStatic "ImageScaleUtil" "getInstance_0" #[]) "createImage2_7" #[(<- JR.callStatic "GameFeatureImageCacheFactory" "getInstance_0" #[]), l_image, (JR.toF l_width), (JR.toF (<- JR.call l_image "getWidth_0" #[])), (JR.toF l_height), (JR.toF (<- JR.call l_image "getHeight_0" #[])), (JV.bool false)])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageJ2MEScaleUtil",
    javaName := "org.allbinary.media.image.ImageJ2MEScaleUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("scaleArray_3", #["ImageArr", "int", "int"], false, m_scaleArray_3), 
        ("scale_3", #["Image", "int", "int"], false, m_scale_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageJ2MEScaleUtil


