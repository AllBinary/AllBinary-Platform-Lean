-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageModifierUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "resourceCallbackStrings" (<- JR.callStatic "ResourceCallbackStrings" "getInstance_0" #[])
    JR.setField this "playnUtil" (<- JR.callStatic "HTMLPlaynUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstanceOrCreate_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "ImageModifierUtil" #[])


def m_setColor_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unusedOriginalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_imageIndex : JV := (JR.asI (JR.arg jargs 2))
    let mut l_basicColor : JV := (JR.arg jargs 3)
    pure JV.null


def m_changeColor_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unusedOriginalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_imageIndex : JV := (JR.asI (JR.arg jargs 2))
    let mut l_basicColor : JV := (JR.arg jargs 3)
    pure JV.null


def m_setAlpha_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_imageIndex : JV := (JR.asI (JR.arg jargs 2))
    let mut l_alpha : JV := (JR.asI (JR.arg jargs 3))
    let mut l_alphaF : JV := (JR.asF (JR.toF l_alpha))
    let mut l_alphaFloat : JV := (JR.asF (<- JR.div l_alphaF (JV.float 255.0)))
    let _ := (<- JR.call this "setAlphaF_4" #[l_originalImage, l_image, l_imageIndex, l_alphaFloat])
    pure JV.null


def m_setAlphaF_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_imageIndex : JV := (JR.asI (JR.arg jargs 2))
    let mut l_alpha : JV := (JR.asF (JR.arg jargs 3))
    if JR.truth (<- JR.aget (<- JR.getField this "alphaArray") l_imageIndex) then
        JR.aset (<- JR.getField this "alphaArray") l_imageIndex (JV.bool false)
        let _ := (<- JR.call this "setAlpha2_4" #[l_originalImage, l_image, l_imageIndex, l_alpha])
        pure ()
    pure JV.null


def m_setAlpha2_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_imageIndex : JV := (JR.asI (JR.arg jargs 2))
    let mut l_alpha : JV := (JR.asF (JR.arg jargs 3))
    let mut l_htmlImage : JV := l_image
    let mut l_canvasImage : JV := (<- JR.call l_htmlImage "getImage_0" #[])
    let mut l_originalPlaynImage : JV := (<- JR.call (l_originalImage) "getImage_0" #[])
    let mut l_canvas : JV := (<- JR.call (<- JR.getField this "playnUtil") "getCanvas_1" #[l_canvasImage])
    let _ := (<- JR.call l_canvas "clear_0" #[])
    let _ := (<- JR.call l_canvas "setAlpha_1" #[l_alpha])
    let _ := (<- JR.call l_canvas "draw_3" #[l_originalPlaynImage, (JV.int 0), (JV.int 0)])
    pure JV.null


def m_setAlpha3_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_alpha : JV := (JR.asF (JR.arg jargs 1))
    let mut l_alphaF : JV := (JR.asF l_alpha)
    let mut l_alphaFloat : JV := (JR.asF (<- JR.div l_alphaF (JV.float 255.0)))
    let mut l_htmlImage : JV := l_image
    let mut l_canvasImage : JV := (<- JR.call l_htmlImage "getImage_0" #[])
    let mut l_canvas : JV := (<- JR.call (<- JR.getField this "playnUtil") "getCanvas_1" #[l_canvasImage])
    let _ := (<- JR.call l_canvas "setAlpha_1" #[l_alphaFloat])
    pure JV.null


def m_getImageArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImageArray : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (<- JR.alen l_originalImageArray))
    JR.setField this "alphaArray" (<- JR.newArray "Z" 1 #[l_size])
    let mut l_imageArray : JV := (<- JR.newArray "L" 1 #[l_size])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            JR.aset l_imageArray l_index (<- JR.aget l_originalImageArray l_index)
            let _ := (<- JR.call this "handleImage_3" #[l_imageArray, l_index, (<- JR.aget l_originalImageArray l_index)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_imageArray


def m_handleImage_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageArray : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_image : JV := (JR.arg jargs 2)
    let mut l_image3 : JV := (<- JR.call (l_image) "getImage_0" #[])
    if JR.truth (<- JR.ne l_image3 JV.null) then
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.call l_image3 "isReady_0" #[]) (do pure (<- JR.le (<- JR.add (<- JR.call l_image3 "width_0" #[]) (<- JR.call l_image3 "height_0" #[])) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call l_image "getName_0" #[]) (<- JR.getField (<- JR.getField this "resourceCallbackStrings") "FROM_DATA")))) then
            let _ := (<- JR.call this "copy_4" #[l_imageArray, l_index, l_image, l_image3])
            pure ()
        else
            let mut l_callback : JV := (<- JR.newWith "ImageModifierUtil_ImageCopyCallback" this #[] #[this, l_imageArray, l_index, l_image, l_image3])
            let _ := (<- JR.call l_image3 "addCallback_1" #[l_callback])
            pure ()
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.getField this "resourceCallbackStrings") "NULL") (<- JR.call l_image "isMutable_0" #[])), this, (<- JR.getField (<- JR.getField this "resourceCallbackStrings") "HANDLE_IMAGE")])
        pure ()
    pure JV.null


def m_copy_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageArray : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_image : JV := (JR.arg jargs 2)
    let mut l_image3 : JV := (JR.arg jargs 3)
    try
        let mut l_image2 : JV := (<- JR.callStatic "Image" "createImageWH_2" #[(JR.toI (<- JR.call l_image3 "width_0" #[])), (JR.toI (<- JR.call l_image3 "height_0" #[]))])
        let mut l_graphics : JV := (<- JR.call l_image2 "getGraphics_0" #[])
        let _ := (<- JR.call l_graphics "drawImage_4" #[l_image, (JV.int 0), (JV.int 0), (<- JR.getStatic "Anchor" "TOP_LEFT")])
        JR.aset l_imageArray l_index l_image2
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION_LABEL") (<- JR.getField (<- JR.getField this "resourceCallbackStrings") "DONE")), this, (<- JR.getField (<- JR.getField this "resourceCallbackStrings") "HANDLE_IMAGE")])
            pure ()
        else
            throw jex0
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "alphaArray")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            JR.aset (<- JR.getField this "alphaArray") l_index (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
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
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("resourceCallbackStrings", JV.null), ("playnUtil", JV.null), ("alphaArray", JV.null)],
    statics := #[],
    methods := #[
        ("getInstanceOrCreate_0", #[], true, m_getInstanceOrCreate_0), 
        ("setColor_4", #["Image", "Image", "int", "BasicColor"], false, m_setColor_4), 
        ("changeColor_4", #["Image", "Image", "int", "BasicColor"], false, m_changeColor_4), 
        ("setAlpha_4", #["Image", "Image", "int", "int"], false, m_setAlpha_4), 
        ("setAlphaF_4", #["Image", "Image", "int", "float"], false, m_setAlphaF_4), 
        ("setAlpha2_4", #["Image", "Image", "int", "float"], false, m_setAlpha2_4), 
        ("setAlpha3_2", #["Image", "float"], false, m_setAlpha3_2), 
        ("getImageArray_1", #["ImageArr"], false, m_getImageArray_1), 
        ("handleImage_3", #["ImageArr", "int", "Image"], false, m_handleImage_3), 
        ("copy_4", #["ImageArr", "int", "Image", "CoreImage"], false, m_copy_4), 
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageModifierUtil


namespace jclass_ImageModifierUtil_ImageCopyCallback

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onSuccess_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_resourceCallbackStrings : JV := (<- JR.getField (<- JR.getField this "imageModifierUtil") "resourceCallbackStrings")
    let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.concat (<- JR.getField l_resourceCallbackStrings "DONE") (<- JR.call (<- JR.getField this "image") "getName_0" #[])), this, (<- JR.getField l_resourceCallbackStrings "HANDLE_IMAGE")])
    let _ := (<- JR.call (<- JR.getField this "imageModifierUtil") "copy_4" #[(<- JR.getField this "imageArray"), (<- JR.getField this "index"), (<- JR.getField this "image"), (<- JR.getField this "image3")])
    pure JV.null


def m_onFailure_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_e : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_resourceCallbackStrings : JV := (<- JR.getField (<- JR.getField this "imageModifierUtil") "resourceCallbackStrings")
    let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField (<- JR.getField (<- JR.getField this "imageModifierUtil") "commonStrings") "EXCEPTION_LABEL")]) "append_1" #[(<- JR.getField l_resourceCallbackStrings "ERROR")]) "append_1" #[(<- JR.call (<- JR.getField this "image") "getName_0" #[])]) "toString_0" #[]), this, (<- JR.getField l_resourceCallbackStrings "HANDLE_IMAGE"), l_e])
    pure JV.null


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageModifierUtil : JV := (JR.arg jargs 0)
    let mut l_imageArray : JV := (JR.arg jargs 1)
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    let mut l_image : JV := (JR.arg jargs 3)
    let mut l_image3 : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "imageModifierUtil" l_imageModifierUtil
    JR.setField this "imageArray" l_imageArray
    JR.setField this "index" (JR.asI l_index)
    JR.setField this "image" l_image
    JR.setField this "image3" l_image3
    pure this

initialize JR.registerClass {
    name := "ImageModifierUtil_ImageCopyCallback",
    javaName := "org.allbinary.media.image.ImageModifierUtil$ImageCopyCallback",
    super := "Object",
    interfaces := #["Callback"],
    isInterface := false,
    fields := #[("jouter", JV.null), ("imageModifierUtil", JV.null), ("imageArray", JV.null), ("index", (JV.int 0)), ("image", JV.null), ("image3", JV.null)],
    statics := #[],
    methods := #[
        ("onSuccess_1", #["Any"], false, m_onSuccess_1), 
        ("onFailure_1", #["Throwable"], false, m_onFailure_1), 
        ("jinit_5", #["ImageModifierUtil", "ImageArr", "int", "Image", "CoreImage"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageModifierUtil_ImageCopyCallback


