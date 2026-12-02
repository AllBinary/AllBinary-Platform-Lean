-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ComparisonImageInputOutput

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_save_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    if JR.truth (<- JR.gt l_frame (JV.int 0)) then
        let mut l_imageComparisonResultFrameCacheable : JV := (<- JR.call ((<- JR.callStatic "ImageComparisonResultCacheSingleton" "getInstance_0" #[])) "get_1" #[l_frame])
        if JR.truth (<- JR.ne l_imageComparisonResultFrameCacheable JV.null) then
            let mut l_imageComparisonResult : JV := (<- JR.call l_imageComparisonResultFrameCacheable "getImageComparisonResult_0" #[])
            let _ := (<- JR.call this "save_2" #[l_imageComparisonResult, (<- JR.call l_imageComparisonResultFrameCacheable "getFrame_0" #[])])
            pure ()
        else
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Comparison Results Not Available for Output: ") l_frame), this, (<- JR.getField l_commonStrings "SAVE")])
            pure ()
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "No Comparison Results: for first frame: ") l_frame), this, (<- JR.getField l_commonStrings "SAVE")])
        pure ()
    pure JV.null


def m_save_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageComparisonResult : JV := (JR.arg jargs 0)
    let mut l_frame : JV := (JR.arg jargs 1)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_filePathStringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(<- JR.getStatic "ImageOutputData" "SAVE_PATH")])
    let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(<- JR.callStatic "LongUtil" "fillIn_1" #[(<- JR.call l_frame "toString_0" #[])])])
    let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(<- JR.getStatic "ComparisonImageInputOutput" "ROOT_NAME")])
    let mut l_filePathStringBuffer1 : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_filePathStringBuffer1 "append_1" #[(<- JR.call l_filePathStringBuffer "toString_0" #[])])
    let _ := (<- JR.call l_filePathStringBuffer1 "append_1" #[(JV.str "_1")])
    let _ := (<- JR.call l_filePathStringBuffer1 "append_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "MediaDataFactory" "getInstance_0" #[]) "JPG") "getExtension_0" #[])])
    let mut l_filePath1 : JV := (<- JR.call l_filePathStringBuffer1 "toString_0" #[])
    let mut l_filePathStringBuffer2 : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_filePathStringBuffer2 "append_1" #[(<- JR.call l_filePathStringBuffer "toString_0" #[])])
    let _ := (<- JR.call l_filePathStringBuffer2 "append_1" #[(JV.str "_2")])
    let _ := (<- JR.call l_filePathStringBuffer2 "append_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "MediaDataFactory" "getInstance_0" #[]) "JPG") "getExtension_0" #[])])
    let mut l_filePath2 : JV := (<- JR.call l_filePathStringBuffer2 "toString_0" #[])
    let mut l_bufferedImageCacheables : JV := (<- JR.callStatic "ChangedPixelsUtil" "generateBufferedImageChacheables_1" #[l_imageComparisonResult])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Comparison Image File Path 1: ") l_filePath1), this, (<- JR.getField l_commonStrings "SAVE")])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Comparison Image File Path 2: ") l_filePath2), this, (<- JR.getField l_commonStrings "SAVE")])
    let mut l_bufferedImageArray : JV := (<- JR.newArray "L" 1 #[(JV.int 2)])
    JR.aset l_bufferedImageArray (JV.int 0) (<- JR.call (<- JR.aget l_bufferedImageCacheables (JV.int 0)) "getBufferedImage_0" #[])
    JR.aset l_bufferedImageArray (JV.int 1) (<- JR.call (<- JR.aget l_bufferedImageCacheables (JV.int 1)) "getBufferedImage_0" #[])
    let mut l_imagePersistanceUtil : JV := (<- JR.callStatic "ImagePersistanceUtil" "getInstance_0" #[])
    let _ := (<- JR.call l_imagePersistanceUtil "saveWithImageIO_2" #[l_filePath1, (<- JR.aget l_bufferedImageArray (JV.int 0))])
    let _ := (<- JR.call l_imagePersistanceUtil "saveWithImageIO_2" #[l_filePath2, (<- JR.aget l_bufferedImageArray (JV.int 1))])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ComparisonImageInputOutput",
    javaName := "org.allbinary.media.image.comparison.ComparisonImageInputOutput",
    super := "Object",
    interfaces := #["ImageIOInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("ROOT_NAME", (JV.str "_Changed_"))],
    methods := #[
        ("save_1", #["Long"], false, m_save_1), 
        ("save_2", #["ImageComparisonResult", "Long"], false, m_save_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ComparisonImageInputOutput


