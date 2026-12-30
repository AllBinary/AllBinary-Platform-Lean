-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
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


def m_create_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_display : JV := (<- JR.call (<- JR.getStatic "BareMain" "shell") "getDisplay_0" #[])
    return (<- JR.new "J_org_eclipse_swt_graphics_Image" #[l_display, l_width, l_height])


def m_createBufferedImage_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImageArray : JV := (JR.arg jargs 0)
    let mut l_percent : JV := (JR.asI (JR.arg jargs 1))
    let mut l_scale : JV := (JR.arg jargs 2)
    let mut l_size : JV := (JR.asI (<- JR.alen l_bufferedImageArray))
    let mut l_scaledBufferedImageArray : JV := (<- JR.newArray "L" 1 #[l_size])
    let mut l_bufferedImage : JV := JV.null
    let mut l_imageData : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_bufferedImage := (<- JR.aget l_bufferedImageArray l_index)
            l_imageData := (<- JR.call l_bufferedImage "getImageData_0" #[])
            let mut l_newWidth : JV := (JR.asI ((<- JR.div (<- JR.mul (<- JR.getField l_imageData "width") l_percent) (JV.int 100))))
            let mut l_newHeight : JV := (JR.asI ((<- JR.div (<- JR.mul (<- JR.getField l_imageData "height") l_percent) (JV.int 100))))
            JR.aset l_scaledBufferedImageArray l_index (<- JR.call this "createBufferedImage5_4" #[l_bufferedImage, l_newWidth, l_newHeight, l_scale])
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
    let mut l_imageData : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_bufferedImage := (<- JR.aget l_bufferedImageArray l_index)
            l_imageData := (<- JR.call l_bufferedImage "getImageData_0" #[])
            let mut l_newWidth : JV := (JR.asI (JR.toI ((<- JR.mul (JR.toF (<- JR.getField l_imageData "width")) l_percent))))
            let mut l_newHeight : JV := (JR.asI (JR.toI ((<- JR.mul (JR.toF (<- JR.getField l_imageData "height")) l_percent))))
            JR.aset l_scaledBufferedImageArray l_index (<- JR.call this "createBufferedImage5_4" #[l_bufferedImage, l_newWidth, l_newHeight, l_scale])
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
            JR.aset l_scaledBufferedImageArray l_index (<- JR.call this "createBufferedImage5_4" #[(<- JR.aget l_bufferedImageArray l_index), l_width, l_height, l_scale])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_scaledBufferedImageArray


def m_createBufferedImage4_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_newWidth : JV := (JR.asI (JR.arg jargs 1))
    let mut l_newHeight : JV := (JR.asI (JR.arg jargs 2))
    return (<- JR.call this "createBufferedImage5_4" #[l_bufferedImage, l_newWidth, l_newHeight, (JV.bool true)])


def m_createBufferedImage5_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_newWidth : JV := (JR.asI (JR.arg jargs 1))
    let mut l_newHeight : JV := (JR.asI (JR.arg jargs 2))
    let mut l_scale : JV := (JR.arg jargs 3)
    return (<- JR.call this "createBufferedImage6_5" #[l_bufferedImage, l_newWidth, l_newHeight, l_scale, (JV.bool false)])


def m_createBufferedImage6_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_newWidth : JV := (JR.asI (JR.arg jargs 1))
    let mut l_newHeight : JV := (JR.asI (JR.arg jargs 2))
    let mut l_scale : JV := (JR.arg jargs 3)
    let mut l_allowTranslate : JV := (JR.arg jargs 4)
    let mut l_imageData : JV := (<- JR.call l_bufferedImage "getImageData_0" #[])
    let mut l_width : JV := (JR.asF (JR.toF (<- JR.getField l_imageData "width")))
    let mut l_height : JV := (JR.asF (JR.toF (<- JR.getField l_imageData "height")))
    let mut l_d_newWidth : JV := (JR.asF (JR.toF l_newWidth))
    let mut l_d_newHeight : JV := (JR.asF (JR.toF l_newHeight))
    let mut l_widthRatio : JV := (JR.asF (<- JR.div l_d_newWidth l_width))
    let mut l_heightRatio : JV := (JR.asF (<- JR.div l_d_newHeight l_height))
    let mut l_ratioX : JV := (JR.asF (JV.float 1.0))
    let mut l_ratioY : JV := (JR.asF (JV.float 1.0))
    if JR.truth l_scale then
        l_ratioX := (JR.asF l_widthRatio)
        l_ratioY := (JR.asF l_heightRatio)
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "appendfloat_1" #[l_width]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "FORWARD_SLASH")]) "appendfloat_1" #[l_height]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "COLON")]) "appendint_1" #[l_newWidth]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "FORWARD_SLASH")]) "appendint_1" #[l_newHeight]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "COLON")]) "appendfloat_1" #[l_widthRatio]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "FORWARD_SLASH")]) "appendfloat_1" #[l_heightRatio]) "toString_0" #[]), this, (<- JR.getField this "CREATE_BUFFERED_IMAGE")])
    let mut l_dx : JV := (JR.asF (JV.float 0.0))
    let mut l_dy : JV := (JR.asF (JV.float 0.0))
    if JR.truth (<- JR.cand (JR.not l_scale) (do pure l_allowTranslate)) then
        l_dx := (JR.asF (<- JR.div ((<- JR.sub (JR.toF l_newWidth) l_width)) (JV.float 2.0)))
        l_dy := (JR.asF (<- JR.div ((<- JR.sub (JR.toF l_newHeight) l_height)) (JV.float 2.0)))
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Translate dx: ")]) "appendfloat_1" #[l_dx]) "append_1" #[(JV.str " dy: ")]) "appendfloat_1" #[l_dy]) "toString_0" #[]), this, (<- JR.getField this "CREATE_BUFFERED_IMAGE")])
        pure ()
    let mut l_newBufferedImage : JV := (<- JR.new "J_org_eclipse_swt_graphics_Image" #[(<- JR.call (<- JR.getStatic "BareMain" "shell") "getDisplay_0" #[]), l_newWidth, l_newHeight])
    let mut l_gc : JV := (<- JR.new "GC" #[l_newBufferedImage])
    let mut l_affineTransform : JV := (<- JR.new "Transform" #[(<- JR.call l_gc "getDevice_0" #[])])
    let _ := (<- JR.call l_affineTransform "scale_2" #[l_ratioX, l_ratioY])
    let _ := (<- JR.call l_affineTransform "translate_2" #[l_dx, l_dy])
    let _ := (<- JR.call l_gc "setTransform_1" #[l_affineTransform])
    let _ := (<- JR.call l_gc "setAntialias_1" #[(<- JR.getStatic "SWT" "ON")])
    let _ := (<- JR.call l_gc "setInterpolation_1" #[(<- JR.getStatic "SWT" "HIGH")])
    let _ := (<- JR.call l_gc "drawImage_9" #[l_bufferedImage, (JV.int 0), (JV.int 0), (<- JR.getField (<- JR.call l_bufferedImage "getBounds_0" #[]) "width"), (<- JR.getField (<- JR.call l_bufferedImage "getBounds_0" #[]) "height"), (JV.int 0), (JV.int 0), l_newWidth, l_newHeight])
    let _ := (<- JR.call l_gc "dispose_0" #[])
    return l_newBufferedImage


def m_drawTransformedImage_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_parent : JV := (JR.arg jargs 1)
    let mut l_dx : JV := (JR.asI (JR.arg jargs 2))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 3))
    let mut l_width : JV := (JR.asI (JR.arg jargs 4))
    let mut l_height : JV := (JR.asI (JR.arg jargs 5))
    let mut l_imageCanvas : JV := (<- JR.new "J_org_eclipse_swt_widgets_Canvas" #[l_parent, (<- JR.getStatic "SWT" "NONE")])
    let _ := (<- JR.call l_imageCanvas "addPaintListener_1" #[(<- JR.newWith "ImageUtil_jAnon1" this #[("jc_dx", l_dx), ("jc_dy", l_dy), ("jc_image", l_image), ("jc_width", l_width), ("jc_height", l_height)] #[])])
    return l_imageCanvas


def m_toString_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_commonLabels : JV := (<- JR.callStatic "CommonLabels" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_imageData : JV := (<- JR.call l_bufferedImage "getImageData_0" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " org.eclipse.swt.graphics.Image: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonLabels "WIDTH_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_imageData "width")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonLabels "HEIGHT_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_imageData "height")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Type: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField l_imageData "type")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "ImageUtil",
    javaName := "org.allbinary.media.image.ImageUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("commonSeps", JV.null), ("IIOIMAGE_POOL_NAME", JV.null), ("CREATE_BUFFERED_IMAGE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("create_2", #["int", "int"], false, m_create_2), 
        ("createBufferedImage_3", #["ImageArr", "int", "boolean"], false, m_createBufferedImage_3), 
        ("createBufferedImage2_3", #["ImageArr", "float", "boolean"], false, m_createBufferedImage2_3), 
        ("createBufferedImage3_4", #["ImageArr", "int", "int", "boolean"], false, m_createBufferedImage3_4), 
        ("createBufferedImage4_3", #["J_org_eclipse_swt_graphics_Image", "int", "int"], false, m_createBufferedImage4_3), 
        ("createBufferedImage5_4", #["J_org_eclipse_swt_graphics_Image", "int", "int", "boolean"], false, m_createBufferedImage5_4), 
        ("createBufferedImage6_5", #["J_org_eclipse_swt_graphics_Image", "int", "int", "boolean", "boolean"], false, m_createBufferedImage6_5), 
        ("drawTransformedImage_6", #["J_org_eclipse_swt_graphics_Image", "Composite", "int", "int", "int", "int"], false, m_drawTransformedImage_6), 
        ("toString_1", #["J_org_eclipse_swt_graphics_Image"], false, m_toString_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageUtil


namespace jclass_ImageUtil_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_paintControl_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    let mut l_gc : JV := (<- JR.getField l_event "gc")
    let mut l_affineTransform : JV := (<- JR.new "Transform" #[(<- JR.call l_gc "getDevice_0" #[])])
    let _ := (<- JR.call l_affineTransform "translate_2" #[(<- JR.getField this "jc_dx"), (<- JR.getField this "jc_dy")])
    let _ := (<- JR.call l_gc "setAntialias_1" #[(<- JR.getStatic "SWT" "ON")])
    let _ := (<- JR.call l_gc "setInterpolation_1" #[(<- JR.getStatic "SWT" "HIGH")])
    let _ := (<- JR.call l_gc "drawImage_9" #[(<- JR.getField this "jc_image"), (JV.int 0), (JV.int 0), (<- JR.getField (<- JR.call (<- JR.getField this "jc_image") "getBounds_0" #[]) "width"), (<- JR.getField (<- JR.call (<- JR.getField this "jc_image") "getBounds_0" #[]) "height"), (JV.int 0), (JV.int 0), (<- JR.getField this "jc_width"), (<- JR.getField this "jc_height")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "PaintListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageUtil_jAnon1",
    javaName := "org.allbinary.media.image.ImageUtil$1",
    super := "PaintListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_dx", JV.null), ("jc_dy", JV.null), ("jc_image", JV.null), ("jc_width", JV.null), ("jc_height", JV.null)],
    statics := #[],
    methods := #[
        ("paintControl_1", #["J_org_eclipse_swt_events_PaintEvent"], false, m_paintControl_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageUtil_jAnon1


