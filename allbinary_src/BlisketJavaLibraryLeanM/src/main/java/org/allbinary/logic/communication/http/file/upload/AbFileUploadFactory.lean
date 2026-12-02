-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.file.upload
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbFileUploadFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AbFileUploadFactory" "instance" (<- JR.new "AbFileUploadFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AbFileUploadFactory" "instance")


def m_getFileItemStreamList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_httpServletRequest : JV := (JR.arg jargs 0)
    try
        let mut l_fileUpload : JV := (<- JR.new "AbFileUpload" #[(<- JR.new "AbFileItemFactory" #[])])
        let mut l_iterator : JV := (<- JR.call l_fileUpload "getItemIterator_1" #[l_httpServletRequest])
        let mut l_items : JV := (<- JR.new "ArrayList" #[])
        repeat
            if !(JR.truth (<- JR.call l_iterator "hasNext_0" #[])) then break
            let mut l_fileItemStream : JV := (<- JR.call l_iterator "next_0" #[])
            let _ := (<- JR.callStatic "HttpFileUploadUtil" "log_1" #[l_fileItemStream])
            let mut l_fileItem : JV := (<- JR.new "AbFileItem" #[(<- JR.call l_fileItemStream "getName_0" #[]), (<- JR.call l_fileItemStream "getFieldName_0" #[]), (<- JR.call (<- JR.callStatic "FileItemUtil" "getInstance_0" #[]) "getBytes_1" #[l_fileItemStream])])
            let _ := (<- JR.call l_items "add_1" #[l_fileItem])
            pure ()
        return l_items
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "get()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_getFileItemList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_httpServletRequest : JV := (JR.arg jargs 0)
    try
        let mut l_abFileUpload : JV := (<- JR.new "AbFileUpload" #[(<- JR.new "AbFileItemFactory" #[])])
        return (<- JR.call l_abFileUpload "parseRequest_1" #[l_httpServletRequest])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "get()"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbFileUploadFactory",
    javaName := "org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getFileItemStreamList_1", #["HttpServletRequest"], false, m_getFileItemStreamList_1), 
        ("getFileItemList_1", #["HttpServletRequest"], false, m_getFileItemList_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbFileUploadFactory


