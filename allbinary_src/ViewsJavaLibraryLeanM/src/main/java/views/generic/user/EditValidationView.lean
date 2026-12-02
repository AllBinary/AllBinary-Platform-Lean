-- Generated Code Do Not Modify
-- package views.generic.user
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EditValidationView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_EditValidationView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.eq (<- JR.call (<- JR.callStatic "UserName" "getInstance_0" #[]) "isValid_1" #[(<- JR.call (<- JR.callInherited this "EditValidationView" "getWeblisketSession_0" #[]) "getUserName_0" #[])]) (JV.bool false)) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_EditValidationView") "putF_3" #[(JV.str "Failed to validate username"), this, (<- JR.getField (<- JR.getInherited this "EditValidationView" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        JR.setInherited this "EditValidationView" "user" (<- JR.call (<- JR.callStatic "UserEntityFactory" "getInstance_0" #[]) "getUser_1" #[(<- JR.call (<- JR.callInherited this "EditValidationView" "getWeblisketSession_0" #[]) "getUserName_0" #[])])
        if JR.truth (<- JR.eq (<- JR.getInherited this "EditValidationView" "user") JV.null) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_EditValidationView") "putF_3" #[(JV.str "User does not exist"), this, (<- JR.getField (<- JR.getInherited this "EditValidationView" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getInherited this "EditValidationView" "user") "isValid_0" #[]) (JV.bool false)) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_EditValidationView") "putF_3" #[(JV.str "User exists but is invalid - Probably manually modified"), this, (<- JR.getField (<- JR.getInherited this "EditValidationView" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_EditValidationView") "put_4" #[(JV.str "Failed to validate"), this, (<- JR.getField (<- JR.getInherited this "EditValidationView" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if JR.truth (<- JR.eq (<- JR.call (<- JR.callStatic "UserName" "getInstance_0" #[]) "isValid_1" #[(<- JR.call (<- JR.callInherited this "EditValidationView" "getWeblisketSession_0" #[]) "getUserName_0" #[])]) (JV.bool false)) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_EditValidationView") "putF_3" #[(JV.str "Failed to validate username"), this, (JV.str "validationInfo()")])
                pure ()
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Session User Name is not valid - Your session data has been logged!")])
            pure ()
        if JR.truth (<- JR.eq (<- JR.getInherited this "EditValidationView" "user") JV.null) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_EditValidationView") "putF_3" #[(JV.str "User does not exist"), this, (<- JR.getField (<- JR.getInherited this "EditValidationView" "commonStrings") "IS_VALID")])
                pure ()
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "User profile does not exist - Your session data has been logged!")])
            pure ()
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getInherited this "EditValidationView" "user") "isValid_0" #[]) (JV.bool false)) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_EditValidationView") "putF_3" #[(JV.str "User exists but is invalid - Probably manually modified"), this, (<- JR.getField (<- JR.getInherited this "EditValidationView" "commonStrings") "IS_VALID")])
                pure ()
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getInherited this "EditValidationView" "user") "validationInfo_0" #[])])
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_EditValidationView") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Getting Validation Info")
        else
            throw jex1
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "UserView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "UserView" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "EditValidationView",
    javaName := "views.generic.user.EditValidationView",
    super := "UserView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("logUtil_EditValidationView", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_EditValidationView


