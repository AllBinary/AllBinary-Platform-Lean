-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.file.upload.media
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UploadMediaSingleton

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getStatic "UploadMediaSingleton" "uploadMedia") JV.null) then
        JR.setStatic "UploadMediaSingleton" "uploadMedia" (<- JR.new "UploadMediaSingleton" #[])
        pure ()
    return (<- JR.getStatic "UploadMediaSingleton" "uploadMedia")


def m_isReaderSupported_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mediaFileType : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "readerFileTypesHashMap") "containsKey_1" #[l_mediaFileType])


def m_isWriterSupported_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mediaFileType : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "readerFileTypesHashMap") "containsKey_1" #[l_mediaFileType])


def m_isSupported_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mediaFileType : JV := (JR.arg jargs 0)
    return (<- JR.cand (<- JR.call this "isReaderSupported_1" #[l_mediaFileType]) (do pure (<- JR.call this "isWriterSupported_1" #[l_mediaFileType])))


def m_isMedia_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mediaFileType : JV := (JR.arg jargs 0)
    let mut l_aMediaType : JV := (JR.arg jargs 1)
    return (<- JR.cand (<- JR.call this "isReaderMedia_2" #[l_mediaFileType, l_aMediaType]) (do pure (<- JR.call this "isWriterMedia_2" #[l_mediaFileType, l_aMediaType])))


def m_isReaderMedia_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mediaFileType : JV := (JR.arg jargs 0)
    let mut l_aMediaType : JV := (JR.arg jargs 1)
    return (<- JR.call this "isMedia_3" #[l_mediaFileType, l_aMediaType, (<- JR.getField this "readerFileTypesHashMap")])


def m_isWriterMedia_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mediaFileType : JV := (JR.arg jargs 0)
    let mut l_aMediaType : JV := (JR.arg jargs 1)
    return (<- JR.call this "isMedia_3" #[l_mediaFileType, l_aMediaType, (<- JR.getField this "writerFileTypesHashMap")])


def m_isMedia_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mediaFileType : JV := (JR.arg jargs 0)
    let mut l_aMediaType : JV := (JR.arg jargs 1)
    let mut l_hashMap : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.call l_hashMap "containsKey_1" #[l_mediaFileType]) then
        let mut l_mediaType : JV := (<- JR.call l_hashMap "get_1" #[l_mediaFileType])
        if JR.truth (<- JR.eq (<- JR.call l_mediaType "compareTo_1" #[l_aMediaType]) (JV.int 0)) then
            return (JV.bool true)
        else
            return (JV.bool false)
        pure ()
    else
        return (JV.bool false)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "readerFileTypesHashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    JR.setField this "writerFileTypesHashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_hashMap : JV := (<- JR.callStatic "MediaData" "toHashMap_0" #[])
    let mut l_set : JV := (<- JR.call l_hashMap "keySet_0" #[])
    let mut l_mediaDataNameArray : JV := (<- JR.call l_set "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_mediaDataNameArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_mediaDataName : JV := (<- JR.aget l_mediaDataNameArray l_index)
            let mut l_mediaData : JV := (<- JR.call l_hashMap "get_1" #[l_mediaDataName])
            let _ := (<- JR.call (<- JR.getField this "readerFileTypesHashMap") "put_2" #[(<- JR.call l_mediaData "getName_0" #[]), (<- JR.call l_mediaData "getType_0" #[])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_mediaIOUtil : JV := (<- JR.callStatic "MediaIOUtil" "getInstance_0" #[])
    let mut l_RESIZABLE_MEDIA : JV := (<- JR.getField (<- JR.callStatic "MediaTypeData" "getInstance_0" #[]) "RESIZABLE_MEDIA")
    let mut l_readerFileTypes : JV := (<- JR.call l_mediaIOUtil "getReaderFormatNames_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_readerFileTypes))) then break
            let _ := (<- JR.call (<- JR.getField this "readerFileTypesHashMap") "put_2" #[(<- JR.aget l_readerFileTypes l_index), l_RESIZABLE_MEDIA])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_writerFileTypes : JV := (<- JR.call l_mediaIOUtil "getWriterFormatNames_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_writerFileTypes))) then break
            let _ := (<- JR.call (<- JR.getField this "writerFileTypesHashMap") "put_2" #[(<- JR.aget l_writerFileTypes l_index), l_RESIZABLE_MEDIA])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Supported Media Readers: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "readerFileTypesHashMap") "toString_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Writers: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "writerFileTypesHashMap") "toString_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "UploadMediaSingleton",
    javaName := "org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("readerFileTypesHashMap", JV.null), ("writerFileTypesHashMap", JV.null)],
    statics := #[("uploadMedia", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isReaderSupported_1", #["String"], false, m_isReaderSupported_1), 
        ("isWriterSupported_1", #["String"], false, m_isWriterSupported_1), 
        ("isSupported_1", #["String"], false, m_isSupported_1), 
        ("isMedia_2", #["String", "String"], false, m_isMedia_2), 
        ("isReaderMedia_2", #["String", "String"], false, m_isReaderMedia_2), 
        ("isWriterMedia_2", #["String", "String"], false, m_isWriterMedia_2), 
        ("isMedia_3", #["String", "String", "HashMap"], false, m_isMedia_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UploadMediaSingleton


