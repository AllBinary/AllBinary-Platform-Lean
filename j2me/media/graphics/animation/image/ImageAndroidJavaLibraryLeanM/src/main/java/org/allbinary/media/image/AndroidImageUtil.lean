-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidImageUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AndroidImageUtil" "instance" (<- JR.new "AndroidImageUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AndroidImageUtil" "instance")


def m_paintBitmap_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bitmap : JV := (JR.arg jargs 0)
    let mut l_originalBitmap : JV := (JR.arg jargs 1)
    let mut l_paint : JV := (JR.arg jargs 2)
    let _ := (<- JR.call l_bitmap "eraseColor_1" #[(<- JR.getStatic "Color" "TRANSPARENT")])
    let mut l_canvas : JV := (<- JR.new "Canvas" #[])
    let _ := (<- JR.call l_canvas "setBitmap_1" #[l_bitmap])
    let _ := (<- JR.call l_canvas "drawBitmap_4" #[l_originalBitmap, (JV.float 0.0), (JV.float 0.0), l_paint])
    pure JV.null


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_originalImage : JV := (JR.arg jargs 1)
    let mut l_paint : JV := (JR.arg jargs 2)
    let mut l_androidImage : JV := l_image
    let _ := (<- JR.call (<- JR.call l_androidImage "getBitmap_0" #[]) "eraseColor_1" #[(<- JR.getStatic "Color" "TRANSPARENT")])
    let mut l_canvas : JV := (<- JR.call l_androidImage "getCanvas_0" #[])
    let mut l_originalAndroidImage : JV := l_originalImage
    let _ := (<- JR.call l_canvas "drawBitmap_4" #[(<- JR.call l_originalAndroidImage "getBitmap_0" #[]), (JV.float 0.0), (JV.float 0.0), l_paint])
    pure JV.null


def m_rotate_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_originalImage : JV := (JR.arg jargs 1)
    let mut l_matrix : JV := (JR.arg jargs 2)
    let mut l_paint : JV := (JR.arg jargs 3)
    let mut l_androidImage : JV := l_image
    let _ := (<- JR.call (<- JR.call l_androidImage "getBitmap_0" #[]) "eraseColor_1" #[(<- JR.getStatic "Color" "TRANSPARENT")])
    let mut l_canvas : JV := (<- JR.call l_androidImage "getCanvas_0" #[])
    let _ := (<- JR.call l_canvas "concat_1" #[l_matrix])
    let mut l_originalAndroidImage : JV := l_originalImage
    let _ := (<- JR.call l_canvas "drawBitmap_4" #[(<- JR.call l_originalAndroidImage "getBitmap_0" #[]), (JV.float 0.0), (JV.float 0.0), l_paint])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AndroidImageUtil",
    javaName := "org.allbinary.media.image.AndroidImageUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("paintBitmap_3", #["Bitmap", "Bitmap", "Paint"], false, m_paintBitmap_3), 
        ("paint_3", #["Image", "Image", "Paint"], false, m_paint_3), 
        ("rotate_4", #["Image", "Image", "Matrix", "Paint"], false, m_rotate_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidImageUtil


