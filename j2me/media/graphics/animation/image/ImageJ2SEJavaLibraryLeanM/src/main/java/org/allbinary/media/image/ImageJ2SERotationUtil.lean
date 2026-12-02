-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageJ2SERotationUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "imageUtil" (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
    JR.setField this "imageJ2SEUtil" (<- JR.callStatic "ImageJ2SEUtil" "getInstance_0" #[])
    JR.setField this "TWO_PIE" (JR.asD (<- JR.mul (JV.double 2.0) (<- JR.getStatic "Math" "PI")))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageJ2SERotationUtil" "instance" (<- JR.new "ImageJ2SERotationUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageJ2SERotationUtil" "instance")


def m_getRotatedImage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_totalAngle : JV := (JR.asI (JR.arg jargs 1))
    return (<- JR.call this "getRotatedImageRadians_2" #[l_bufferedImage, (<- JR.div (<- JR.mul (<- JR.getField this "TWO_PIE") (JR.toD l_totalAngle)) (JV.double 360.0))])


def m_getRotatedImageRadians_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_radians : JV := (JR.asD (JR.arg jargs 1))
    let mut l_newBufferedImage : JV := (<- JR.call (<- JR.getField this "imageUtil") "create_2" #[(<- JR.call l_bufferedImage "getWidth_1" #[JV.null]), (<- JR.call l_bufferedImage "getHeight_1" #[JV.null])])
    return (<- JR.call this "drawRotatedImageRadians_4" #[l_bufferedImage, l_newBufferedImage, (<- JR.call l_newBufferedImage "createGraphics_0" #[]), l_radians])


def m_drawRotatedImageRadians_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_newBufferedImage : JV := (JR.arg jargs 1)
    let mut l_g : JV := (JR.arg jargs 2)
    let mut l_radians : JV := (JR.asD (JR.arg jargs 3))
    let _ := (<- JR.call l_g "rotate_3" #[l_radians, (<- JR.div (<- JR.call l_newBufferedImage "getWidth_1" #[JV.null]) (JV.int 2)), (<- JR.div (<- JR.call l_newBufferedImage "getHeight_1" #[JV.null]) (JV.int 2))])
    let _ := (<- JR.call l_g "drawImage_6" #[l_bufferedImage, (JV.int 0), (JV.int 0), (<- JR.call l_bufferedImage "getWidth_1" #[JV.null]), (<- JR.call l_bufferedImage "getHeight_1" #[JV.null]), JV.null])
    let _ := (<- JR.call l_g "dispose_0" #[])
    return l_newBufferedImage


def m_rotateImage_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_newBufferedImage : JV := (JR.arg jargs 1)
    let mut l_totalAngle : JV := (JR.asI (JR.arg jargs 2))
    let mut l_g : JV := (<- JR.call l_newBufferedImage "createGraphics_0" #[])
    let _ := (<- JR.call l_g "setBackground_1" #[(<- JR.getField (<- JR.getField this "imageJ2SEUtil") "TRANSPARENT_COLOR")])
    let _ := (<- JR.call l_g "clearRect_4" #[(JV.int 0), (JV.int 0), (<- JR.call l_newBufferedImage "getWidth_0" #[]), (<- JR.call l_newBufferedImage "getHeight_0" #[])])
    return (<- JR.call this "drawRotatedImageRadians_4" #[l_bufferedImage, l_newBufferedImage, l_g, (<- JR.div (<- JR.mul (<- JR.getField this "TWO_PIE") (JR.toD l_totalAngle)) (JV.double 360.0))])


def m_createRotatedImage_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_newBufferedImage : JV := (JR.arg jargs 1)
    let mut l_totalAngle : JV := (JR.asI (JR.arg jargs 2))
    let mut l_g : JV := (<- JR.call l_newBufferedImage "createGraphics_0" #[])
    return (<- JR.call this "drawRotatedImageRadians_4" #[l_bufferedImage, l_newBufferedImage, l_g, (<- JR.div (<- JR.mul (<- JR.getField this "TWO_PIE") (JR.toD l_totalAngle)) (JV.double 360.0))])


def m_getRotatedImages_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_numberOfFrames : JV := (JR.asI (JR.arg jargs 1))
    let mut l_totalAngle : JV := (JR.asI (JR.arg jargs 2))
    let mut l_bufferedImageArray : JV := (<- JR.newArray "L" 1 #[l_numberOfFrames])
    let mut l_arc : JV := (JR.asD (<- JR.div (<- JR.mul ((<- JR.getField this "TWO_PIE")) (JR.toD l_totalAngle)) (JV.double 360.0)))
    let mut l_size : JV := (JR.asI (<- JR.alen l_bufferedImageArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_radians : JV := (JR.asD (<- JR.mul ((<- JR.div l_arc (JR.toD l_size))) (JR.toD l_index)))
            JR.aset l_bufferedImageArray l_index (<- JR.call this "getRotatedImageRadians_2" #[l_bufferedImage, l_radians])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_bufferedImageArray


def m_createSpriteImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImageArray : JV := (JR.arg jargs 0)
    let mut l_columns : JV := (JR.asI (JV.int 9))
    let mut l_rows : JV := (JR.asI (JV.int 0))
    let mut l_size : JV := (JR.asI (<- JR.alen l_bufferedImageArray))
    if JR.truth (<- JR.lt l_size l_columns) then
        l_columns := (JR.asI l_size)
        pure ()
    l_rows := (JR.asI ((<- JR.div l_size l_columns)))
    if JR.truth (<- JR.ne (<- JR.rem l_size l_columns) (JV.int 0)) then
        l_rows := (JR.inc l_rows)
        pure ()
    let mut l_firstBufferedImage : JV := (<- JR.aget l_bufferedImageArray (JV.int 0))
    let mut l_bufferedImage : JV := (<- JR.call (<- JR.getField this "imageUtil") "create_2" #[(<- JR.mul (<- JR.call l_firstBufferedImage "getWidth_1" #[JV.null]) l_columns), (<- JR.mul (<- JR.call l_firstBufferedImage "getHeight_1" #[JV.null]) l_rows)])
    let mut l_g : JV := (<- JR.call l_bufferedImage "createGraphics_0" #[])
    let mut l_columnIndex : JV := (JR.asI (JV.int 0))
    let mut l_rowIndex : JV := (JR.asI (JV.int 0))
    let mut l_nextBufferedImage : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            if JR.truth (<- JR.cand (<- JR.ne (<- JR.div l_index (JV.int 9)) (JV.int 0)) (do pure (<- JR.eq (<- JR.rem l_index (JV.int 9)) (JV.int 0)))) then
                l_rowIndex := (JR.inc l_rowIndex)
                l_columnIndex := (JR.asI (JV.int 0))
                pure ()
            l_nextBufferedImage := (<- JR.aget l_bufferedImageArray l_index)
            let _ := (<- JR.call l_g "drawImage_6" #[l_nextBufferedImage, (<- JR.mul (<- JR.call l_nextBufferedImage "getWidth_1" #[JV.null]) l_columnIndex), (<- JR.mul (<- JR.call l_nextBufferedImage "getHeight_1" #[JV.null]) l_rowIndex), (<- JR.call l_nextBufferedImage "getWidth_1" #[JV.null]), (<- JR.call l_nextBufferedImage "getHeight_1" #[JV.null]), JV.null])
            l_columnIndex := (JR.inc l_columnIndex)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_g "dispose_0" #[])
    return l_bufferedImage


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageJ2SERotationUtil",
    javaName := "org.allbinary.media.image.ImageJ2SERotationUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageUtil", JV.null), ("imageJ2SEUtil", JV.null), ("TWO_PIE", (JV.double 0.0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getRotatedImage_2", #["Image", "int"], false, m_getRotatedImage_2), 
        ("getRotatedImageRadians_2", #["Image", "double"], false, m_getRotatedImageRadians_2), 
        ("drawRotatedImageRadians_4", #["Image", "BufferedImage", "Graphics2D", "double"], false, m_drawRotatedImageRadians_4), 
        ("rotateImage_3", #["Image", "BufferedImage", "int"], false, m_rotateImage_3), 
        ("createRotatedImage_3", #["Image", "BufferedImage", "int"], false, m_createRotatedImage_3), 
        ("getRotatedImages_3", #["Image", "int", "int"], false, m_getRotatedImages_3), 
        ("createSpriteImage_1", #["BufferedImageArr"], false, m_createSpriteImage_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageJ2SERotationUtil


