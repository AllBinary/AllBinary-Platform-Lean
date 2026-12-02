-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageModifierUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "imageUtil" (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
    JR.setField this "colorArray" (<- JR.newArray "I" 1 #[(JV.int 1)])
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
    let mut l_newBufferedImage : JV := (<- JR.call (<- JR.getField this "imageUtil") "getBufferedImage_1" #[l_image])
    let mut l_r : JV := (JR.asS (<- JR.getField l_basicColor "red"))
    let mut l_g : JV := (JR.asS (<- JR.getField l_basicColor "green"))
    let mut l_b : JV := (JR.asS (<- JR.getField l_basicColor "blue"))
    let mut l_width : JV := (JR.asI (<- JR.call l_image "getWidth_0" #[]))
    let mut l_height : JV := (JR.asI (<- JR.call l_image "getHeight_0" #[]))
    let mut l_colorModel : JV := JV.null
    let mut l_dataElements : JV := JV.null
    let mut l_ax : JV := (JR.asI (JV.int 0))
    let mut l_rx : JV := (JR.asI (JV.int 0))
    let mut l_gx : JV := (JR.asI (JV.int 0))
    let mut l_bx : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_width)) then break
            if true then
                let mut l_index2 : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index2 l_height)) then break
                    l_colorModel := (<- JR.call l_newBufferedImage "getColorModel_0" #[])
                    l_dataElements := (<- JR.call (<- JR.call l_newBufferedImage "getRaster_0" #[]) "getDataElements_3" #[l_index, l_index2, JV.null])
                    l_ax := (JR.asI (<- JR.call l_colorModel "getAlpha_1" #[l_dataElements]))
                    l_rx := (JR.asI (<- JR.call l_colorModel "getRed_1" #[l_dataElements]))
                    l_gx := (JR.asI (<- JR.call l_colorModel "getGreen_1" #[l_dataElements]))
                    l_bx := (JR.asI (<- JR.call l_colorModel "getBlue_1" #[l_dataElements]))
                    if JR.truth (<- JR.cor (<- JR.cor (<- JR.ne l_rx (JV.int 0)) (do pure (<- JR.ne l_gx (JV.int 0)))) (do pure (<- JR.ne l_bx (JV.int 0)))) then
                        let _ := (<- JR.call l_newBufferedImage "setRGB_3" #[l_index, l_index2, (<- JR.bor (<- JR.bor (<- JR.bor ((<- JR.shl l_ax (JV.int 24))) ((<- JR.shl l_r (JV.int 16)))) ((<- JR.shl l_g (JV.int 8)))) (JR.toI (l_b)))])
                        pure ()
                    l_index2 := (JR.inc l_index2)
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_changeColor_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unusedOriginalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_imageIndex : JV := (JR.asI (JR.arg jargs 2))
    let mut l_basicColor : JV := (JR.arg jargs 3)
    let mut l_newBufferedImage : JV := (<- JR.call (<- JR.getField this "imageUtil") "getBufferedImage_1" #[l_image])
    let mut l_MAX : JV := (JR.asF (JV.float 255.0))
    let mut l_r : JV := (JR.asF (<- JR.div ((JR.toF (<- JR.getField l_basicColor "red"))) l_MAX))
    let mut l_g : JV := (JR.asF (<- JR.div ((JR.toF (<- JR.getField l_basicColor "green"))) l_MAX))
    let mut l_b : JV := (JR.asF (<- JR.div ((JR.toF (<- JR.getField l_basicColor "blue"))) l_MAX))
    let mut l_width : JV := (JR.asI (<- JR.call l_image "getWidth_0" #[]))
    let mut l_height : JV := (JR.asI (<- JR.call l_image "getHeight_0" #[]))
    let mut l_colorModel : JV := JV.null
    let mut l_dataElements : JV := JV.null
    let mut l_ax : JV := (JR.asI (JV.int 0))
    let mut l_rx : JV := (JR.asI (JV.int 0))
    let mut l_gx : JV := (JR.asI (JV.int 0))
    let mut l_bx : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_width)) then break
            if true then
                let mut l_index2 : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index2 l_height)) then break
                    l_colorModel := (<- JR.call l_newBufferedImage "getColorModel_0" #[])
                    l_dataElements := (<- JR.call (<- JR.call l_newBufferedImage "getRaster_0" #[]) "getDataElements_3" #[l_index, l_index2, JV.null])
                    l_ax := (JR.asI (<- JR.call l_colorModel "getAlpha_1" #[l_dataElements]))
                    l_rx := (JR.asI (<- JR.call l_colorModel "getRed_1" #[l_dataElements]))
                    l_gx := (JR.asI (<- JR.call l_colorModel "getGreen_1" #[l_dataElements]))
                    l_bx := (JR.asI (<- JR.call l_colorModel "getBlue_1" #[l_dataElements]))
                    l_rx := (JR.asI (JR.toI (<- JR.mul l_rx l_r)))
                    l_gx := (JR.asI (JR.toI (<- JR.mul l_gx l_g)))
                    l_bx := (JR.asI (JR.toI (<- JR.mul l_bx l_b)))
                    let _ := (<- JR.call l_newBufferedImage "setRGB_3" #[l_index, l_index2, (<- JR.bor (<- JR.bor (<- JR.bor ((<- JR.shl l_ax (JV.int 24))) ((<- JR.shl l_rx (JV.int 16)))) ((<- JR.shl l_gx (JV.int 8)))) (l_bx))])
                    l_index2 := (JR.inc l_index2)
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_setAlpha_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unusedOriginalImage : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_imageIndex : JV := (JR.asI (JR.arg jargs 2))
    let mut l_alphaInt : JV := (JR.asI (JR.arg jargs 3))
    let mut l_alpha : JV := (JR.asB (JR.toB l_alphaInt))
    let mut l_newBufferedImage : JV := (<- JR.call (<- JR.getField this "imageUtil") "getBufferedImage_1" #[l_image])
    let mut l_width : JV := (JR.asI (<- JR.call l_image "getWidth_0" #[]))
    let mut l_height : JV := (JR.asI (<- JR.call l_image "getHeight_0" #[]))
    let mut l_raster : JV := (<- JR.call l_newBufferedImage "getAlphaRaster_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_width)) then break
            if true then
                let mut l_index2 : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index2 l_height)) then break
                    let _ := (<- JR.call l_raster "getPixel_3" #[l_index, l_index2, (<- JR.getField this "colorArray")])
                    JR.aset (<- JR.getField this "colorArray") (JV.int 0) (JR.asI (<- JR.band (JR.toI l_alpha) (<- JR.aget (<- JR.getField this "colorArray") (JV.int 0))))
                    let _ := (<- JR.call l_raster "setPixel_3" #[l_index, l_index2, (<- JR.getField this "colorArray")])
                    l_index2 := (JR.inc l_index2)
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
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
                let mut l_image : JV := (<- JR.call (<- JR.callStatic "ImageCreationUtil" "getInstance_0" #[]) "createImageWH_2" #[(<- JR.call l_originalImage "getWidth_0" #[]), (<- JR.call l_originalImage "getHeight_0" #[])])
                let _ := (<- JR.call (<- JR.call l_image "getGraphics_0" #[]) "drawImage_4" #[l_originalImage, (JV.int 0), (JV.int 0), (<- JR.getStatic "Anchor" "TOP_LEFT")])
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
    fields := #[("imageUtil", JV.null), ("colorArray", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstanceOrCreate_0", #[], true, m_getInstanceOrCreate_0), 
        ("setBasicColorP_1", #["BasicColor"], false, m_setBasicColorP_1), 
        ("setColor_4", #["Image", "Image", "int", "BasicColor"], false, m_setColor_4), 
        ("changeColor_4", #["Image", "Image", "int", "BasicColor"], false, m_changeColor_4), 
        ("setAlpha_4", #["Image", "Image", "int", "int"], false, m_setAlpha_4), 
        ("getImageArray_1", #["ImageArr"], false, m_getImageArray_1), 
        ("handleImage_3", #["ImageArr", "int", "Image"], false, m_handleImage_3), 
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageModifierUtil


