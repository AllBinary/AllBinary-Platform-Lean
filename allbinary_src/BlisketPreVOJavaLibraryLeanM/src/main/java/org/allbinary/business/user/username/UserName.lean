-- Generated Code Do Not Modify
-- package org.allbinary.business.user.username
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserName

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "UserName" "instance" (<- JR.new "UserName" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "UserName" "instance")


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.call this "isValid_1" #[(<- JR.getField this "userName")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate form"), this, (JV.str "isUserNameValid()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userName")


def m_isValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aUserName : JV := (JR.arg jargs 0)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    try
        let mut l_booleanFactory : JV := (<- JR.callStatic "BooleanFactory" "getInstance_0" #[])
        let mut l_valid : JV := (<- JR.getField l_booleanFactory "TRUE")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VALIDATION")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "UserName: ") l_aUserName), this, (<- JR.getField l_commonStrings "IS_VALID")])
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidRequired_3" #[l_aUserName, (JV.int 5), (<- JR.getStatic "UserData" "MAXLEN")])) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VALIDATION")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "UserName is invalid"), this, (<- JR.getField l_commonStrings "IS_VALID")])
                pure ()
            l_valid := (<- JR.getField l_booleanFactory "FALSE")
            pure ()
        return l_valid
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField l_commonStrings "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_getValidationInfo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aUserName : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidRequired_3" #[l_aUserName, (JV.int 5), (<- JR.getStatic "UserData" "MAXLEN")])) then
        return (JV.str "Please enter a User Name with more than 5 characters.<br/>")
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "userName" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "UserData" "USERNAME")])
    pure this

initialize JR.registerClass {
    name := "UserName",
    javaName := "org.allbinary.business.user.username.UserName",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("userName", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("get_0", #[], false, m_get_0), 
        ("isValid_1", #["String"], false, m_isValid_1), 
        ("getValidationInfo_1", #["String"], true, m_getValidationInfo_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserName


