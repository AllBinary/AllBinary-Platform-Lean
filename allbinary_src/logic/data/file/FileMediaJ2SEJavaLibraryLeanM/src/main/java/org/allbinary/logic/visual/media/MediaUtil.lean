-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.media
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MediaUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "MediaUtil" "instance" (<- JR.new "MediaUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "MediaUtil" "instance")


def m_saveImageFile_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_originalImageFile : JV := (JR.arg jargs 0)
    let mut l_newImageFileName : JV := (JR.arg jargs 1)
    let mut l_category : JV := (JR.arg jargs 2)
    let mut l_mediaData : JV := (JR.arg jargs 3)
    let mut l_newWidth : JV := (JR.asI (JR.arg jargs 4))
    let mut l_newHeight : JV := (JR.asI (JR.arg jargs 5))
    if JR.truth (<- JR.cor (<- JR.eq l_originalImageFile JV.null) (do pure (JR.not (<- JR.call l_originalImageFile "isFile_0" #[])))) then
        throw (<- JR.new "Exception" #[(JV.str "Original Image File Does Not Exist.")])
    let mut l_bufferedImage : JV := (<- JR.callStatic "ImageIOUtil" "read_1" #[l_originalImageFile])
    if JR.truth (<- JR.eq l_bufferedImage JV.null) then
        throw (<- JR.new "Exception" #[(JV.str "Unable to find ImageReader for this file.")])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let mut l_hashMap : JV := (<- JR.callStatic "MediaUtil" "getImageBufferPropertyHashMap_1" #[l_bufferedImage])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Image Properties: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "saveImageFile()")])
        pure ()
    let mut l_imageFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.concat l_category l_newImageFileName)])
    let _ := (<- JR.call l_imageFile "createNewFile_0" #[])
    let mut l_imageUtil : JV := (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
    let mut l_newBufferedImage : JV := (<- JR.call l_imageUtil "createBufferedImageForSave_3" #[l_bufferedImage, l_newWidth, l_newHeight])
    let mut l_isWritten : JV := (<- JR.callStatic "ImageIOUtil" "write_3" #[l_newBufferedImage, (<- JR.call l_mediaData "getName_0" #[]), l_imageFile])
    if JR.truth (JR.not l_isWritten) then
        throw (<- JR.new "Exception" #[(JV.str "Unable to write.")])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let mut l_commonLabels : JV := (<- JR.callStatic "CommonLabels" "getInstance_0" #[])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Get Path: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_originalImageFile "getPath_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nNewImageFileName: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_newImageFileName])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nCategory: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_category])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nSave File Type: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_mediaData "getName_0" #[])])
        let _ := (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nNew")]) "append_1" #[(<- JR.getField l_commonLabels "WIDTH_LABEL")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_newWidth])
        let _ := (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nNew")]) "append_1" #[(<- JR.getField l_commonLabels "HEIGHT_LABEL")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_newHeight])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nFile Length: ")])
        let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(JR.toJ (<- JR.call l_originalImageFile "length_0" #[]))])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nNew File Length: ")])
        let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(JR.toJ (<- JR.call l_imageFile "length_0" #[]))])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "saveImageFile()")])
        pure ()
    pure JV.null


def m_getImageBufferPropertyHashMap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_propertyStringArray : JV := (<- JR.call l_bufferedImage "getPropertyNames_0" #[])
    if JR.truth (<- JR.ne l_propertyStringArray JV.null) then
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_propertyStringArray))) then break
                let mut l_propertyObject : JV := (<- JR.call l_bufferedImage "getProperty_1" #[(<- JR.aget l_propertyStringArray l_index)])
                let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.aget l_propertyStringArray l_index), (<- JR.call l_propertyObject "toString_0" #[])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    return l_hashMap


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MediaUtil",
    javaName := "org.allbinary.logic.visual.media.MediaUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("saveImageFile_6", #["AbFile", "String", "String", "MediaData", "int", "int"], false, m_saveImageFile_6), 
        ("getImageBufferPropertyHashMap_1", #["BufferedImage"], true, m_getImageBufferPropertyHashMap_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MediaUtil


