-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.file.upload
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbFileItem

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInputStream_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "IOException" #[(<- JR.getField (<- JR.getField this "commonStrings") "NOT_IMPLEMENTED")])


def m_getContentType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_isInMemory_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_getSize_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (JR.toJ (<- JR.alen (<- JR.getField this "byteArray"))))


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "byteArray")


def m_getString_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_encoding : JV := (JR.arg jargs 0)
    return (<- JR.new "String" #[(<- JR.getField this "byteArray"), l_encoding])


def m_getString_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.call (<- JR.callStatic "FileItemUtil" "getInstance_0" #[]) "getString_1" #[(<- JR.getField this "byteArray")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getString"), l_e])
                pure ()
            return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
        else
            throw jex0
    pure JV.null


def m_write_1_File (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    throw (<- JR.new "Exception" #[(<- JR.getField (<- JR.getField this "commonStrings") "NOT_IMPLEMENTED")])


def m_write_1_AbFile (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    throw (<- JR.new "Exception" #[(<- JR.getField (<- JR.getField this "commonStrings") "NOT_IMPLEMENTED")])


def m_delete_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.getField (<- JR.getField this "commonStrings") "NOT_IMPLEMENTED"), (JV.str "delete()")])
    pure JV.null


def m_getFieldName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "fieldName")


def m_setFieldName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    JR.setField this "fieldName" l_name
    pure JV.null


def m_isFormField_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "fieldName")]) then
        return (JV.bool false)
    else
        return (JV.bool true)
    pure JV.null


def m_setFormField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    pure JV.null


def m_getOutputStream_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "IOException" #[(<- JR.getField (<- JR.getField this "commonStrings") "NOT_IMPLEMENTED")])


def m_getHeaders_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[(<- JR.getField (<- JR.getField this "commonStrings") "NOT_IMPLEMENTED")])


def m_setHeaders_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fih : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[(<- JR.getField (<- JR.getField this "commonStrings") "NOT_IMPLEMENTED")])


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_fieldName : JV := (JR.arg jargs 1)
    let mut l_byteArray : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    JR.setField this "fieldName" l_fieldName
    JR.setField this "byteArray" l_byteArray
    pure this

initialize JR.registerClass {
    name := "AbFileItem",
    javaName := "org.allbinary.logic.communication.http.file.upload.AbFileItem",
    super := "Object",
    interfaces := #["FileItem"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("name", JV.null), ("fieldName", JV.null), ("byteArray", JV.null)],
    statics := #[],
    methods := #[
        ("getInputStream_0", #[], false, m_getInputStream_0), 
        ("getContentType_0", #[], false, m_getContentType_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("isInMemory_0", #[], false, m_isInMemory_0), 
        ("getSize_0", #[], false, m_getSize_0), 
        ("get_0", #[], false, m_get_0), 
        ("getString_1", #["String"], false, m_getString_1), 
        ("getString_0", #[], false, m_getString_0), 
        ("write_1", #["File"], false, m_write_1_File), 
        ("write_1", #["AbFile"], false, m_write_1_AbFile), 
        ("delete_0", #[], false, m_delete_0), 
        ("getFieldName_0", #[], false, m_getFieldName_0), 
        ("setFieldName_1", #["String"], false, m_setFieldName_1), 
        ("isFormField_0", #[], false, m_isFormField_0), 
        ("setFormField_1", #["boolean"], false, m_setFormField_1), 
        ("getOutputStream_0", #[], false, m_getOutputStream_0), 
        ("getHeaders_0", #[], false, m_getHeaders_0), 
        ("setHeaders_1", #["FileItemHeaders"], false, m_setHeaders_1), 
        ("jinit_3", #["String", "String", "byteArr"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbFileItem


