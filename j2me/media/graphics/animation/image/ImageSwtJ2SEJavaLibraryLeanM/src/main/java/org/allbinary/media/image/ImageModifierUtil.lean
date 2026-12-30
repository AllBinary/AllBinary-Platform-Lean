-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageModifierUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "imageCopyUtil" (<- JR.callStatic "ImageCopyUtil" "getInstance_0" #[])
    JR.setField this "features" (<- JR.callStatic "Features" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageModifierUtil" "instance" (<- JR.new "ImageModifierUtil" #[])
    pure JV.null


def m_getInstanceOrCreate_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageModifierUtil" "instance")


def m_setBasicColorP_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicColor : JV := (JR.arg jargs 0)
    pure JV.null


def m_setColor_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unusedOriginalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_imageIndex : JV := (JR.asI (JR.arg jargs 2))
    let mut l_basicColor : JV := (JR.arg jargs 3)
    let mut l_newBufferedImage : JV := JV.null
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let mut l_swtImage : JV := l_image
        l_newBufferedImage := (<- JR.call l_swtImage "getImage_0" #[])
        pure ()
    else
        let mut l_swtImage : JV := l_image
        l_newBufferedImage := (<- JR.call l_swtImage "getImage_0" #[])
        pure ()
    let mut l_r : JV := (JR.asS (<- JR.getField l_basicColor "red"))
    let mut l_g : JV := (JR.asS (<- JR.getField l_basicColor "green"))
    let mut l_b : JV := (JR.asS (<- JR.getField l_basicColor "blue"))
    let mut l_width : JV := (JR.asI (<- JR.call l_image "getWidth_0" #[]))
    let mut l_height : JV := (JR.asI (<- JR.call l_image "getHeight_0" #[]))
    let mut l_imageData : JV := (<- JR.call l_newBufferedImage "getImageData_0" #[])
    if JR.truth (<- JR.eq (<- JR.getField l_imageData "depth") (JV.int 24)) then
        let mut l_rx : JV := (JR.asI (JV.int 0))
        let mut l_gx : JV := (JR.asI (JV.int 0))
        let mut l_bx : JV := (JR.asI (JV.int 0))
        let mut l_index3 : JV := (JR.asI (JV.int 0))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_width)) then break
                if true then
                    let mut l_index2 : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_index2 l_height)) then break
                        l_index3 := (JR.asI (<- JR.add ((<- JR.mul l_index2 (<- JR.getField l_imageData "bytesPerLine"))) ((<- JR.mul l_index (JV.int 4)))))
                        l_rx := (JR.asI (<- JR.shl ((<- JR.band (<- JR.aget (<- JR.getField l_imageData "data") l_index3) (JV.int (JR.wrapI 0xFF)))) (JV.int 16)))
                        l_gx := (JR.asI (<- JR.shl ((<- JR.band (<- JR.aget (<- JR.getField l_imageData "data") (<- JR.add l_index3 (JV.int 1))) (JV.int (JR.wrapI 0xFF)))) (JV.int 8)))
                        l_bx := (JR.asI ((<- JR.band (<- JR.aget (<- JR.getField l_imageData "data") (<- JR.add l_index3 (JV.int 2))) (JV.int (JR.wrapI 0xFF)))))
                        if JR.truth (<- JR.cor (<- JR.cor (<- JR.ne l_rx (JV.int 0)) (do pure (<- JR.ne l_gx (JV.int 0)))) (do pure (<- JR.ne l_bx (JV.int 0)))) then
                            JR.aset (<- JR.getField l_imageData "data") l_index3 (JR.toB l_r)
                            JR.aset (<- JR.getField l_imageData "data") (<- JR.add l_index3 (JV.int 1)) (JR.toB l_g)
                            JR.aset (<- JR.getField l_imageData "data") (<- JR.add l_index3 (JV.int 2)) (JR.toB l_b)
                            pure ()
                        l_index2 := (JR.inc l_index2)
                        pure ()
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_changeColor_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unusedOriginalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_imageIndex : JV := (JR.asI (JR.arg jargs 2))
    let mut l_basicColor : JV := (JR.arg jargs 3)
    if JR.truth (<- JR.call (<- JR.getField this "features") "isFeature_1" #[(<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")]) then
        if JR.truth (<- JR.ge (<- JR.call l_image "getType_0" #[]) (<- JR.getStatic "OpenGLESImage" "TYPE")) then
            let mut l_openGLESImage : JV := (<- JR.callStatic "SwtOpenGLESImageBridge" "getOpenGLESImage_1" #[l_image])
            JR.setField l_openGLESImage "imageProcessor" (<- JR.callStatic "ModifierOpenGLESImageProcessor" "getInstance_0" #[])
            JR.setField (<- JR.getField l_openGLESImage "openGLESImageProperties") "redf" (JR.asF (<- JR.call l_basicColor "getRedComponent_0" #[]))
            JR.setField (<- JR.getField l_openGLESImage "openGLESImageProperties") "greenf" (JR.asF (<- JR.call l_basicColor "getGreenComponent_0" #[]))
            JR.setField (<- JR.getField l_openGLESImage "openGLESImageProperties") "bluef" (JR.asF (<- JR.call l_basicColor "getBlueComponent_0" #[]))
            return JV.null
        pure ()
    let mut l_newBufferedImage : JV := JV.null
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let mut l_swtImage : JV := l_image
        l_newBufferedImage := (<- JR.call l_swtImage "getImage_0" #[])
        pure ()
    else
        let mut l_swtImage : JV := l_image
        l_newBufferedImage := (<- JR.call l_swtImage "getImage_0" #[])
        pure ()
    let mut l_MAX : JV := (JR.asF (JV.float 255.0))
    let mut l_r : JV := (JR.asF (<- JR.div ((JR.toF (<- JR.getField l_basicColor "red"))) l_MAX))
    let mut l_g : JV := (JR.asF (<- JR.div ((JR.toF (<- JR.getField l_basicColor "green"))) l_MAX))
    let mut l_b : JV := (JR.asF (<- JR.div ((JR.toF (<- JR.getField l_basicColor "blue"))) l_MAX))
    let mut l_rx : JV := (JR.asI (JV.int 0))
    let mut l_gx : JV := (JR.asI (JV.int 0))
    let mut l_bx : JV := (JR.asI (JV.int 0))
    let mut l_imageData : JV := (<- JR.call l_newBufferedImage "getImageData_0" #[])
    if JR.truth (<- JR.eq (<- JR.getField l_imageData "depth") (JV.int 24)) then
        let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField l_imageData "data")))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_rx := (JR.asI (<- JR.shl ((<- JR.band (<- JR.aget (<- JR.getField l_imageData "data") l_index) (JV.int (JR.wrapI 0xFF)))) (JV.int 16)))
                l_gx := (JR.asI (<- JR.shl ((<- JR.band (<- JR.aget (<- JR.getField l_imageData "data") (<- JR.add l_index (JV.int 1))) (JV.int (JR.wrapI 0xFF)))) (JV.int 8)))
                l_bx := (JR.asI ((<- JR.band (<- JR.aget (<- JR.getField l_imageData "data") (<- JR.add l_index (JV.int 2))) (JV.int (JR.wrapI 0xFF)))))
                l_rx := (JR.asI (JR.toI (<- JR.mul l_rx l_r)))
                l_gx := (JR.asI (JR.toI (<- JR.mul l_gx l_g)))
                l_bx := (JR.asI (JR.toI (<- JR.mul l_bx l_b)))
                JR.aset (<- JR.getField l_imageData "data") l_index (JR.toB l_rx)
                JR.aset (<- JR.getField l_imageData "data") (<- JR.add l_index (JV.int 1)) (JR.toB l_gx)
                JR.aset (<- JR.getField l_imageData "data") (<- JR.add l_index (JV.int 2)) (JR.toB l_bx)
                l_index := (JR.castLike l_index (<- JR.add l_index (JV.int 4)))
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_setAlpha_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unusedOriginalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_imageIndex : JV := (JR.asI (JR.arg jargs 2))
    let mut l_alphaInt : JV := (JR.asI (JR.arg jargs 3))
    if JR.truth (<- JR.call (<- JR.getField this "features") "isFeature_1" #[(<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")]) then
        if JR.truth (<- JR.ge (<- JR.call l_image "getType_0" #[]) (<- JR.getStatic "OpenGLESImage" "TYPE")) then
            let mut l_openGLESImage : JV := (<- JR.callStatic "SwtOpenGLESImageBridge" "getOpenGLESImage_1" #[l_image])
            JR.setField l_openGLESImage "imageProcessor" (<- JR.callStatic "ModifierOpenGLESImageProcessor" "getInstance_0" #[])
            JR.setField (<- JR.getField l_openGLESImage "openGLESImageProperties") "alphaf" (JR.asF (<- JR.div ((JR.toF l_alphaInt)) (JV.float 255.0)))
            return JV.null
        pure ()
    let _ := (<- JR.call this "setAlphaSWT_2" #[l_image, l_alphaInt])
    pure JV.null


def m_setAlphaSWT_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_alphaInt : JV := (JR.asI (JR.arg jargs 1))
    let mut l_alpha : JV := (JR.asB (JR.toB l_alphaInt))
    let mut l_newBufferedImage : JV := JV.null
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let mut l_swtImage : JV := l_image
        l_newBufferedImage := (<- JR.call l_swtImage "getImage_0" #[])
        pure ()
    else
        let mut l_swtImage : JV := l_image
        l_newBufferedImage := (<- JR.call l_swtImage "getImage_0" #[])
        pure ()
    JR.setField (<- JR.call l_newBufferedImage "getImageData_0" #[]) "alpha" l_alpha
    pure JV.null


def m_getImageArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImageArray : JV := (JR.arg jargs 0)
    try
        let mut l_newImageArray : JV := (<- JR.newArray "L" 1 #[(<- JR.alen l_originalImageArray)])
        let mut l_size : JV := (JR.asI (<- JR.alen l_newImageArray))
        let mut l_originalImage : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_originalImage := (<- JR.aget l_originalImageArray l_index)
                let mut l_image : JV := (<- JR.call (<- JR.getField this "imageCopyUtil") "createImage_1" #[l_originalImage])
                JR.aset l_newImageArray l_index l_image
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_newImageArray
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "getImageArray"), l_e])
            return l_originalImageArray
        else
            throw jex0
    pure JV.null


def m_handleImage_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageArray : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_image : JV := (JR.arg jargs 2)
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageModifierUtil",
    javaName := "org.allbinary.media.image.ImageModifierUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("imageCopyUtil", JV.null), ("features", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstanceOrCreate_0", #[], true, m_getInstanceOrCreate_0), 
        ("setBasicColorP_1", #["BasicColor"], false, m_setBasicColorP_1), 
        ("setColor_4", #["J_javax_microedition_lcdui_Image", "J_javax_microedition_lcdui_Image", "int", "BasicColor"], false, m_setColor_4), 
        ("changeColor_4", #["J_javax_microedition_lcdui_Image", "J_javax_microedition_lcdui_Image", "int", "BasicColor"], false, m_changeColor_4), 
        ("setAlpha_4", #["J_javax_microedition_lcdui_Image", "J_javax_microedition_lcdui_Image", "int", "int"], false, m_setAlpha_4), 
        ("setAlphaSWT_2", #["J_javax_microedition_lcdui_Image", "int"], false, m_setAlphaSWT_2), 
        ("getImageArray_1", #["ImageArr"], false, m_getImageArray_1), 
        ("handleImage_3", #["ImageArr", "int", "J_javax_microedition_lcdui_Image"], false, m_handleImage_3), 
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageModifierUtil


