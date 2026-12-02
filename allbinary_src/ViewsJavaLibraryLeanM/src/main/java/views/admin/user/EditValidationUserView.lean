-- Generated Code Do Not Modify
-- package views.admin.user
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EditValidationUserView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_EditValidationUserView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.eq (<- JR.call (<- JR.callStatic "UserName" "getInstance_0" #[]) "isValid_1" #[(<- JR.getField this "userName")]) (JV.bool true)) then
            JR.setInherited this "EditValidationUserView" "user" (<- JR.call (<- JR.callStatic "UserEntityFactory" "getInstance_0" #[]) "getUser_1" #[(<- JR.getField this "userName")])
            if JR.truth (<- JR.eq (<- JR.getInherited this "EditValidationUserView" "user") JV.null) then
                return (JV.bool false)
            pure ()
        else
            return (JV.bool false)
        return (<- JR.call (<- JR.getInherited this "EditValidationUserView" "user") "isValid_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_EditValidationUserView") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField (<- JR.getInherited this "EditValidationUserView" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if JR.truth (<- JR.eq (<- JR.call (<- JR.callStatic "UserName" "getInstance_0" #[]) "isValid_1" #[(<- JR.getField this "userName")]) (JV.bool true)) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_EditValidationUserView") "putF_3" #[(JV.str "User Name is valid"), this, (JV.str "validationInfo()")])
                pure ()
            JR.setInherited this "EditValidationUserView" "user" (<- JR.call (<- JR.callStatic "UserEntityFactory" "getInstance_0" #[]) "getUser_1" #[(<- JR.getField this "userName")])
            if JR.truth (<- JR.eq (<- JR.getInherited this "EditValidationUserView" "user") JV.null) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "User does not exist.<br />")])
                return (<- JR.call l_stringBuffer "toString_0" #[])
            pure ()
        else
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "User Name is not valid.<br />")])
            return (<- JR.call l_stringBuffer "toString_0" #[])
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getInherited this "EditValidationUserView" "user") "isValid_0" #[]) (JV.bool false)) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_EditValidationUserView") "putF_3" #[(JV.str "User exists but is invalid - Probably manually modified"), this, (JV.str "validationInfo()")])
                pure ()
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "User data is not valid - Please call administrator.<br />")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getInherited this "EditValidationUserView" "user") "validationInfo_0" #[])])
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_EditValidationUserView") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Validating Form")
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
    let mut l_httpServletRequest : JV := (<- JR.call (<- JR.callInherited this "EditValidationUserView" "getPageContext_0" #[]) "getRequest_0" #[])
    let mut l_hashMap : JV := (<- JR.call (<- JR.new "RequestParams" #[l_httpServletRequest]) "toHashMap_0" #[])
    JR.setField this "userName" (<- JR.call (<- JR.new "UserName" #[l_hashMap]) "get_0" #[])
    pure this

initialize JR.registerClass {
    name := "EditValidationUserView",
    javaName := "views.admin.user.EditValidationUserView",
    super := "UserView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("logUtil_EditValidationUserView", JV.null), ("userName", JV.null)],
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

end jclass_EditValidationUserView


