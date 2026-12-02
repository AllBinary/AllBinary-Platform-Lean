-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MirrorImageUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "imageUtil" (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "MirrorImageUtil" "instance" (<- JR.new "MirrorImageUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "MirrorImageUtil" "instance")


def m_getImage_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_verticle : JV := (JR.arg jargs 1)
    let mut l_horizontal : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Starting"), this, (JV.str "getImage")])
    let mut l_newBufferedImage : JV := (<- JR.call (<- JR.getField this "imageUtil") "create_2" #[(<- JR.call l_bufferedImage "getWidth_1" #[JV.null]), (<- JR.call l_bufferedImage "getHeight_1" #[JV.null])])
    let mut l_g : JV := (<- JR.call l_newBufferedImage "createGraphics_0" #[])
    if JR.truth l_verticle then
        let mut l_tx : JV := (<- JR.callStatic "AffineTransform" "getScaleInstance_2" #[(JV.int 1), (JV.int (-1))])
        let _ := (<- JR.call l_tx "translate_2" #[(JV.int 0), (JR.neg (<- JR.call l_bufferedImage "getHeight_1" #[JV.null]))])
        let mut l_op : JV := (<- JR.new "AffineTransformOp" #[l_tx, (<- JR.getStatic "AffineTransformOp" "TYPE_NEAREST_NEIGHBOR")])
        l_bufferedImage := (<- JR.call l_op "filter_2" #[l_bufferedImage, JV.null])
        pure ()
    if JR.truth l_horizontal then
        let mut l_tx : JV := (<- JR.callStatic "AffineTransform" "getScaleInstance_2" #[(JV.int (-1)), (JV.int 1)])
        let _ := (<- JR.call l_tx "translate_2" #[(JR.neg (<- JR.call l_bufferedImage "getWidth_1" #[JV.null])), (JV.int 0)])
        let mut l_op : JV := (<- JR.new "AffineTransformOp" #[l_tx, (<- JR.getStatic "AffineTransformOp" "TYPE_NEAREST_NEIGHBOR")])
        l_bufferedImage := (<- JR.call l_op "filter_2" #[l_bufferedImage, JV.null])
        pure ()
    let _ := (<- JR.call l_g "drawImage_6" #[l_bufferedImage, (JV.int 0), (JV.int 0), (<- JR.call l_bufferedImage "getWidth_1" #[JV.null]), (<- JR.call l_bufferedImage "getHeight_1" #[JV.null]), JV.null])
    let _ := (<- JR.call l_g "dispose_0" #[])
    return l_newBufferedImage


def m_getImages_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_verticle : JV := (JR.arg jargs 1)
    let mut l_horizontal : JV := (JR.arg jargs 2)
    let mut l_width : JV := (JR.asI (<- JR.call l_bufferedImage "getWidth_0" #[]))
    let mut l_height : JV := (JR.asI (<- JR.call l_bufferedImage "getHeight_0" #[]))
    let mut l_cellHeight : JV := (JR.asI l_height)
    let mut l_cellWidth : JV := (JR.asI l_height)
    let mut l_numberOfFramesPerOrientation : JV := (JR.asI (<- JR.div l_width l_cellWidth))
    let mut l_numberOfFrames : JV := (JR.asI l_numberOfFramesPerOrientation)
    if JR.truth l_verticle then
        l_numberOfFrames := (JR.castLike l_numberOfFrames (<- JR.mul l_numberOfFrames (JV.int 2)))
        pure ()
    if JR.truth l_horizontal then
        l_numberOfFrames := (JR.castLike l_numberOfFrames (<- JR.mul l_numberOfFrames (JV.int 2)))
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "numberOfFramesPerOrientation: ") l_numberOfFramesPerOrientation) (JV.str " numberOfFrames: ")) l_numberOfFrames), this, (JV.str "getImages")])
    let mut l_bufferedImageArray : JV := (<- JR.newArray "L" 1 #[l_numberOfFrames])
    let mut l_y : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_numberOfFramesPerOrientation)) then break
            let mut l_x : JV := (JR.asI (<- JR.mul l_index l_cellWidth))
            JR.aset l_bufferedImageArray l_index (<- JR.call l_bufferedImage "getSubimage_4" #[l_x, l_y, l_cellWidth, l_cellHeight])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_numberOfFramesPerOrientation)) then break
            JR.aset l_bufferedImageArray (<- JR.add l_index l_numberOfFramesPerOrientation) (<- JR.call this "getImage_3" #[(<- JR.aget l_bufferedImageArray l_index), l_verticle, l_horizontal])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_bufferedImageArray


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MirrorImageUtil",
    javaName := "org.allbinary.media.image.MirrorImageUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("imageUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getImage_3", #["BufferedImage", "boolean", "boolean"], false, m_getImage_3), 
        ("getImages_3", #["BufferedImage", "boolean", "boolean"], false, m_getImages_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MirrorImageUtil


