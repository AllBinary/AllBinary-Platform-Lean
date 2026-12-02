-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "IIOIMAGE_POOL_NAME" (JV.str "IIOIMAGE_POOL_NAME")
    JR.setField this "CREATE_BUFFERED_IMAGE" (JV.str "createBufferedImage")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageUtil" "instance" (<- JR.new "ImageUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageUtil" "instance")


def m_getDefaultConfiguration_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ge : JV := (<- JR.callStatic "GraphicsEnvironment" "getLocalGraphicsEnvironment_0" #[])
    let mut l_gd : JV := (<- JR.call l_ge "getDefaultScreenDevice_0" #[])
    return (<- JR.call l_gd "getDefaultConfiguration_0" #[])


def m_create_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_graphicsConfiguration : JV := (<- JR.call this "getDefaultConfiguration_0" #[])
    return (<- JR.call l_graphicsConfiguration "createCompatibleImage_3" #[l_width, l_height, (<- JR.getStatic "Transparency" "TRANSLUCENT")])


def m_createBufferedImageForResize_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImageArray : JV := (JR.arg jargs 0)
    let mut l_percent : JV := (JR.asI (JR.arg jargs 1))
    let mut l_scale : JV := (JR.arg jargs 2)
    let mut l_size : JV := (JR.asI (<- JR.alen l_bufferedImageArray))
    let mut l_scaledBufferedImageArray : JV := (<- JR.newArray "L" 1 #[l_size])
    let mut l_bufferedImage : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_bufferedImage := (<- JR.aget l_bufferedImageArray l_index)
            let mut l_newWidth : JV := (JR.asI ((<- JR.div (<- JR.mul (<- JR.call l_bufferedImage "getWidth_0" #[]) l_percent) (JV.int 100))))
            let mut l_newHeight : JV := (JR.asI ((<- JR.div (<- JR.mul (<- JR.call l_bufferedImage "getHeight_0" #[]) l_percent) (JV.int 100))))
            JR.aset l_scaledBufferedImageArray l_index (<- JR.call this "createBufferedImage_4" #[l_bufferedImage, l_newWidth, l_newHeight, l_scale])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_scaledBufferedImageArray


def m_createBufferedImage2_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImageArray : JV := (JR.arg jargs 0)
    let mut l_percent : JV := (JR.asF (JR.arg jargs 1))
    let mut l_scale : JV := (JR.arg jargs 2)
    let mut l_size : JV := (JR.asI (<- JR.alen l_bufferedImageArray))
    let mut l_scaledBufferedImageArray : JV := (<- JR.newArray "L" 1 #[l_size])
    let mut l_bufferedImage : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_bufferedImage := (<- JR.aget l_bufferedImageArray l_index)
            let mut l_newWidth : JV := (JR.asI (JR.toI ((<- JR.mul (JR.toF (<- JR.call l_bufferedImage "getWidth_0" #[])) l_percent))))
            let mut l_newHeight : JV := (JR.asI (JR.toI ((<- JR.mul (JR.toF (<- JR.call l_bufferedImage "getHeight_0" #[])) l_percent))))
            JR.aset l_scaledBufferedImageArray l_index (<- JR.call this "createBufferedImage_4" #[l_bufferedImage, l_newWidth, l_newHeight, l_scale])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_scaledBufferedImageArray


def m_createBufferedImage3_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImageArray : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_scale : JV := (JR.arg jargs 3)
    let mut l_size : JV := (JR.asI (<- JR.alen l_bufferedImageArray))
    let mut l_scaledBufferedImageArray : JV := (<- JR.newArray "L" 1 #[l_size])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            JR.aset l_scaledBufferedImageArray l_index (<- JR.call this "createBufferedImage_4" #[(<- JR.aget l_bufferedImageArray l_index), l_width, l_height, l_scale])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_scaledBufferedImageArray


def m_createBufferedImageForSave_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_newWidth : JV := (JR.asI (JR.arg jargs 1))
    let mut l_newHeight : JV := (JR.asI (JR.arg jargs 2))
    return (<- JR.call this "createBufferedImage_4" #[l_bufferedImage, l_newWidth, l_newHeight, (JV.bool true)])


def m_createBufferedImage_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_newWidth : JV := (JR.asI (JR.arg jargs 1))
    let mut l_newHeight : JV := (JR.asI (JR.arg jargs 2))
    let mut l_scale : JV := (JR.arg jargs 3)
    return (<- JR.call this "createBufferedImageAllowTranslate_5" #[l_bufferedImage, l_newWidth, l_newHeight, l_scale, (JV.bool false)])


def m_createBufferedImageAllowTranslate_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_newWidth : JV := (JR.asI (JR.arg jargs 1))
    let mut l_newHeight : JV := (JR.asI (JR.arg jargs 2))
    let mut l_scale : JV := (JR.arg jargs 3)
    let mut l_allowTranslate : JV := (JR.arg jargs 4)
    let mut l_width : JV := (JR.asD (JR.toD (<- JR.call l_bufferedImage "getWidth_0" #[])))
    let mut l_height : JV := (JR.asD (JR.toD (<- JR.call l_bufferedImage "getHeight_0" #[])))
    let mut l_d_newWidth : JV := (JR.asD (JR.toD l_newWidth))
    let mut l_d_newHeight : JV := (JR.asD (JR.toD l_newHeight))
    let mut l_widthRatio : JV := (JR.asD (<- JR.div l_d_newWidth l_width))
    let mut l_heightRatio : JV := (JR.asD (<- JR.div l_d_newHeight l_height))
    let mut l_ratioX : JV := (JR.asD (JV.double 1.0))
    let mut l_ratioY : JV := (JR.asD (JV.double 1.0))
    if JR.truth l_scale then
        l_ratioX := (JR.asD l_widthRatio)
        l_ratioY := (JR.asD l_heightRatio)
        pure ()
    let mut l_affineTransform : JV := (<- JR.callStatic "AffineTransform" "getScaleInstance_2" #[l_ratioX, l_ratioY])
    if JR.truth (<- JR.cand (JR.not l_scale) (do pure l_allowTranslate)) then
        let mut l_dx : JV := (JR.asD (<- JR.div ((<- JR.sub (JR.toD l_newWidth) l_width)) (JV.double 2.0)))
        let mut l_dy : JV := (JR.asD (<- JR.div ((<- JR.sub (JR.toD l_newHeight) l_height)) (JV.double 2.0)))
        let _ := (<- JR.call l_affineTransform "translate_2" #[l_dx, l_dy])
        pure ()
    let mut l_newBufferedImage : JV := (<- JR.new "BufferedImage" #[l_newWidth, l_newHeight, (<- JR.getStatic "BufferedImage" "TYPE_INT_ARGB_PRE")])
    let mut l_graphics : JV := (<- JR.call l_newBufferedImage "createGraphics_0" #[])
    let _ := (<- JR.call l_graphics "drawRenderedImage_2" #[l_bufferedImage, l_affineTransform])
    return l_newBufferedImage


def m_createBufferedImageWithLargerCanvas_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_newWidth : JV := (JR.asI (JR.arg jargs 1))
    let mut l_newHeight : JV := (JR.asI (JR.arg jargs 2))
    let mut l_width : JV := (JR.asD (JR.toD (<- JR.call l_bufferedImage "getWidth_0" #[])))
    let mut l_height : JV := (JR.asD (JR.toD (<- JR.call l_bufferedImage "getHeight_0" #[])))
    let mut l_d_newWidth : JV := (JR.asD (JR.toD l_newWidth))
    let mut l_d_newHeight : JV := (JR.asD (JR.toD l_newHeight))
    let mut l_widthRatio : JV := (JR.asD (<- JR.div l_d_newWidth l_width))
    let mut l_heightRatio : JV := (JR.asD (<- JR.div l_d_newHeight l_height))
    let mut l_dx2 : JV := (JR.asI (JR.toI ((<- JR.sub (JR.toD l_newWidth) l_width))))
    let mut l_dy2 : JV := (JR.asI (JR.toI ((<- JR.sub (JR.toD l_newHeight) l_height))))
    let mut l_dx : JV := (JR.asI (<- JR.div l_dx2 (JV.int 2)))
    let mut l_dy : JV := (JR.asI (<- JR.div l_dy2 (JV.int 2)))
    let mut l_dx4 : JV := (JR.asI (<- JR.div l_dx2 (JV.int 4)))
    let mut l_dy4 : JV := (JR.asI (<- JR.div l_dy2 (JV.int 4)))
    let mut l_newBufferedImage : JV := (<- JR.new "BufferedImage" #[l_newWidth, l_newHeight, (<- JR.getStatic "BufferedImage" "TYPE_INT_ARGB_PRE")])
    let mut l_graphics : JV := (<- JR.call l_newBufferedImage "createGraphics_0" #[])
    let _ := (<- JR.call l_graphics "drawImage_4" #[l_bufferedImage, l_dx4, l_dy4, JV.null])
    return l_newBufferedImage


def m_convertToBufferedImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_toolkitImage : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_toolkitImage JV.null) then
        return JV.null
    let mut l_bufferedImage : JV := (<- JR.new "BufferedImage" #[(<- JR.call l_toolkitImage "getWidth_1" #[JV.null]), (<- JR.call l_toolkitImage "getHeight_1" #[JV.null]), (<- JR.getStatic "BufferedImage" "TYPE_INT_ARGB")])
    let mut l_g2d : JV := (<- JR.call l_bufferedImage "createGraphics_0" #[])
    let _ := (<- JR.call l_g2d "drawImage_4" #[l_toolkitImage, (JV.int 0), (JV.int 0), JV.null])
    let _ := (<- JR.call l_g2d "dispose_0" #[])
    return l_bufferedImage


def m_getBufferedImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_bufferedImage : JV := JV.null
    if JR.truth (<- JR.call l_image "isMutable_0" #[]) then
        let mut l_j2seImage : JV := l_image
        l_bufferedImage := (<- JR.call l_j2seImage "getImage_0" #[])
        pure ()
    else
        let mut l_j2seImage : JV := l_image
        l_bufferedImage := (<- JR.call l_j2seImage "getImage_0" #[])
        pure ()
    return l_bufferedImage


def m_toString_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_commonLabels : JV := (<- JR.callStatic "CommonLabels" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " BufferedImage -")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonLabels "WIDTH_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_bufferedImage "getWidth_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonLabels "HEIGHT_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_bufferedImage "getHeight_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Type: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(JR.toI (<- JR.call l_bufferedImage "getType_0" #[]))])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageUtil",
    javaName := "org.allbinary.media.image.ImageUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("commonStrings", JV.null), ("commonSeps", JV.null), ("IIOIMAGE_POOL_NAME", JV.null), ("CREATE_BUFFERED_IMAGE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getDefaultConfiguration_0", #[], false, m_getDefaultConfiguration_0), 
        ("create_2", #["int", "int"], false, m_create_2), 
        ("createBufferedImageForResize_3", #["BufferedImageArr", "int", "boolean"], false, m_createBufferedImageForResize_3), 
        ("createBufferedImage2_3", #["BufferedImageArr", "float", "boolean"], false, m_createBufferedImage2_3), 
        ("createBufferedImage3_4", #["BufferedImageArr", "int", "int", "boolean"], false, m_createBufferedImage3_4), 
        ("createBufferedImageForSave_3", #["BufferedImage", "int", "int"], false, m_createBufferedImageForSave_3), 
        ("createBufferedImage_4", #["BufferedImage", "int", "int", "boolean"], false, m_createBufferedImage_4), 
        ("createBufferedImageAllowTranslate_5", #["BufferedImage", "int", "int", "boolean", "boolean"], false, m_createBufferedImageAllowTranslate_5), 
        ("createBufferedImageWithLargerCanvas_3", #["BufferedImage", "int", "int"], false, m_createBufferedImageWithLargerCanvas_3), 
        ("convertToBufferedImage_1", #["Image"], false, m_convertToBufferedImage_1), 
        ("getBufferedImage_1", #["Image"], false, m_getBufferedImage_1), 
        ("toString_1", #["BufferedImage"], false, m_toString_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageUtil


