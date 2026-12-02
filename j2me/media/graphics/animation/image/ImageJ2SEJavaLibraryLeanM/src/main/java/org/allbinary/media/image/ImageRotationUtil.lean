-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageRotationUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "imageJ2SERotationUtil" (<- JR.callStatic "ImageJ2SERotationUtil" "getInstance_0" #[])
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
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let mut l_j2seImage : JV := l_image
        let mut l_newBufferedImage : JV := (<- JR.call l_j2seImage "getImage_0" #[])
        let mut l_originalAwtImage : JV := JV.null
        if JR.truth (<- JR.call l_originalImage "isMutable_0" #[]) then
            let mut l_originalJ2SEImage : JV := l_originalImage
            l_originalAwtImage := (<- JR.call l_originalJ2SEImage "getImage_0" #[])
            pure ()
        else
            let mut l_originalJ2SEImage : JV := l_originalImage
            l_originalAwtImage := (<- JR.call l_originalJ2SEImage "getImage_0" #[])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "imageJ2SERotationUtil") "rotateImage_3" #[l_originalAwtImage, l_newBufferedImage, l_totalAngle])
        pure ()
    else
        let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(JV.str "Not Mutable"), this, (JV.str "getRotatedImage"), (<- JR.new "Exception" #[])])
        pure ()
    pure JV.null


def m_createRotatedImage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_rotationInDegrees : JV := (JR.asI (JR.arg jargs 1))
    let mut l_image : JV := (<- JR.call (<- JR.callStatic "ImageCreationUtil" "getInstance_0" #[]) "createImageWH_2" #[(<- JR.call l_originalImage "getWidth_0" #[]), (<- JR.call l_originalImage "getHeight_0" #[])])
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let mut l_originalAwtImage : JV := JV.null
        if JR.truth (<- JR.call l_originalImage "isMutable_0" #[]) then
            let mut l_originalJ2SEImage : JV := l_originalImage
            l_originalAwtImage := (<- JR.call l_originalJ2SEImage "getImage_0" #[])
            pure ()
        else
            let mut l_originalJ2SEImage : JV := l_originalImage
            l_originalAwtImage := (<- JR.call l_originalJ2SEImage "getImage_0" #[])
            pure ()
        let mut l_j2seImage : JV := l_image
        let mut l_newBufferedImage : JV := (<- JR.call l_j2seImage "getImage_0" #[])
        let mut l_bufferedImage : JV := (<- JR.call (<- JR.getField this "imageJ2SERotationUtil") "createRotatedImage_3" #[l_originalAwtImage, l_newBufferedImage, l_rotationInDegrees])
        return l_image
    else
        throw (<- JR.new "Exception" #[(JV.str "Not Mutable")])
    pure JV.null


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
    fields := #[("imageJ2SERotationUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("rotateImage_3", #["Image", "Image", "int"], false, m_rotateImage_3), 
        ("createRotatedImage_2", #["Image", "int"], false, m_createRotatedImage_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageRotationUtil


