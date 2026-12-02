-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImagesRatioUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "imageUtil" (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImagesRatioUtil" "instance" (<- JR.new "ImagesRatioUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImagesRatioUtil" "instance")


def m_isEqual_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImageArray : JV := (JR.arg jargs 0)
    let mut l_totalImages : JV := (JR.asI (JR.arg jargs 1))
    let mut l_end : JV := (JR.asI l_totalImages)
    if JR.truth (<- JR.lt (<- JR.alen l_bufferedImageArray) l_totalImages) then
        l_end := (JR.asI (<- JR.alen l_bufferedImageArray))
        pure ()
    let mut l_ratio : JV := (JR.asD ((<- JR.div (JR.toD (<- JR.call (<- JR.aget l_bufferedImageArray (JV.int 0)) "getWidth_0" #[])) (JR.toD (<- JR.call (<- JR.aget l_bufferedImageArray (JV.int 0)) "getHeight_0" #[])))))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.lt l_index l_end)) then break
            if JR.truth (<- JR.ne l_ratio ((<- JR.div (JR.toD (<- JR.call (<- JR.aget l_bufferedImageArray l_index) "getWidth_0" #[])) (JR.toD (<- JR.call (<- JR.aget l_bufferedImageArray l_index) "getHeight_0" #[]))))) then
                return (JV.bool false)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool true)


def m_getAverage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImageArray : JV := (JR.arg jargs 0)
    let mut l_totalImages : JV := (JR.asI (JR.arg jargs 1))
    let mut l_ratio : JV := (JR.asD (JV.double 0.0))
    let mut l_end : JV := (JR.asI l_totalImages)
    if JR.truth (<- JR.lt (<- JR.alen l_bufferedImageArray) l_totalImages) then
        l_end := (JR.asI (<- JR.alen l_bufferedImageArray))
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_end)) then break
            l_ratio := (JR.castLike l_ratio (<- JR.add l_ratio ((<- JR.div (JR.toD (<- JR.call (<- JR.aget l_bufferedImageArray l_index) "getWidth_0" #[])) (JR.toD (<- JR.call (<- JR.aget l_bufferedImageArray l_index) "getHeight_0" #[]))))))
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JR.asD ((<- JR.div l_ratio (JR.toD l_end))))


def m_fudge_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_ratio : JV := (JR.asD (JR.arg jargs 1))
    let mut l_imageRatio : JV := (JR.asD ((<- JR.div (JR.toD (<- JR.call l_bufferedImage "getWidth_0" #[])) (JR.toD (<- JR.call l_bufferedImage "getHeight_0" #[])))))
    let mut l_point : JV := (<- JR.new "Point" #[])
    let mut l_newHeight : JV := (JR.asI (<- JR.call l_bufferedImage "getHeight_0" #[]))
    let mut l_newWidth : JV := (JR.asI (<- JR.call l_bufferedImage "getWidth_0" #[]))
    if JR.truth (<- JR.gt l_ratio l_imageRatio) then
        l_newWidth := (JR.asI (JR.toI ((<- JR.mul (JR.toD (<- JR.call l_bufferedImage "getHeight_0" #[])) l_ratio))))
        JR.setField l_point "x" (JR.asI (<- JR.div ((<- JR.sub l_newWidth (<- JR.call l_bufferedImage "getWidth_0" #[]))) (JV.int 2)))
        pure ()
    else
        l_newHeight := (JR.asI (JR.toI ((<- JR.div (JR.toD (<- JR.call l_bufferedImage "getWidth_0" #[])) l_ratio))))
        JR.setField l_point "y" (JR.asI (<- JR.div ((<- JR.sub l_newHeight (<- JR.call l_bufferedImage "getHeight_0" #[]))) (JV.int 2)))
        pure ()
    let mut l_commonLabels : JV := (<- JR.callStatic "CommonLabels" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.getField l_commonLabels "WIDTH_LABEL") (<- JR.call l_bufferedImage "getWidth_0" #[])) (JV.str " newWidth: ")) l_newWidth) (<- JR.getField l_commonLabels "HEIGHT_LABEL")) (<- JR.call l_bufferedImage "getHeight_0" #[])) (JV.str " newHeight: ")) l_newHeight) (JV.str " needed ratio: ")) ((<- JR.div (JR.toD l_newWidth) (JR.toD l_newHeight)))), this, (JV.str "fudge")])
    let mut l_newBufferedImage : JV := (<- JR.call (<- JR.getField this "imageUtil") "create_2" #[l_newWidth, l_newHeight])
    let mut l_g : JV := (<- JR.call l_newBufferedImage "createGraphics_0" #[])
    if JR.truth (<- JR.gt (<- JR.getField l_point "x") (JV.int 0)) then
        let mut l_firstColumnBufferedImage : JV := (<- JR.call l_bufferedImage "getSubimage_4" #[(JV.int 0), (JV.int 0), (JV.int 1), (<- JR.call l_bufferedImage "getHeight_0" #[])])
        let mut l_lastColumnBufferedImage : JV := (<- JR.call l_bufferedImage "getSubimage_4" #[(<- JR.sub (<- JR.call l_bufferedImage "getWidth_0" #[]) (JV.int 1)), (JV.int 0), (JV.int 1), (<- JR.call l_bufferedImage "getHeight_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Draw some columns to fill in gap"), this, (JV.str "fudge")])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.getField l_point "x"))) then break
                let _ := (<- JR.call l_g "drawImage_4" #[l_firstColumnBufferedImage, l_index, (JV.int 0), JV.null])
                let _ := (<- JR.call l_g "drawImage_4" #[l_lastColumnBufferedImage, (<- JR.sub l_newWidth l_index), (JV.int 0), JV.null])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    if JR.truth (<- JR.gt (<- JR.getField l_point "y") (JV.int 0)) then
        let mut l_firstRowBufferedImage : JV := (<- JR.call l_bufferedImage "getSubimage_4" #[(JV.int 0), (JV.int 0), (<- JR.call l_bufferedImage "getWidth_0" #[]), (JV.int 1)])
        let mut l_lastRowBufferedImage : JV := (<- JR.call l_bufferedImage "getSubimage_4" #[(JV.int 0), (<- JR.sub (<- JR.call l_bufferedImage "getHeight_0" #[]) (JV.int 1)), (<- JR.call l_bufferedImage "getWidth_0" #[]), (JV.int 1)])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Draw some rows to fill in gap"), this, (JV.str "fudge")])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.getField l_point "y"))) then break
                let _ := (<- JR.call l_g "drawImage_4" #[l_firstRowBufferedImage, (JV.int 0), l_index, JV.null])
                let _ := (<- JR.call l_g "drawImage_4" #[l_lastRowBufferedImage, (JV.int 0), (<- JR.sub l_newHeight l_index), JV.null])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.call l_g "drawImage_6" #[l_bufferedImage, (<- JR.getField l_point "x"), (<- JR.getField l_point "y"), (<- JR.call l_bufferedImage "getWidth_0" #[]), (<- JR.call l_bufferedImage "getHeight_0" #[]), JV.null])
    return l_newBufferedImage


def m_fudge_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImageArray : JV := (JR.arg jargs 0)
    let mut l_totalImages : JV := (JR.asI (JR.arg jargs 1))
    let mut l_ratio : JV := (JR.asD (JR.arg jargs 2))
    let mut l_end : JV := (JR.asI l_totalImages)
    if JR.truth (<- JR.lt (<- JR.alen l_bufferedImageArray) l_totalImages) then
        l_end := (JR.asI (<- JR.alen l_bufferedImageArray))
        pure ()
    let mut l_fudgedBufferedImageArray : JV := (<- JR.newArray "L" 1 #[l_end])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_end)) then break
            JR.aset l_fudgedBufferedImageArray l_index (<- JR.call this "fudge_2" #[(<- JR.aget l_bufferedImageArray l_index), l_ratio])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_fudgedBufferedImageArray


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImagesRatioUtil",
    javaName := "org.allbinary.media.image.ImagesRatioUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("imageUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isEqual_2", #["BufferedImageArr", "int"], false, m_isEqual_2), 
        ("getAverage_2", #["BufferedImageArr", "int"], false, m_getAverage_2), 
        ("fudge_2", #["BufferedImage", "double"], false, m_fudge_2), 
        ("fudge_3", #["BufferedImageArr", "int", "double"], false, m_fudge_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImagesRatioUtil


