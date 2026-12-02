-- Generated Code Do Not Modify
-- package org.allbinary.business.installer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InitializerDatabase

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (JR.arg jargs 1)
    try
        let mut l_initializerData : JV := (<- JR.callStatic "InitializerData" "getInstance_0" #[])
        let _ := (<- JR.call this "setAdminDbUserName_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "DBUSER")])])
        let _ := (<- JR.call this "setAdminDbPassword_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "DBPASSWORD")])])
        let _ := (<- JR.call this "setAdminJdbcDriver_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "ADMINJDBCDRIVER")])])
        let _ := (<- JR.call this "setAdminSchema_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "ADMINSCHEMA")])])
        let _ := (<- JR.call this "setAdminServer_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "ADMINSERVER")])])
        let _ := (<- JR.call this "setAdminPort_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "ADMINPORT")])])
        let mut l_dbConnectionInfo : JV := (<- JR.new "DbConnectionInfo" #[])
        let mut l_adminDbName : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
        let _ := (<- JR.call l_dbConnectionInfo "setJdbcDriver_1" #[(<- JR.call this "getAdminJdbcDriver_0" #[])])
        let _ := (<- JR.call l_dbConnectionInfo "setName_1" #[l_adminDbName])
        let _ := (<- JR.call l_dbConnectionInfo "setUserName_1" #[(<- JR.call this "getAdminDbUserName_0" #[])])
        let _ := (<- JR.call l_dbConnectionInfo "setPassword_1" #[(<- JR.call this "getAdminDbPassword_0" #[])])
        let _ := (<- JR.call l_dbConnectionInfo "setSchema_1" #[(<- JR.call this "getAdminSchema_0" #[])])
        let _ := (<- JR.call l_dbConnectionInfo "setServer_1" #[(<- JR.call this "getAdminServer_0" #[])])
        let _ := (<- JR.call l_dbConnectionInfo "setPort_1" #[(<- JR.call this "getAdminPort_0" #[])])
        JR.setField this "initDb" (<- JR.new "DynamicInitDb" #[l_abeClientInformation, l_dbConnectionInfo])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Unable to get form data"), this, (JV.str "getFormData()"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_isJdbcDriverValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jdbcDriverClassPathString : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.callStatic "Class" "forName_1" #[l_jdbcDriverClassPathString]) "newInstance_0" #[])
        return (JV.bool true)
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isValid : JV := (JV.bool true)
    if JR.truth (JR.not (<- JR.call this "isJdbcDriverValid_1" #[(<- JR.getField this "adminJdbcDriver")])) then
        l_isValid := (JV.bool false)
        pure ()
    let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "adminDbUserName"), (<- JR.getStatic "InitializerDatabase" "MIN"), (<- JR.getStatic "InitializerDatabase" "MAX")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "adminDbPassword"), (<- JR.getStatic "InitializerDatabase" "MINPASSWORD"), (<- JR.getStatic "InitializerDatabase" "MAX")])) then
        l_isValid := (JV.bool false)
        pure ()
    return l_isValid


def m_getJdbcDriverValidationInfo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jdbcDriver : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "The JDBC driver (")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_jdbcDriver])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ") you have provided is not valid.<br/>")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_getInvalidInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isValid : JV := (JV.bool true)
    let mut l_isJdbcDriversValid : JV := (JV.bool true)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    if JR.truth (JR.not (<- JR.call this "isJdbcDriverValid_1" #[(<- JR.getField this "adminJdbcDriver")])) then
        l_isJdbcDriversValid := (JV.bool false)
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getJdbcDriverValidationInfo_1" #[(<- JR.call this "getAdminJdbcDriver_0" #[])])])
        pure ()
    let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "adminDbUserName"), (<- JR.getStatic "InitializerDatabase" "MIN"), (<- JR.getStatic "InitializerDatabase" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Admin username should be < ") (<- JR.getStatic "InitializerDatabase" "MAX")) (JV.str " and > ")) (<- JR.getStatic "InitializerDatabase" "MIN")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "adminDbPassword"), (<- JR.getStatic "InitializerDatabase" "MINPASSWORD"), (<- JR.getStatic "InitializerDatabase" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Admin password should be < ") (<- JR.getStatic "InitializerDatabase" "MAX")) (JV.str " and > ")) (<- JR.getStatic "InitializerDatabase" "MINPASSWORD")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not l_isJdbcDriversValid) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callStatic "InitializerData" "getInstance_0" #[]) "getJdbcDriverSolutionInfo_0" #[])])
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createUsers_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "initDb") "addUsers_0" #[])
        return (JV.bool true)
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Unable to Create Users"), this, (JV.str "createUsers()"), l_e])
            return (JV.bool false)
        else
            throw jex2
    pure JV.null


def m_createDatabases_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "initDb") "addDatabases_0" #[])
        return (JV.bool true)
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Unable to Create Databases"), this, (JV.str "createDatabases()"), l_e])
            return (JV.bool false)
        else
            throw jex3
    pure JV.null


def m_createTables_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "initDb") "addTables_0" #[])
        return (JV.bool true)
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Unable to Create Tables"), this, (JV.str "createTables()"), l_e])
            return (JV.bool false)
        else
            throw jex4
    pure JV.null


def m_getAdminDbUserName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "adminDbUserName")


def m_setAdminDbUserName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_adminDbUserName : JV := (JR.arg jargs 0)
    JR.setField this "adminDbUserName" l_adminDbUserName
    pure JV.null


def m_getAdminDbPassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "adminDbPassword")


def m_setAdminDbPassword_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_adminDbPassword : JV := (JR.arg jargs 0)
    JR.setField this "adminDbPassword" l_adminDbPassword
    pure JV.null


def m_getAdminJdbcDriver_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "adminJdbcDriver")


def m_setAdminJdbcDriver_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_adminJdbcDriver : JV := (JR.arg jargs 0)
    JR.setField this "adminJdbcDriver" l_adminJdbcDriver
    pure JV.null


def m_getAdminSchema_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "adminSchema")


def m_setAdminSchema_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_adminSchema : JV := (JR.arg jargs 0)
    JR.setField this "adminSchema" l_adminSchema
    pure JV.null


def m_getAdminServer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "adminServer")


def m_setAdminServer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_adminServer : JV := (JR.arg jargs 0)
    JR.setField this "adminServer" l_adminServer
    pure JV.null


def m_getAdminPort_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "adminPort")


def m_setAdminPort_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_adminPort : JV := (JR.arg jargs 0)
    JR.setField this "adminPort" l_adminPort
    pure JV.null


def jinit_2_AbeClientInformationInterface_Map (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_map : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_keys : JV := (<- JR.call l_map "keySet_0" #[])
    let mut l_keyArray : JV := (<- JR.call l_keys "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_key : JV := (<- JR.aget l_keyArray l_index)
            let mut l_values : JV := (<- JR.call l_map "get_1" #[l_key])
            let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.new "String" #[l_key]), (<- JR.new "String" #[(<- JR.aget l_values (JV.int 0))])])
            let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "key: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Value: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.aget l_values (JV.int 0))])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "getFormData()")])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call this "getFormData_2" #[l_abeClientInformation, l_hashMap])
    pure this


def jinit_2_AbeClientInformationInterface_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_initHashMap : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "getFormData_2" #[l_abeClientInformation, l_initHashMap])
    pure this

initialize JR.registerClass {
    name := "InitializerDatabase",
    javaName := "org.allbinary.business.installer.InitializerDatabase",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("adminDbUserName", JV.null), ("adminDbPassword", JV.null), ("adminJdbcDriver", JV.null), ("adminSchema", JV.null), ("adminServer", JV.null), ("adminPort", JV.null), ("initDb", JV.null)],
    statics := #[("MAXDB", (JR.asI (JV.int 30))), ("MAX", (JR.asI (JV.int 16))), ("MIN", (JR.asI (JV.int 4))), ("MINPASSWORD", (JR.asI (JV.int 0)))],
    methods := #[
        ("getFormData_2", #["AbeClientInformationInterface", "HashMap"], false, m_getFormData_2), 
        ("isJdbcDriverValid_1", #["String"], false, m_isJdbcDriverValid_1), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("getJdbcDriverValidationInfo_1", #["String"], false, m_getJdbcDriverValidationInfo_1), 
        ("getInvalidInfo_0", #[], false, m_getInvalidInfo_0), 
        ("createUsers_0", #[], false, m_createUsers_0), 
        ("createDatabases_0", #[], false, m_createDatabases_0), 
        ("createTables_0", #[], false, m_createTables_0), 
        ("getAdminDbUserName_0", #[], false, m_getAdminDbUserName_0), 
        ("setAdminDbUserName_1", #["String"], false, m_setAdminDbUserName_1), 
        ("getAdminDbPassword_0", #[], false, m_getAdminDbPassword_0), 
        ("setAdminDbPassword_1", #["String"], false, m_setAdminDbPassword_1), 
        ("getAdminJdbcDriver_0", #[], false, m_getAdminJdbcDriver_0), 
        ("setAdminJdbcDriver_1", #["String"], false, m_setAdminJdbcDriver_1), 
        ("getAdminSchema_0", #[], false, m_getAdminSchema_0), 
        ("setAdminSchema_1", #["String"], false, m_setAdminSchema_1), 
        ("getAdminServer_0", #[], false, m_getAdminServer_0), 
        ("setAdminServer_1", #["String"], false, m_setAdminServer_1), 
        ("getAdminPort_0", #[], false, m_getAdminPort_0), 
        ("setAdminPort_1", #["String"], false, m_setAdminPort_1), 
        ("jinit_2", #["AbeClientInformationInterface", "Map"], false, jinit_2_AbeClientInformationInterface_Map), 
        ("jinit_2", #["AbeClientInformationInterface", "HashMap"], false, jinit_2_AbeClientInformationInterface_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InitializerDatabase


