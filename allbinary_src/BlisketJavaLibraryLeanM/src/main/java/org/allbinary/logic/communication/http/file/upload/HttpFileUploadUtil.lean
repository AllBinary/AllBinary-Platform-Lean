-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.file.upload
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HttpFileUploadUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "HttpFileUploadUtil" "instance" (<- JR.new "HttpFileUploadUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "HttpFileUploadUtil" "instance")


def m_isValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.ne l_anyType JV.null) (do pure (JR.not ((<- JR.instanceOf l_anyType "String"))))) then
        if JR.truth (<- JR.instanceOf l_anyType "FileItem") then
            return (JV.bool true)
        else
            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Object Not Instance Of FileItem but is: ") (<- JR.callStatic "ClassUtil" "viewAll_2" #[l_anyType, (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")]))])
        pure ()
    return (JV.bool false)


def m_log_1_FileItemStream (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileItem : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "FileItem Log:")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Content Type:")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fileItem "getContentType_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Field Name:")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fileItem "getFieldName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Name:")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fileItem "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Size:")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Not Calculated Yet")])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTP")]) then
        let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "HttpFileUploadUtil" "getInstance_0" #[]), (JV.str "log()")])
        pure ()
    pure JV.null


def m_log_1_FileItem (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileItem : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "FileItem Log:")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Content Type:")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fileItem "getContentType_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Field Name:")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fileItem "getFieldName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Name:")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fileItem "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Size:")])
    let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(JR.toJ (<- JR.call l_fileItem "getSize_0" #[]))])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "HttpFileUploadUtil" "getInstance_0" #[]), (JV.str "log()")])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "HttpFileUploadUtil",
    javaName := "org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isValid_1", #["Any"], false, m_isValid_1), 
        ("log_1", #["FileItemStream"], true, m_log_1_FileItemStream), 
        ("log_1", #["FileItem"], true, m_log_1_FileItem), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HttpFileUploadUtil


