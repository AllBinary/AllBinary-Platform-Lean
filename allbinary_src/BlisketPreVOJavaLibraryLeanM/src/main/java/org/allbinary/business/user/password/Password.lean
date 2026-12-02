-- Generated Code Do Not Modify
-- package org.allbinary.business.user.password
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Password

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "password" l_value
    pure JV.null


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "password")


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    try
        let mut l_valid : JV := (JV.bool true)
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VALIDATION")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Password: ") (<- JR.getField this "password")), this, (<- JR.getField l_commonStrings "IS_VALID")])
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidRequired_3" #[(<- JR.getField this "password"), (JV.int 6), (<- JR.getStatic "UserData" "MAXLEN")])) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VALIDATION")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Password is invalid"), this, (<- JR.getField l_commonStrings "IS_VALID")])
                pure ()
            l_valid := (JV.bool false)
            pure ()
        return l_valid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VALIDATIONERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate form"), (JV.str "Password"), (<- JR.getField l_commonStrings "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_getValidationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidRequired_3" #[(<- JR.getField this "password"), (JV.int 6), (<- JR.getStatic "UserData" "MAXLEN")])) then
        return (JV.str "Please enter a Password with more than 6 characters.<br />")
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    return (<- JR.getField l_stringUtil "EMPTY_STRING")


def m_toVector_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_secret : JV := (JR.arg jargs 0)
    JR.setField this "password" (<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "getNonNull_1" #[(<- JR.getField this "password")])
    let mut l_random : JV := (JR.asI (<- JR.call (<- JR.new "Random" #[]) "nextInt_1" #[(<- JR.getStatic "SuperCrypt" "KEYMAX")]))
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.new "Integer" #[l_random]) "toString_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[l_secret])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.new "SuperCrypt" #[l_random]) "encrypt_1" #[(<- JR.getField this "password")])])
    return l_vector


def m_toHashMap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_secret : JV := (JR.arg jargs 0)
    JR.setField this "password" (<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "getNonNull_1" #[(<- JR.getField this "password")])
    let mut l_values : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_random : JV := (JR.asI (<- JR.call (<- JR.new "Random" #[]) "nextInt_1" #[(<- JR.getStatic "SuperCrypt" "KEYMAX")]))
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENCRYPTION"), (<- JR.call (<- JR.new "Integer" #[l_random]) "toString_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "SECRET"), l_secret])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "PASSWORD"), (<- JR.call (<- JR.new "SuperCrypt" #[l_random]) "encrypt_1" #[(<- JR.getField this "password")])])
    return l_values


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_password : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "password" l_password
    pure this

initialize JR.registerClass {
    name := "Password",
    javaName := "org.allbinary.business.user.password.Password",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("password", JV.null)],
    statics := #[],
    methods := #[
        ("set_1", #["String"], false, m_set_1), 
        ("get_0", #[], false, m_get_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("getValidationInfo_0", #[], false, m_getValidationInfo_0), 
        ("toVector_1", #["String"], false, m_toVector_1), 
        ("toHashMap_1", #["String"], false, m_toHashMap_1), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Password


