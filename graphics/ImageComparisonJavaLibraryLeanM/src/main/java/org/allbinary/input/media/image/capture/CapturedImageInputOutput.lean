-- Generated Code Do Not Modify
-- package org.allbinary.input.media.image.capture
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CapturedImageInputOutput

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_save_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_capturedBufferedImageCacheable : JV := ((<- JR.call ((<- JR.callStatic "CapturedBufferedImagesCacheSingleton" "getInstance_0" #[])) "get_1" #[l_frame]))
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[((<- JR.concat (JV.str "Saving: ") (<- JR.call l_capturedBufferedImageCacheable "toString_0" #[]))), this, (<- JR.getField l_commonStrings "SAVE")])
    let _ := (<- JR.call this "save_2" #[(<- JR.call l_capturedBufferedImageCacheable "getBufferedImage_0" #[]), l_frame])
    pure JV.null


def m_save_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_frame : JV := (JR.arg jargs 1)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_imageUtil : JV := (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
    let mut l_filePathStringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(<- JR.getStatic "ImageOutputData" "SAVE_PATH")])
    let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(<- JR.callStatic "LongUtil" "fillIn_1" #[(<- JR.call l_frame "toString_0" #[])])])
    let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "MediaDataFactory" "getInstance_0" #[]) "JPG") "getExtension_0" #[])])
    let mut l_filePath : JV := (<- JR.call l_filePathStringBuffer "toString_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[((<- JR.concat (<- JR.concat (JV.str "Image File Path: ") l_filePath) (<- JR.call l_imageUtil "toString_1" #[l_bufferedImage]))), this, (<- JR.getField l_commonStrings "SAVE")])
    let mut l_imagePersistanceUtil : JV := (<- JR.callStatic "ImagePersistanceUtil" "getInstance_0" #[])
    let _ := (<- JR.call l_imagePersistanceUtil "saveWithImageIO_2" #[l_filePath, l_bufferedImage])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CapturedImageInputOutput",
    javaName := "org.allbinary.input.media.image.capture.CapturedImageInputOutput",
    super := "Object",
    interfaces := #["ImageIOInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("save_1", #["Long"], false, m_save_1), 
        ("save_2", #["BufferedImage", "Long"], false, m_save_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CapturedImageInputOutput


