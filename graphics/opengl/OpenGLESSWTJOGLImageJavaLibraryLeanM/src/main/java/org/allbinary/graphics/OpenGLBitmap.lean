-- Generated Code Do Not Modify
-- package org.allbinary.graphics
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLBitmap

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "image")


def m_getDepth_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getField this "image") "isMutable_0" #[]) then
        let mut l_mutableImage : JV := (<- JR.getField this "image")
        return (JR.asI (<- JR.call l_mutableImage "getDepth_0" #[]))
    else
        let mut l_immutableImage : JV := (<- JR.getField this "image")
        return (JR.asI (<- JR.call l_immutableImage "getDepth_0" #[]))
    pure JV.null


def m_getPixels_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pixels : JV := (JR.arg jargs 0)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 1))
    let mut l_stride : JV := (JR.asI (JR.arg jargs 2))
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    let mut l_width : JV := (JR.asI (JR.arg jargs 5))
    let mut l_height : JV := (JR.asI (JR.arg jargs 6))
    if JR.truth (<- JR.call (<- JR.getField this "image") "isMutable_0" #[]) then
        let mut l_mutableImage : JV := (<- JR.getField this "image")
        let _ := (<- JR.call l_mutableImage "getRGB_7" #[l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height])
        pure ()
    else
        let mut l_immutableImage : JV := (<- JR.getField this "image")
        let _ := (<- JR.call l_immutableImage "getRGB_7" #[l_pixels, l_offset, l_stride, l_x, l_y, l_width, l_height])
        pure ()
    pure JV.null


def m_setPixels_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pixels : JV := (JR.arg jargs 0)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 1))
    let mut l_stride : JV := (JR.asI (JR.arg jargs 2))
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    let mut l_width : JV := (JR.asI (JR.arg jargs 5))
    let mut l_height : JV := (JR.asI (JR.arg jargs 6))
    let _ := (<- JR.call (<- JR.getField this "image") "setRGB2_7" #[l_pixels, l_offset, l_height, l_x, l_y, l_width, l_height])
    pure JV.null


def m_getWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "image") "getWidth_0" #[]))


def m_getHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "image") "getHeight_0" #[]))


def m_recycle_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.callStatic "DisposalUtil" "getInstance_0" #[]) "disposeImage_1" #[(<- JR.getField this "image")])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bitmap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "PlatformBitmapBase" this #[]
    let _ <- jfields this
    JR.setField this "image" l_bitmap
    pure this

initialize JR.registerClass {
    name := "OpenGLBitmap",
    javaName := "org.allbinary.graphics.OpenGLBitmap",
    super := "PlatformBitmapBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("image", JV.null)],
    statics := #[],
    methods := #[
        ("getImage_0", #[], false, m_getImage_0), 
        ("getDepth_0", #[], false, m_getDepth_0), 
        ("getPixels_7", #["intArr", "int", "int", "int", "int", "int", "int"], false, m_getPixels_7), 
        ("setPixels_7", #["intArr", "int", "int", "int", "int", "int", "int"], false, m_setPixels_7), 
        ("getWidth_0", #[], false, m_getWidth_0), 
        ("getHeight_0", #[], false, m_getHeight_0), 
        ("recycle_0", #[], false, m_recycle_0), 
        ("jinit_1", #["Any"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLBitmap


