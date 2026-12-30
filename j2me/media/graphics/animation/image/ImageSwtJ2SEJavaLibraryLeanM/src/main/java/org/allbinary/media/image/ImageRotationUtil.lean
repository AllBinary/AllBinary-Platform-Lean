-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageRotationUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "imageSwtRotationUtil" (<- JR.callStatic "ImageSwtRotationUtil" "getInstance_0" #[])
    JR.setField this "features" (<- JR.callStatic "Features" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageRotationUtil" "instance" (<- JR.new "ImageRotationUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageRotationUtil" "instance")


def m_rotateImage_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_totalAngle : JV := (JR.asI (JR.arg jargs 2))
    let mut l_originalImage2 : JV := l_originalImage
    if JR.truth (<- JR.call (<- JR.getField this "features") "isFeature_1" #[(<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")]) then
        if JR.truth (<- JR.ge (<- JR.call l_image "getType_0" #[]) (<- JR.getStatic "OpenGLESImage" "TYPE")) then
            let mut l_openGLESImage : JV := (<- JR.callStatic "SwtOpenGLESImageBridge" "getOpenGLESImage_1" #[l_image])
            JR.setField (<- JR.getField l_openGLESImage "openGLESImageProperties") "angle" (JR.asI l_totalAngle)
            return JV.null
        else
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "OpenGL but image is: ") l_image) (JV.str " type: ")) (<- JR.call l_image "getType_0" #[])), this, (JV.str "rotateImage")])
            pure ()
        pure ()
    let mut l_originalSwtImage : JV := ((<- JR.call l_originalImage2 "getImage_0" #[]))
    let mut l_gc : JV := JV.null
    let mut l_copySwtImage : JV := JV.null
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let mut l_swtImage : JV := l_image
        l_copySwtImage := (<- JR.call l_swtImage "getImage_0" #[])
        l_gc := (<- JR.call l_swtImage "getGc_0" #[])
        let _ := (<- JR.call (<- JR.getField this "imageSwtRotationUtil") "rotateImage_4" #[l_originalSwtImage, l_copySwtImage, l_gc, l_totalAngle])
        pure ()
    else
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "No rotation for: ") (<- JR.call l_image "toString_0" #[])), this, (JV.str "rotateImage")])
        pure ()
    pure JV.null


def m_createRotatedImage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_rotationInDegrees : JV := (JR.asI (JR.arg jargs 1))
    return l_originalImage


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageRotationUtil",
    javaName := "org.allbinary.media.image.ImageRotationUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageSwtRotationUtil", JV.null), ("features", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("rotateImage_3", #["J_javax_microedition_lcdui_Image", "J_javax_microedition_lcdui_Image", "int"], false, m_rotateImage_3), 
        ("createRotatedImage_2", #["J_javax_microedition_lcdui_Image", "int"], false, m_createRotatedImage_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageRotationUtil


