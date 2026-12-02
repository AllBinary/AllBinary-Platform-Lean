-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison.motion
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MotionRectanglesImageInputOutput

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "NUMBER_OF_IMAGES" (JR.asI (JV.int 1))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_save_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_motionRectanglesResultsFrameCacheable : JV := (<- JR.call ((<- JR.callStatic "AllMotionRectanglesResultsCacheSingleton" "getInstance_0" #[])) "get_1" #[l_frame])
    if JR.truth (<- JR.ne l_motionRectanglesResultsFrameCacheable JV.null) then
        let mut l_motionRectangles : JV := (<- JR.call l_motionRectanglesResultsFrameCacheable "getMotionRectangles_0" #[])
        let _ := (<- JR.call this "save_2" #[l_motionRectangles, l_frame])
        l_motionRectanglesResultsFrameCacheable := (<- JR.call ((<- JR.callStatic "ConsolidatedMotionRectanglesResultsCacheSingleton" "getInstance_0" #[])) "get_1" #[l_frame])
        l_motionRectangles := (<- JR.call l_motionRectanglesResultsFrameCacheable "getMotionRectangles_0" #[])
        let _ := (<- JR.call this "save_2" #[l_motionRectangles, l_frame])
        l_motionRectanglesResultsFrameCacheable := (<- JR.call ((<- JR.callStatic "ConstrainedMotionRectanglesResultsCacheSingleton" "getInstance_0" #[])) "get_1" #[l_frame])
        l_motionRectangles := (<- JR.call l_motionRectanglesResultsFrameCacheable "getMotionRectangles_0" #[])
        let _ := (<- JR.call this "save_2" #[l_motionRectangles, l_frame])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "No Motion Rectangle Results for Frame: ") l_frame), this, (<- JR.getField l_commonStrings "SAVE")])
        pure ()
    pure JV.null


def m_save_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionRectangles : JV := (JR.arg jargs 0)
    let mut l_frame : JV := (JR.arg jargs 1)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_filePathStringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(<- JR.getStatic "ImageOutputData" "SAVE_PATH")])
    let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(<- JR.callStatic "LongUtil" "fillIn_1" #[(<- JR.call l_frame "toString_0" #[])])])
    let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(JV.str "_")])
    let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(<- JR.call l_motionRectangles "getName_0" #[])])
    let mut l_filePathStringBuffer1 : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_filePathStringBuffer1 "append_1" #[(<- JR.call l_filePathStringBuffer "toString_0" #[])])
    let _ := (<- JR.call l_filePathStringBuffer1 "append_1" #[(JV.str "_1")])
    let _ := (<- JR.call l_filePathStringBuffer1 "append_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "MediaDataFactory" "getInstance_0" #[]) "JPG") "getExtension_0" #[])])
    let mut l_filePathStringBuffer2 : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_filePathStringBuffer2 "append_1" #[(<- JR.call l_filePathStringBuffer "toString_0" #[])])
    let _ := (<- JR.call l_filePathStringBuffer2 "append_1" #[(JV.str "_2")])
    let _ := (<- JR.call l_filePathStringBuffer2 "append_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "MediaDataFactory" "getInstance_0" #[]) "JPG") "getExtension_0" #[])])
    let mut l_filePathStringBuffer3 : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_filePathStringBuffer3 "append_1" #[(<- JR.call l_filePathStringBuffer "toString_0" #[])])
    let _ := (<- JR.call l_filePathStringBuffer3 "append_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "MediaDataFactory" "getInstance_0" #[]) "JPG") "getExtension_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Motion Image File Path 1: ") (<- JR.call l_filePathStringBuffer1 "toString_0" #[])), this, (<- JR.getField l_commonStrings "SAVE")])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Motion Image File Path 2: ") (<- JR.call l_filePathStringBuffer2 "toString_0" #[])), this, (<- JR.getField l_commonStrings "SAVE")])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Motion Image File Path 2: ") (<- JR.call l_filePathStringBuffer3 "toString_0" #[])), this, (<- JR.getField l_commonStrings "SAVE")])
    let mut l_bufferedImageCacheables : JV := (<- JR.newArray "L" 1 #[(<- JR.getField this "NUMBER_OF_IMAGES")])
    let mut l_imageComparisonInfo : JV := (<- JR.call l_motionRectangles "getImageComparisonResult_0" #[])
    let mut l_originalBufferedImage : JV := (<- JR.aget (<- JR.call l_imageComparisonInfo "getBufferedImages_0" #[]) (JV.int 0))
    let mut l_bufferedImageInfo : JV := (<- JR.callStatic "BufferedImageInfoFactory" "getInstance_3" #[(<- JR.getField l_imageComparisonInfo "imageWidth"), (<- JR.getField l_imageComparisonInfo "imageHeight"), (<- JR.call l_originalBufferedImage "getType_0" #[])])
    let mut l_poolInterface : JV := (<- JR.callStatic "BufferedImagePoolSingleton" "getInstance_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.getField this "NUMBER_OF_IMAGES"))) then break
            JR.aset l_bufferedImageCacheables l_index (<- JR.call l_poolInterface "remove_1" #[l_bufferedImageInfo])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.call (<- JR.aget l_bufferedImageCacheables (JV.int 0)) "getBufferedImage_0" #[]) "setData_1" #[(<- JR.call (<- JR.aget (<- JR.call l_imageComparisonInfo "getBufferedImages_0" #[]) (JV.int 1)) "getData_0" #[])])
    if JR.truth (<- JR.gt (<- JR.getField this "NUMBER_OF_IMAGES") (JV.int 1)) then
        let _ := (<- JR.call (<- JR.call (<- JR.aget l_bufferedImageCacheables (JV.int 1)) "getBufferedImage_0" #[]) "setData_1" #[(<- JR.call (<- JR.aget (<- JR.call l_imageComparisonInfo "getBufferedImages_0" #[]) (JV.int 1)) "getData_0" #[])])
        pure ()
    let mut l_bufferedImageGraphicsArray : JV := JV.null
    l_bufferedImageGraphicsArray := (<- JR.newArray "L" 1 #[(<- JR.getField this "NUMBER_OF_IMAGES")])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.getField this "NUMBER_OF_IMAGES"))) then break
            JR.aset l_bufferedImageGraphicsArray l_index (<- JR.call (<- JR.call (<- JR.aget l_bufferedImageCacheables l_index) "getBufferedImage_0" #[]) "getGraphics_0" #[])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_rectangelList : JV := (<- JR.call l_motionRectangles "getVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_rectangelList "size_0" #[]))
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index2 l_size)) then break
            let mut l_motionRectangle : JV := (<- JR.call l_rectangelList "get_1" #[l_index2])
            let mut l_rectangle : JV := (<- JR.call l_motionRectangle "getRectangle_0" #[])
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index (<- JR.getField this "NUMBER_OF_IMAGES"))) then break
                    let _ := (<- JR.call (<- JR.aget l_bufferedImageGraphicsArray l_index) "setColor_1" #[(<- JR.getStatic "Color" "ORANGE")])
                    let _ := (<- JR.call (<- JR.aget l_bufferedImageGraphicsArray l_index) "drawRect_4" #[(<- JR.getField l_rectangle "x"), (<- JR.getField l_rectangle "y"), (<- JR.getField l_rectangle "width"), (<- JR.getField l_rectangle "height")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    let mut l_imagePersistanceUtil : JV := (<- JR.callStatic "ImagePersistanceUtil" "getInstance_0" #[])
    if JR.truth (<- JR.gt (<- JR.getField this "NUMBER_OF_IMAGES") (JV.int 1)) then
        let _ := (<- JR.call l_imagePersistanceUtil "saveWithImageIO_2" #[(<- JR.call l_filePathStringBuffer1 "toString_0" #[]), (<- JR.call (<- JR.aget l_bufferedImageCacheables (JV.int 1)) "getBufferedImage_0" #[])])
        pure ()
    let _ := (<- JR.call l_imagePersistanceUtil "saveWithImageIO_2" #[(<- JR.call l_filePathStringBuffer2 "toString_0" #[]), (<- JR.call (<- JR.aget l_bufferedImageCacheables (JV.int 0)) "getBufferedImage_0" #[])])
    if JR.truth (<- JR.gt (<- JR.getField this "NUMBER_OF_IMAGES") (JV.int 2)) then
        let _ := (<- JR.call l_imagePersistanceUtil "saveWithImageIO_2" #[(<- JR.call l_filePathStringBuffer3 "toString_0" #[]), (<- JR.call (<- JR.aget l_bufferedImageCacheables (JV.int 2)) "getBufferedImage_0" #[])])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MotionRectanglesImageInputOutput",
    javaName := "org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput",
    super := "Object",
    interfaces := #["ImageIOInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("NUMBER_OF_IMAGES", (JV.int 0))],
    statics := #[],
    methods := #[
        ("save_1", #["Long"], false, m_save_1), 
        ("save_2", #["MotionRectangles", "Long"], false, m_save_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MotionRectanglesImageInputOutput


