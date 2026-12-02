-- Generated Code Do Not Modify
-- package org.apache.commons.fileupload
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileItemUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "DEFAULT_CHARSET" (JV.str "ISO-8859-1")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FileItemUtil" "instance" (<- JR.new "FileItemUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "FileItemUtil" "instance")


def m_getString_1_byteArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_byteArray : JV := (JR.arg jargs 0)
    return (<- JR.new "String" #[l_byteArray, (<- JR.getField this "DEFAULT_CHARSET")])


def m_getString_1_FileItemStream (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileItem : JV := (JR.arg jargs 0)
    return (<- JR.new "String" #[(<- JR.call this "getBytes_1" #[l_fileItem]), (<- JR.getField this "DEFAULT_CHARSET")])


def m_getBytes_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileItem : JV := (JR.arg jargs 0)
    let mut l_streamUtil : JV := (<- JR.callStatic "StreamUtil" "getInstance_0" #[])
    let mut l_inputStream : JV := JV.null
    let mut l_outputStream : JV := JV.null
    try
        l_inputStream := (<- JR.call l_fileItem "openStream_0" #[])
        l_outputStream := (<- JR.new "ByteArrayOutputStream" #[])
        if JR.truth (<- JR.call l_fileItem "isFormField_0" #[]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "FileItemStream FieldName: ") (<- JR.call l_fileItem "getFieldName_0" #[])), this, (JV.str "write()")])
            pure ()
        else
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Uploaded File FieldName: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fileItem "getFieldName_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " name = ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fileItem "getName_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "write()")])
            pure ()
        l_outputStream := (<- JR.call l_streamUtil "get_3" #[l_inputStream, l_outputStream, (<- JR.newArray "B" 1 #[(JV.int 16384)])])
        return (<- JR.call l_outputStream "toByteArray_0" #[])
    finally
        let _ := (<- JR.call l_streamUtil "close_1" #[l_outputStream])
        let _ := (<- JR.call l_streamUtil "close_1" #[l_inputStream])
        pure ()
    pure JV.null


def m_write_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileItem : JV := (JR.arg jargs 0)
    let mut l_file : JV := (JR.arg jargs 1)
    let _ := (<- JR.call l_fileItem "write_1" #[(<- JR.callStatic "AbFileNativeUtil" "get_1" #[l_file])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FileItemUtil",
    javaName := "org.apache.commons.fileupload.FileItemUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("DEFAULT_CHARSET", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getString_1", #["byteArr"], false, m_getString_1_byteArr), 
        ("getString_1", #["FileItemStream"], false, m_getString_1_FileItemStream), 
        ("getBytes_1", #["FileItemStream"], false, m_getBytes_1), 
        ("write_2", #["FileItem", "AbFile"], false, m_write_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileItemUtil


