-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_UserEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "tableName_UserEntity" (JV.str "user")
    JR.setField this "COMMAND_SUCCESS_FOR_USER" (JV.str "Command Success for user: ")
    JR.setField this "PASSWORD_LABEL" (JV.str " Password: ")
    JR.setField this "EQUALS" (JV.str "==")
    JR.setField this "COMMAND_SUCCESS_BUT_LOGIN_FAILED" (JV.str "Command Success but login failed for user: ")
    JR.setField this "INVALID_PASSWORD_LABEL" (JV.str " Password: \n\"")
    JR.setField this "NOT_EQUAL" (JV.str "\"!=\"")
    JR.setField this "END_QUOTES" (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "QUOTE")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_UserEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "commonStrings") "SUCCESS"), this, (<- JR.getInherited this "UserEntity" "INSERT")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_UserEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "commonStrings") "FAILURE"), this, (<- JR.getInherited this "UserEntity" "INSERT"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_getAdministrators_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getUsersWithRole_1" #[(<- JR.getField (<- JR.callStatic "UserRoleFactory" "getInstance_0" #[]) "ADMINISTRATOR")])


def m_getStoreManagers_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontInterface : JV := (JR.arg jargs 0)
    let mut l_keysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_usersVector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.call (<- JR.getStatic "UserRoleData" "NAME") "toString_0" #[]), (<- JR.call (<- JR.getField (<- JR.callStatic "UserRoleFactory" "getInstance_0" #[]) "STOREMANAGER") "toString_0" #[])])
    let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getStatic "UserData" "PERMISSIONS"), (<- JR.call l_storeFrontInterface "getName_0" #[])])
    let mut l_usersHashMapVector : JV := (<- JR.callSuper "AbSqlBean" this "getRows_1" #[l_keysAndValues])
    let mut l_size : JV := (JR.asI (<- JR.call l_usersHashMapVector "size_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_userHashMap : JV := (<- JR.call l_usersHashMapVector "get_1" #[l_i])
            if JR.truth (<- JR.ne l_userHashMap JV.null) then
                let _ := (<- JR.call l_usersVector "add_1" #[(<- JR.new "User" #[l_userHashMap])])
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_usersVector


def m_getCustomers_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getUsersWithRole_1" #[(<- JR.getField (<- JR.callStatic "UserRoleFactory" "getInstance_0" #[]) "CUSTOMER")])


def m_getUsersWithRole_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userRole : JV := (JR.arg jargs 0)
    let mut l_keysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_usersVector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.call (<- JR.getStatic "UserRoleData" "NAME") "toString_0" #[]), (<- JR.call l_userRole "toString_0" #[])])
    let mut l_usersHashMapVector : JV := (<- JR.callSuper "AbSqlBean" this "getRows_1" #[l_keysAndValues])
    let mut l_size : JV := (JR.asI (<- JR.call l_usersHashMapVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_userHashMap : JV := (<- JR.call l_usersHashMapVector "get_1" #[l_index])
            if JR.truth (<- JR.ne l_userHashMap JV.null) then
                let _ := (<- JR.call l_usersVector "add_1" #[(<- JR.new "User" #[l_userHashMap])])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_usersVector


def m_getUsers_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontInterface : JV := (JR.arg jargs 0)
    let mut l_keysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_usersVector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), (<- JR.call l_storeFrontInterface "getName_0" #[])])
    let mut l_usersHashMapVector : JV := (<- JR.callSuper "AbSqlBean" this "getRows_1" #[l_keysAndValues])
    let mut l_size : JV := (JR.asI (<- JR.call l_usersHashMapVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_userHashMap : JV := (<- JR.call l_usersHashMapVector "get_1" #[l_index])
            if JR.truth (<- JR.ne l_userHashMap JV.null) then
                let _ := (<- JR.call l_usersVector "add_1" #[(<- JR.new "User" #[l_userHashMap])])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_usersVector


def m_getUser_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_row : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_row "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), l_userName])
    let mut l_userHashMap : JV := (<- JR.callSuper "AbSqlBean" this "getRow_1" #[l_row])
    if JR.truth (<- JR.ne l_userHashMap JV.null) then
        return (<- JR.callStatic "CreateUserFactory" "getInstance_1" #[l_userHashMap])
    else
        return JV.null
    pure JV.null


def m_deleteWhere_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_2" #[l_key, l_value])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_UserEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "commonStrings") "SUCCESS"), this, (JV.str "deleteWhere")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_UserEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "commonStrings") "FAILURE"), this, (JV.str "deleteWhere"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_login_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_password : JV := (JR.arg jargs 1)
    try
        let mut l_isUserNameAndPasswordCorrect : JV := (JR.asI (JV.int 0))
        let mut l_result : JV := (<- JR.callSuper "AbSqlBean" this "getField_3" #[(<- JR.getStatic "UserData" "USERNAME"), l_userName, (<- JR.getStatic "UserData" "PASSWORD")])
        let mut l_encryption : JV := (<- JR.callSuper "AbSqlBean" this "getField_3" #[(<- JR.getStatic "UserData" "USERNAME"), l_userName, (<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENCRYPTION")])
        if JR.truth (<- JR.cand (<- JR.ne l_encryption JV.null) (do pure (<- JR.ne (<- JR.call l_encryption "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "stringUtil") "EMPTY_STRING")]) (JV.int 0)))) then
            l_isUserNameAndPasswordCorrect := (JR.asI (<- JR.call l_result "compareTo_1" #[(<- JR.call (<- JR.new "SuperCrypt" #[(<- JR.call (<- JR.new "Integer" #[l_encryption]) "intValue_0" #[])]) "encrypt_1" #[l_password])]))
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_UserEntity") "putF_3" #[(<- JR.concat (<- JR.concat (JV.str "Command Success but login failed for user: ") l_userName) (JV.str " because user did not exist")), this, (JV.str "login")])
                pure ()
            return (<- JR.getStatic "GLOBALS2" "LOGINFAILED")
        if JR.truth (<- JR.eq l_isUserNameAndPasswordCorrect (JV.int 0)) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "COMMAND_SUCCESS_FOR_USER")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_userName])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "PASSWORD_LABEL")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_password])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "EQUALS")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_result])
                let _ := (<- JR.call (<- JR.getField this "logUtil_UserEntity") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "login")])
                pure ()
            return (<- JR.getStatic "GLOBALS2" "LOGINSUCCESS")
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "COMMAND_SUCCESS_BUT_LOGIN_FAILED")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_userName])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "INVALID_PASSWORD_LABEL")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.new "SuperCrypt" #[(<- JR.call (<- JR.new "Integer" #[l_encryption]) "intValue_0" #[])]) "encrypt_1" #[l_password])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "NOT_EQUAL")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_result])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "END_QUOTES")])
                let _ := (<- JR.call (<- JR.getField this "logUtil_UserEntity") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "login")])
                pure ()
            return (<- JR.getStatic "GLOBALS2" "LOGINFAILED")
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_UserEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "commonStrings") "FAILURE"), this, (JV.str "login"), l_e])
                pure ()
            return (JV.str "Error")
        else
            throw jex2
    pure JV.null


def m_update_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_updatedValues : JV := (JR.arg jargs 1)
    let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_3" #[(<- JR.getStatic "UserData" "USERNAME"), l_userName, l_updatedValues])
    pure JV.null


def m_dropTables_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_entryData : JV := (<- JR.callStatic "EntryData" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlStrings") "CREATE_TABLE")]) "append_1" #[(<- JR.getField this "tableName_UserEntity")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlStrings") "START")]) "append_1" #[(<- JR.getStatic "UserData" "USERNAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "UserData" "PREFIXNAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "UserData" "FIRSTNAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "UserData" "LASTNAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "UserData" "MIDDLENAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "UserData" "SUFFIXNAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "UserData" "COMPANY")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "UserData" "POSITIONATCOMPANY")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "UserData" "MAINEMAIL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "UserData" "SECONDARYEMAIL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "UserData" "HOMEPHONE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "UserData" "CELLPHONE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "UserData" "WORKPHONE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "UserData" "OTHERCONTACT")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "UserData" "ELECTRONICDEVICE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "UserData" "FAX")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.call (<- JR.getStatic "UserRoleData" "NAME") "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "UserData" "CONFIGURATION")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "BLOB_NOT_NULL")]) "append_1" #[(<- JR.getStatic "UserData" "PERMISSIONS")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getField l_entryData "ENCRYPTION")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getStatic "UserData" "SECRET")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "UserData" "PASSWORD")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField l_entryData "ENABLE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getField l_entryData "TIMECREATED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField l_entryData "LASTMODIFIED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlStrings") "PRIMARY_KEY")]) "append_1" #[(<- JR.getStatic "UserData" "USERNAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "UserEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "UserDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "UserEntity" "setTableName_1" #[(<- JR.getField this "tableName_UserEntity")])
    pure this

initialize JR.registerClass {
    name := "UserEntity",
    javaName := "org.allbinary.data.tables.user.UserEntity",
    super := "AbSqlBean",
    interfaces := #["UserEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_UserEntity", JV.null), ("tableName_UserEntity", JV.null), ("COMMAND_SUCCESS_FOR_USER", JV.null), ("PASSWORD_LABEL", JV.null), ("EQUALS", JV.null), ("COMMAND_SUCCESS_BUT_LOGIN_FAILED", JV.null), ("INVALID_PASSWORD_LABEL", JV.null), ("NOT_EQUAL", JV.null), ("END_QUOTES", JV.null)],
    statics := #[],
    methods := #[
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("getAdministrators_0", #[], false, m_getAdministrators_0), 
        ("getStoreManagers_1", #["StoreFrontInterface"], false, m_getStoreManagers_1), 
        ("getCustomers_0", #[], false, m_getCustomers_0), 
        ("getUsersWithRole_1", #["UserRole"], false, m_getUsersWithRole_1), 
        ("getUsers_1", #["StoreFrontInterface"], false, m_getUsers_1), 
        ("getUser_1", #["String"], false, m_getUser_1), 
        ("deleteWhere_2", #["String", "String"], false, m_deleteWhere_2), 
        ("login_2", #["String", "String"], false, m_login_2), 
        ("update_2", #["String", "HashMap"], false, m_update_2), 
        ("dropTables_0", #[], false, m_dropTables_0), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserEntity


