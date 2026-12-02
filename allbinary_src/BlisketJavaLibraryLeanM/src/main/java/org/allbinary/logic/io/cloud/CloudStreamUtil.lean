-- Generated Code Do Not Modify
-- package org.allbinary.logic.io
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CloudStreamUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "CloudStreamUtil" "instance" (<- JR.new "CloudStreamUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "CloudStreamUtil" "instance")


def m_getFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_inputStream : JV := (<- JR.callStatic "AbFileInputStream" "createFromAbFile_1" #[l_file])
    let mut l_available : JV := (JR.asI (<- JR.call l_inputStream "available_0" #[]))
    if JR.truth (<- JR.gt l_available (JV.int 0)) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Cloud File Bytes: ") l_available), this, (JV.str "processRequest()")])
            pure ()
        pure ()
    return l_inputStream


def m_getFileAnyWhere_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_inputStream : JV := (<- JR.new "AbFileLocalInputStream" #[l_file])
    let mut l_available : JV := (JR.asI (<- JR.call l_inputStream "available_0" #[]))
    if JR.truth (<- JR.gt l_available (JV.int 0)) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Local File Bytes: ") l_available), this, (JV.str "processRequest()")])
            pure ()
        pure ()
    else
        l_inputStream := (<- JR.callStatic "AbFileInputStream" "createFromAbFile_1" #[l_file])
        l_available := (JR.asI (<- JR.call l_inputStream "available_0" #[]))
        if JR.truth (<- JR.gt l_available (JV.int 0)) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Cloud File Bytes: ") l_available), this, (JV.str "processRequest()")])
                pure ()
            pure ()
        pure ()
    return l_inputStream


def m_getFileLocal_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_inputStream : JV := (<- JR.new "AbFileLocalInputStream" #[l_file])
    let mut l_available : JV := (JR.asI (<- JR.call l_inputStream "available_0" #[]))
    if JR.truth (<- JR.gt l_available (JV.int 0)) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Local File Bytes: ") l_available), this, (JV.str "processRequest()")])
            pure ()
        pure ()
    return l_inputStream


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CloudStreamUtil",
    javaName := "org.allbinary.logic.io.CloudStreamUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getFile_1", #["AbFile"], false, m_getFile_1), 
        ("getFileAnyWhere_1", #["AbFile"], false, m_getFileAnyWhere_1), 
        ("getFileLocal_1", #["AbFile"], false, m_getFileLocal_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CloudStreamUtil


