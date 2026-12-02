-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageRotationUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageRotationUtil" "instance" (<- JR.new "ImageRotationUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageRotationUtil" "instance")


def m_createRotatedImage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_rotationInDegrees : JV := (JR.asI (JR.arg jargs 1))
    let mut l_image : JV := (<- JR.call (<- JR.callStatic "ImageCreationUtil" "getInstance_0" #[]) "getInstance_2" #[(<- JR.call l_originalImage "getWidth_0" #[]), (<- JR.call l_originalImage "getHeight_0" #[])])
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let mut l_originalPlayNImage : JV := JV.null
        if JR.truth (<- JR.call l_originalImage "isMutable_0" #[]) then
            let mut l_originalHTMLImage : JV := l_originalImage
            l_originalPlayNImage := (<- JR.call l_originalHTMLImage "getImage_0" #[])
            pure ()
        else
            let mut l_originalHTMLImage : JV := l_originalImage
            l_originalPlayNImage := (<- JR.call l_originalHTMLImage "getImage_0" #[])
            pure ()
        let mut l_htmlImage : JV := l_image
        let mut l_canvasImage : JV := (<- JR.call l_htmlImage "getImage_0" #[])
        let mut l_canvasSurface : JV := (<- JR.call l_htmlImage "getCanvasSurface_1" #[l_canvasImage])
        let _ := (<- JR.call l_canvasSurface "translate_2" #[(<- JR.div (<- JR.call l_originalPlayNImage "width_0" #[]) (JV.int 2)), (<- JR.div (<- JR.call l_originalPlayNImage "height_0" #[]) (JV.int 2))])
        let _ := (<- JR.call l_canvasSurface "rotate_1" #[(JR.toF (<- JR.callStatic "Math" "toRadians_1" #[l_rotationInDegrees]))])
        let _ := (<- JR.call l_canvasSurface "drawImage_3" #[l_originalPlayNImage, (<- JR.div (JR.neg (<- JR.call l_originalPlayNImage "width_0" #[])) (JV.int 2)), (<- JR.div (JR.neg (<- JR.call l_originalPlayNImage "height_0" #[])) (JV.int 2))])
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
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("createRotatedImage_2", #["Image", "int"], false, m_createRotatedImage_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageRotationUtil


