-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageRotationUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "matrix" (<- JR.new "Matrix" #[])
    JR.setField this "anchor" (JR.asI (<- JR.getStatic "Anchor" "TOP_LEFT"))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageRotationUtil" "instance" (<- JR.new "ImageRotationUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageRotationUtil" "instance")


def m_createRotatedImage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_rotationInDegrees : JV := (JR.asI (JR.arg jargs 1))
    let mut l_image : JV := (<- JR.call (<- JR.callStatic "ImageCreationUtil" "getInstance_0" #[]) "createImageWH_2" #[(<- JR.call l_originalImage "getWidth_0" #[]), (<- JR.call l_originalImage "getHeight_0" #[])])
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let mut l_bitmap : JV := (<- JR.call (l_image) "getBitmap_0" #[])
        let mut l_width : JV := (JR.asI (<- JR.call l_bitmap "getWidth_0" #[]))
        let mut l_height : JV := (JR.asI (<- JR.call l_bitmap "getHeight_0" #[]))
        let _ := (<- JR.call (<- JR.getField this "matrix") "setRotate_3" #[(JR.toF l_rotationInDegrees), (JR.toF ((<- JR.shr l_width (JV.int 1)))), (JR.toF ((<- JR.shr l_height (JV.int 1))))])
        let mut l_canvas : JV := (<- JR.call (l_image) "getCanvas_0" #[])
        let _ := (<- JR.call l_canvas "concat_1" #[(<- JR.getField this "matrix")])
        let _ := (<- JR.call (<- JR.call l_image "getGraphics_0" #[]) "drawImage_4" #[l_originalImage, (JV.int 0), (JV.int 0), (<- JR.getField this "anchor")])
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
    fields := #[("matrix", JV.null), ("anchor", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("createRotatedImage_2", #["Image", "int"], false, m_createRotatedImage_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageRotationUtil


