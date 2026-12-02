-- Generated Code Do Not Modify
-- package org.allbinary.business.user.modules
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_User

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userHashMap : JV := (JR.arg jargs 0)
    JR.setField this "userName" (<- JR.call (<- JR.new "UserName" #[l_userHashMap]) "get_0" #[])
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_passwordString : JV := (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "PASSWORD")])])
    let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
    if JR.truth (<- JR.cand (<- JR.call l_stringValidationUtil "isEmpty_1" #[(<- JR.getField this "userName")]) (do pure (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_passwordString]))) then
        JR.setField this "userName" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLEUSERNAME")])])
        l_passwordString := (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "WeblisketSessionData" "REMOVABLEPASSWORD")])])
        pure ()
    let mut l_encryption : JV := (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENCRYPTION")])])
    let mut l_secret : JV := (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "SECRET")])])
    JR.setField this "password" (<- JR.new "Password" #[l_passwordString])
    JR.setField this "prefixName" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "PREFIXNAME")])])
    JR.setField this "firstName" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "FIRSTNAME")])])
    JR.setField this "lastName" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "LASTNAME")])])
    JR.setField this "middleName" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "MIDDLENAME")])])
    JR.setField this "suffixName" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "SUFFIXNAME")])])
    JR.setField this "company" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "COMPANY")])])
    JR.setField this "positionAtCompany" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "POSITIONATCOMPANY")])])
    JR.setField this "mainEmail" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "MAINEMAIL")])])
    JR.setField this "secondaryEmail" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "SECONDARYEMAIL")])])
    JR.setField this "homePhone" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "HOMEPHONE")])])
    JR.setField this "cellPhone" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "CELLPHONE")])])
    JR.setField this "workPhone" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "WORKPHONE")])])
    JR.setField this "otherContact" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "OTHERCONTACT")])])
    JR.setField this "electronicDevice" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "ELECTRONICDEVICE")])])
    JR.setField this "fax" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "FAX")])])
    JR.setField this "role" (<- JR.callStatic "UserRoleB" "getRole_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.call (<- JR.getStatic "UserRoleData" "NAME") "toString_0" #[])])])
    JR.setField this "permissions" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getStatic "UserData" "PERMISSIONS")])])
    if JR.truth (<- JR.cand (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[(<- JR.getField this "permissions")])) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "permissions") "compareTo_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")]) (JV.int 0)))) then
        JR.setField this "permissions" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])])
        pure ()
    else
        if JR.truth (<- JR.eq (<- JR.getField this "permissions") JV.null) then
            JR.setField this "permissions" (JV.str "No Permissions")
            pure ()
    JR.setField this "enable" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_userHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE")])])
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_valid : JV := (JV.bool true)
        if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.callStatic "UserName" "getInstance_0" #[]) "isValid_1" #[(<- JR.getField this "userName")]) "booleanValue_0" #[])) then
            l_valid := (JV.bool false)
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.getField this "password") "isValid_0" #[]) "booleanValue_0" #[])) then
            l_valid := (JV.bool false)
            pure ()
        let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "firstName"), (JV.int 1), (<- JR.getStatic "UserData" "MAXLEN")])) then
            l_valid := (JV.bool false)
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "lastName"), (JV.int 1), (<- JR.getStatic "UserData" "MAXLEN")])) then
            l_valid := (JV.bool false)
            pure ()
        if JR.truth (<- JR.cor (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "mainEmail"), (JV.int 1), (<- JR.getStatic "UserData" "MAXLEN")])) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "mainEmail") "indexOf_1" #[(JV.str "@")]) (JV.int (-1))))) then
            l_valid := (JV.bool false)
            pure ()
        return l_valid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VALIDATIONERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField l_commonStrings "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "UserName" "getValidationInfo_1" #[(<- JR.getField this "userName")])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "password") "getValidationInfo_0" #[])])
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "firstName"), (JV.int 1), (<- JR.getStatic "UserData" "MAXLEN")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Please enter a valid First Name.<br />")])
            pure ()
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "lastName"), (JV.int 1), (<- JR.getStatic "UserData" "MAXLEN")])) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Please enter a valid Last Name.<br />")])
            pure ()
        if JR.truth (<- JR.cor (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "mainEmail"), (JV.int 1), (<- JR.getStatic "UserData" "MAXLEN")])) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "mainEmail") "indexOf_1" #[(JV.str "@")]) (JV.int (-1))))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Please enter a valid email address.<br />")])
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Validating Form")
        else
            throw jex1
    pure JV.null


def m_setUserName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "userName" l_value
    pure JV.null


def m_setPrefixName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "prefixName" l_value
    pure JV.null


def m_setFirstName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "firstName" l_value
    pure JV.null


def m_setLastName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "lastName" l_value
    pure JV.null


def m_setMiddleName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "middleName" l_value
    pure JV.null


def m_setSuffixName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "suffixName" l_value
    pure JV.null


def m_setCompany_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "company" l_value
    pure JV.null


def m_setPositionAtCompany_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "positionAtCompany" l_value
    pure JV.null


def m_setMainEmail_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "mainEmail" l_value
    pure JV.null


def m_setSecondaryEmail_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "secondaryEmail" l_value
    pure JV.null


def m_setHomePhone_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "homePhone" l_value
    pure JV.null


def m_setCellPhone_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "cellPhone" l_value
    pure JV.null


def m_setWorkPhone_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "workPhone" l_value
    pure JV.null


def m_setOtherContact_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "otherContact" l_value
    pure JV.null


def m_setElectronicContact_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "electronicDevice" l_value
    pure JV.null


def m_setFax_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "fax" l_value
    pure JV.null


def m_setRole_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_role : JV := (JR.arg jargs 0)
    JR.setField this "role" l_role
    pure JV.null


def m_setPermissions_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "permissions" l_value
    pure JV.null


def m_setEncryption_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "encryption" l_value
    pure JV.null


def m_setSecret_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "secret" l_value
    pure JV.null


def m_setPassword_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "password") "set_1" #[l_value])
    pure JV.null


def m_enable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "setEnable_1" #[(JV.str "Yes")])
    pure JV.null


def m_disable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "setEnable_1" #[(JV.str "No")])
    pure JV.null


def m_setEnable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_enable : JV := (JR.arg jargs 0)
    JR.setField this "enable" l_enable
    pure JV.null


def m_getUserName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userName")


def m_getPrefixName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "prefixName")


def m_getFirstName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "firstName")


def m_getLastName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "lastName")


def m_getMiddleName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "middleName")


def m_getSuffixName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "suffixName")


def m_getCompany_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "company")


def m_getPositionAtCompany_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "positionAtCompany")


def m_getMainEmail_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "mainEmail")


def m_getSecondaryEmail_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "secondaryEmail")


def m_getHomePhone_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "homePhone")


def m_getCellPhone_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "cellPhone")


def m_getWorkPhone_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "workPhone")


def m_getOtherContact_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "otherContact")


def m_getElectronicContact_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "electronicDevice")


def m_getFax_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "fax")


def m_getRole_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "role")


def m_getPermissions_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "permissions")


def m_getEncryption_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "encryption")


def m_getSecret_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "secret")


def m_getPassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "password") "get_0" #[])


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "userName")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "prefixName")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "firstName")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "lastName")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "middleName")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "suffixName")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "company")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "positionAtCompany")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "mainEmail")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "secondaryEmail")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "homePhone")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "cellPhone")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "workPhone")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "otherContact")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "electronicDevice")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "fax")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call (<- JR.call this "getRole_0" #[]) "toString_0" #[])])
    let mut l_userConfigurationDomDocumentMapping : JV := (<- JR.new "UserConfigurationDomDocumentMapping" #[(<- JR.call this "getUserConfigurationInterface_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call l_userConfigurationDomDocumentMapping "toDomDocumentString_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "permissions")])
    let _ := (<- JR.call l_values "addAllList_1" #[(<- JR.call (<- JR.getField this "password") "toVector_1" #[(<- JR.getField this "secret")])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "enable")])
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[l_time])
    let _ := (<- JR.call l_values "add_1" #[l_time])
    return l_values


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), (<- JR.getField this "userName")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "PREFIXNAME"), (<- JR.getField this "prefixName")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "FIRSTNAME"), (<- JR.getField this "firstName")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "LASTNAME"), (<- JR.getField this "lastName")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "MIDDLENAME"), (<- JR.getField this "middleName")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "SUFFIXNAME"), (<- JR.getField this "suffixName")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "COMPANY"), (<- JR.getField this "company")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "POSITIONATCOMPANY"), (<- JR.getField this "positionAtCompany")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "MAINEMAIL"), (<- JR.getField this "mainEmail")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "SECONDARYEMAIL"), (<- JR.getField this "secondaryEmail")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "HOMEPHONE"), (<- JR.getField this "homePhone")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "CELLPHONE"), (<- JR.getField this "cellPhone")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "WORKPHONE"), (<- JR.getField this "workPhone")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "OTHERCONTACT"), (<- JR.getField this "otherContact")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "ELECTRONICDEVICE"), (<- JR.getField this "electronicDevice")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "FAX"), (<- JR.getField this "fax")])
    if JR.truth (<- JR.ne (<- JR.call this "getRole_0" #[]) JV.null) then
        let _ := (<- JR.call l_values "put_2" #[(<- JR.call (<- JR.getStatic "UserRoleData" "NAME") "toString_0" #[]), (<- JR.call (<- JR.call this "getRole_0" #[]) "toString_0" #[])])
        pure ()
    let mut l_userConfigurationDomDocumentMapping : JV := (<- JR.new "UserConfigurationDomDocumentMapping" #[(<- JR.call this "getUserConfigurationInterface_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "CONFIGURATION"), (<- JR.call l_userConfigurationDomDocumentMapping "toDomDocumentString_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "PERMISSIONS"), (<- JR.getField this "permissions")])
    let _ := (<- JR.call l_values "putAll_1" #[(<- JR.call (<- JR.getField this "password") "toHashMap_1" #[(<- JR.getField this "secret")])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE"), (<- JR.getField this "enable")])
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED"), l_time])
    return l_values


def m_toPasswordHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "password") "toHashMap_1" #[(<- JR.getField this "secret")])


def m_validateSession_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_weblisketSession : JV := (JR.arg jargs 0)
    let _ := (<- JR.call l_weblisketSession "setAuthenticated_0" #[])
    let _ := (<- JR.call l_weblisketSession "setRole_1" #[(<- JR.call this "getRole_0" #[])])
    let _ := (<- JR.call l_weblisketSession "setUserName_1" #[(<- JR.call this "getUserName_0" #[])])
    pure JV.null


def m_updateSession_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_weblisketSession : JV := (JR.arg jargs 0)
    pure JV.null


def m_isSessionValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userName")


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_getUserConfigurationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userConfigurationInterface")


def m_setUserConfigurationInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userConfigurationInterface : JV := (JR.arg jargs 0)
    JR.setField this "userConfigurationInterface" l_userConfigurationInterface
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "userConfigurationInterface" (<- JR.callStatic "UserConfigurationInterfaceFactory" "getInstance_0" #[])
    JR.setField this "password" (<- JR.new "Password" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    pure this


def jinit_1_HttpServletRequest (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "getFormData_1" #[(<- JR.call (<- JR.new "RequestParams" #[l_request]) "toHashMap_0" #[])])
    JR.setField this "userConfigurationInterface" (<- JR.callStatic "UserConfigurationInterfaceFactory" "getInstance_1" #[(<- JR.call this "getRole_0" #[])])
    pure this


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userHashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "getFormData_1" #[l_userHashMap])
    JR.setField this "userConfigurationInterface" (<- JR.callStatic "UserConfigurationInterfaceFactory" "getInstance_1" #[(<- JR.call this "getRole_0" #[])])
    pure this

initialize JR.registerClass {
    name := "User",
    javaName := "org.allbinary.business.user.modules.User",
    super := "Object",
    interfaces := #["UserInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("userName", JV.null), ("prefixName", JV.null), ("firstName", JV.null), ("lastName", JV.null), ("middleName", JV.null), ("suffixName", JV.null), ("company", JV.null), ("positionAtCompany", JV.null), ("mainEmail", JV.null), ("secondaryEmail", JV.null), ("homePhone", JV.null), ("cellPhone", JV.null), ("workPhone", JV.null), ("otherContact", JV.null), ("electronicDevice", JV.null), ("fax", JV.null), ("role", JV.null), ("encryption", JV.null), ("secret", JV.null), ("password", JV.null), ("enable", JV.null), ("permissions", JV.null), ("userConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_1", #["HashMap"], false, m_getFormData_1), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("setUserName_1", #["String"], false, m_setUserName_1), 
        ("setPrefixName_1", #["String"], false, m_setPrefixName_1), 
        ("setFirstName_1", #["String"], false, m_setFirstName_1), 
        ("setLastName_1", #["String"], false, m_setLastName_1), 
        ("setMiddleName_1", #["String"], false, m_setMiddleName_1), 
        ("setSuffixName_1", #["String"], false, m_setSuffixName_1), 
        ("setCompany_1", #["String"], false, m_setCompany_1), 
        ("setPositionAtCompany_1", #["String"], false, m_setPositionAtCompany_1), 
        ("setMainEmail_1", #["String"], false, m_setMainEmail_1), 
        ("setSecondaryEmail_1", #["String"], false, m_setSecondaryEmail_1), 
        ("setHomePhone_1", #["String"], false, m_setHomePhone_1), 
        ("setCellPhone_1", #["String"], false, m_setCellPhone_1), 
        ("setWorkPhone_1", #["String"], false, m_setWorkPhone_1), 
        ("setOtherContact_1", #["String"], false, m_setOtherContact_1), 
        ("setElectronicContact_1", #["String"], false, m_setElectronicContact_1), 
        ("setFax_1", #["String"], false, m_setFax_1), 
        ("setRole_1", #["UserRole"], false, m_setRole_1), 
        ("setPermissions_1", #["String"], false, m_setPermissions_1), 
        ("setEncryption_1", #["String"], false, m_setEncryption_1), 
        ("setSecret_1", #["String"], false, m_setSecret_1), 
        ("setPassword_1", #["String"], false, m_setPassword_1), 
        ("enable_0", #[], false, m_enable_0), 
        ("disable_0", #[], false, m_disable_0), 
        ("setEnable_1", #["String"], false, m_setEnable_1), 
        ("getUserName_0", #[], false, m_getUserName_0), 
        ("getPrefixName_0", #[], false, m_getPrefixName_0), 
        ("getFirstName_0", #[], false, m_getFirstName_0), 
        ("getLastName_0", #[], false, m_getLastName_0), 
        ("getMiddleName_0", #[], false, m_getMiddleName_0), 
        ("getSuffixName_0", #[], false, m_getSuffixName_0), 
        ("getCompany_0", #[], false, m_getCompany_0), 
        ("getPositionAtCompany_0", #[], false, m_getPositionAtCompany_0), 
        ("getMainEmail_0", #[], false, m_getMainEmail_0), 
        ("getSecondaryEmail_0", #[], false, m_getSecondaryEmail_0), 
        ("getHomePhone_0", #[], false, m_getHomePhone_0), 
        ("getCellPhone_0", #[], false, m_getCellPhone_0), 
        ("getWorkPhone_0", #[], false, m_getWorkPhone_0), 
        ("getOtherContact_0", #[], false, m_getOtherContact_0), 
        ("getElectronicContact_0", #[], false, m_getElectronicContact_0), 
        ("getFax_0", #[], false, m_getFax_0), 
        ("getRole_0", #[], false, m_getRole_0), 
        ("getPermissions_0", #[], false, m_getPermissions_0), 
        ("getEncryption_0", #[], false, m_getEncryption_0), 
        ("getSecret_0", #[], false, m_getSecret_0), 
        ("getPassword_0", #[], false, m_getPassword_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toPasswordHashMap_0", #[], false, m_toPasswordHashMap_0), 
        ("validateSession_1", #["WeblisketSessionInterface"], false, m_validateSession_1), 
        ("updateSession_1", #["WeblisketSessionInterface"], false, m_updateSession_1), 
        ("isSessionValid_0", #[], false, m_isSessionValid_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("getUserConfigurationInterface_0", #[], false, m_getUserConfigurationInterface_0), 
        ("setUserConfigurationInterface_1", #["UserConfigurationInterface"], false, m_setUserConfigurationInterface_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["HttpServletRequest"], false, jinit_1_HttpServletRequest), 
        ("jinit_1", #["HashMap"], false, jinit_1_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_User


