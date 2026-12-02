-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImagePersistanceUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImagePersistanceUtil" "instance" (<- JR.new "ImagePersistanceUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImagePersistanceUtil" "instance")


def m_saveWithBatik_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_bufferedImage : JV := (JR.arg jargs 1)
    let mut l_batikPNGImageWriter : JV := (<- JR.new "PNGImageWriter" #[])
    let mut l_fileOutputStream : JV := (<- JR.callStatic "AbFileOutputStream" "createFromAbFile_1" #[l_file])
    try
        let _ := (<- JR.call l_batikPNGImageWriter "writeImage_2" #[l_bufferedImage, l_fileOutputStream])
        pure ()
    finally
        let _ := (<- JR.call l_fileOutputStream "flush_0" #[])
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_fileOutputStream])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Wrote Image: ") (<- JR.call l_file "getAbsolutePath_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "SAVE")])
    pure JV.null


def m_saveWithImageIO_2_String_BufferedImage (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filePath : JV := (JR.arg jargs 0)
    let mut l_bufferedImage : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "saveWithImageIO_2" #[(<- JR.new "File" #[l_filePath]), l_bufferedImage])
    pure JV.null


def m_saveWithImageIO_2_File_BufferedImage (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_bufferedImage : JV := (JR.arg jargs 1)
    let mut l_writer : JV := JV.null
    let mut l_ios : JV := JV.null
    try
        let mut l_iter : JV := (<- JR.callStatic "ImageIO" "getImageWritersByFormatName_1" #[(JV.str "jpeg")])
        if JR.truth (JR.not (<- JR.call l_iter "hasNext_0" #[])) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Unable to save image to jpeg file type."), this, (<- JR.getField (<- JR.getField this "commonStrings") "SAVE")])
            return JV.null
        l_writer := (<- JR.call l_iter "next_0" #[])
        l_ios := (<- JR.callStatic "ImageIO" "createImageOutputStream_1" #[l_file])
        let _ := (<- JR.call l_writer "setOutput_1" #[l_ios])
        let mut l_iwp : JV := (<- JR.call l_writer "getDefaultWriteParam_0" #[])
        let _ := (<- JR.call l_iwp "setCompressionMode_1" #[(<- JR.getStatic "ImageWriteParam" "MODE_EXPLICIT")])
        let _ := (<- JR.call l_iwp "setCompressionQuality_1" #[(JV.float 0.95)])
        let _ := (<- JR.call l_writer "write_3" #[JV.null, (<- JR.new "IIOImage" #[l_bufferedImage, JV.null, JV.null]), l_iwp])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Wrote Image: ") (<- JR.call l_file "getAbsolutePath_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "SAVE")])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "SAVE"), l_e])
            pure ()
        else
            throw jex1
    finally
        try
            if JR.truth (<- JR.ne l_ios JV.null) then
                let _ := (<- JR.call l_ios "flush_0" #[])
                try
                    if JR.truth (<- JR.ne l_ios JV.null) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_ios "toString_0" #[]), l_ios, (<- JR.getField (<- JR.getField this "commonStrings") "CLOSE")])
                        let _ := (<- JR.call l_ios "close_0" #[])
                        pure ()
                    pure ()
                catch jex3 =>
                    if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
                        let mut l_e : JV := jex3
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), l_ios, (<- JR.getField (<- JR.getField this "commonStrings") "CLOSE"), l_e])
                        pure ()
                    else
                        throw jex3
                pure ()
            if JR.truth (<- JR.ne l_writer JV.null) then
                let _ := (<- JR.call l_writer "dispose_0" #[])
                pure ()
            pure ()
        catch jex2 =>
            if (<- JR.isInstanceOfAny jex2 #["IOException"]) then
                let mut l_e2 : JV := jex2
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "SAVE"), l_e2])
                pure ()
            else
                throw jex2
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImagePersistanceUtil",
    javaName := "org.allbinary.media.image.ImagePersistanceUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("saveWithBatik_2", #["AbFile", "BufferedImage"], false, m_saveWithBatik_2), 
        ("saveWithImageIO_2", #["String", "BufferedImage"], false, m_saveWithImageIO_2_String_BufferedImage), 
        ("saveWithImageIO_2", #["File", "BufferedImage"], false, m_saveWithImageIO_2_File_BufferedImage), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImagePersistanceUtil


