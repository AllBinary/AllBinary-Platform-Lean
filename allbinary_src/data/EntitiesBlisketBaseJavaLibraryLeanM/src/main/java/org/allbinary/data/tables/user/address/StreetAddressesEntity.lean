-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user.address
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StreetAddressesEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_StreetAddressesEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.arg jargs 0)
    try
        let mut l_whereHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), (<- JR.getField this "userName")])
        let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.getStatic "StreetAddressData" "ID"), (<- JR.call l_index "toString_0" #[])])
        let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_1" #[l_whereHashMap])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_StreetAddressesEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "commonStrings") "SUCCESS"), this, (JV.str "remove")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StreetAddressesEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "commonStrings") "FAILURE"), this, (JV.str "remove"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_address : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "add_2" #[l_address, (<- JR.getField (<- JR.callStatic "TableDataFactory" "getInstance_0" #[]) "INTEGER_MAX_VALUE_STRING")])
    pure JV.null


def m_add_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_address : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.arg jargs 1)
    try
        let mut l_values : JV := (<- JR.new "BasicArrayListD" #[])
        let _ := (<- JR.call l_values "add_1" #[l_index])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "userName")])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.call l_address "getName_0" #[])])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.call l_address "getStreet_0" #[])])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.call l_address "getCity_0" #[])])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.call l_address "getState_0" #[])])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.call l_address "getCode_0" #[])])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.call l_address "getCountry_0" #[])])
        let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
        let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
        let _ := (<- JR.call l_values "add_1" #[l_time])
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        let _ := (<- JR.call this "setDefault_1" #[(<- JR.call this "getLastId_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_StreetAddressesEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "commonStrings") "SUCCESS"), this, (JV.str "add")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StreetAddressesEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "commonStrings") "FAILURE"), this, (JV.str "add"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_address : JV := (JR.arg jargs 0)
    try
        let mut l_addressHashMap : JV := (<- JR.call l_address "toHashMap_0" #[])
        let mut l_whereKeyValuePairs : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_whereKeyValuePairs "put_2" #[(<- JR.getStatic "StreetAddressData" "ID"), (<- JR.call l_address "getId_0" #[])])
        let _ := (<- JR.call l_whereKeyValuePairs "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), (<- JR.getField this "userName")])
        let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_2" #[l_whereKeyValuePairs, l_addressHashMap])
        let _ := (<- JR.call this "setDefault_1" #[(<- JR.call l_address "getId_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_StreetAddressesEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "commonStrings") "SUCCESS"), this, (JV.str "update")])
            pure ()
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StreetAddressesEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "commonStrings") "FAILURE"), this, (JV.str "add"), l_e])
                pure ()
            pure ()
        else
            throw jex2
    pure JV.null


def m_getLastId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "getLargestIntegerInColumnWhere_3" #[(<- JR.getStatic "StreetAddressData" "ID"), (<- JR.getStatic "UserData" "USERNAME"), (<- JR.getField this "userName")])


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_streetAddressVector : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_keyAndValue : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_keyAndValue "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), (<- JR.getField this "userName")])
        let mut l_addressList : JV := (<- JR.callSuper "AbSqlBean" this "getRows_1" #[l_keyAndValue])
        let mut l_size : JV := (JR.asI (<- JR.call l_addressList "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_addressHashMap : JV := (<- JR.call l_addressList "get_1" #[l_index])
                let mut l_streetAddress : JV := (<- JR.new "StreetAddress" #[l_addressHashMap])
                if JR.truth (<- JR.ne l_streetAddress JV.null) then
                    let _ := (<- JR.call l_streetAddressVector "add_1" #[l_streetAddress])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_streetAddressVector
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StreetAddressesEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "commonStrings") "GET"), l_e])
                pure ()
            return JV.null
        else
            throw jex3
    pure JV.null


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.arg jargs 0)
    try
        let mut l_keyAndValue : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_keyAndValue "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), (<- JR.getField this "userName")])
        let _ := (<- JR.call l_keyAndValue "put_2" #[(<- JR.getStatic "StreetAddressData" "ID"), (<- JR.call l_index "toString_0" #[])])
        let mut l_addressHashMap : JV := (<- JR.callSuper "AbSqlBean" this "getRow_1" #[l_keyAndValue])
        if JR.truth (<- JR.ne l_addressHashMap JV.null) then
            return (<- JR.new "StreetAddress" #[l_addressHashMap])
        else
            return JV.null
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StreetAddressesEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "commonStrings") "GET"), l_e])
                pure ()
            return JV.null
        else
            throw jex4
    pure JV.null


def m_getDefault_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_addressHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let mut l_updateKeyAndValue : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_updateKeyAndValue "put_2" #[(<- JR.getStatic "StreetAddressData" "DEFAULT"), (<- JR.getStatic "StreetAddressData" "DEFAULT")])
        let _ := (<- JR.call l_updateKeyAndValue "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), (<- JR.getField this "userName")])
        l_addressHashMap := (<- JR.callSuper "AbSqlBean" this "getRow_1" #[l_updateKeyAndValue])
        if JR.truth (<- JR.ne l_addressHashMap JV.null) then
            let mut l_streetAddress : JV := (<- JR.new "StreetAddress" #[l_addressHashMap])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StreetAddressesEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "commonStrings") "SUCCESS"), this, (JV.str "getDefault")])
                pure ()
            return l_streetAddress
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StreetAddressesEntity") "putF_3" #[(JV.str "No Default Address Found"), this, (JV.str "getDefault")])
                pure ()
            return JV.null
        pure ()
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StreetAddressesEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "commonStrings") "FAILURE"), this, (JV.str "getDefault"), l_e])
                pure ()
            return JV.null
        else
            throw jex5
    pure JV.null


def m_setDefault_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    try
        let mut l_updateKeyAndValue : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let mut l_whereKeyAndValue : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_whereKeyAndValue "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), (<- JR.getField this "userName")])
        let mut l_streetAddress : JV := (<- JR.call this "getDefault_0" #[])
        if JR.truth (<- JR.ne l_streetAddress JV.null) then
            let _ := (<- JR.call l_updateKeyAndValue "put_2" #[(<- JR.getStatic "StreetAddressData" "DEFAULT"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
            let _ := (<- JR.call l_whereKeyAndValue "put_2" #[(<- JR.getStatic "StreetAddressData" "ID"), (<- JR.call l_streetAddress "getId_0" #[])])
            let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_2" #[l_whereKeyAndValue, l_updateKeyAndValue])
            pure ()
        let _ := (<- JR.call l_whereKeyAndValue "put_2" #[(<- JR.getStatic "StreetAddressData" "ID"), l_value])
        let _ := (<- JR.call l_updateKeyAndValue "put_2" #[(<- JR.getStatic "StreetAddressData" "DEFAULT"), (<- JR.getStatic "StreetAddressData" "DEFAULT")])
        let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_2" #[l_whereKeyAndValue, l_updateKeyAndValue])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_StreetAddressesEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "commonStrings") "SUCCESS"), this, (JV.str "setDefault")])
            pure ()
        pure ()
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StreetAddressesEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "commonStrings") "FAILURE"), this, (JV.str "setShippingAddress"), l_e])
                pure ()
            pure ()
        else
            throw jex6
    pure JV.null


def m_getUserName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userName")


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "sqlStrings") "CREATE_TABLE")]) "append_1" #[(<- JR.callInherited this "StreetAddressesEntity" "getTableName_0" #[])]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "sqlStrings") "START")]) "append_1" #[(<- JR.getStatic "StreetAddressData" "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL")]) "append_1" #[(<- JR.getStatic "UserData" "USERNAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "StreetAddressData" "DEFAULT")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "StreetAddressData" "NAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "StreetAddressData" "STREET")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "StreetAddressData" "CITY")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "StreetAddressData" "STATE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "StreetAddressData" "CODE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getStatic "StreetAddressData" "COUNTRY")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "sqlStrings") "PRIMARY_KEY")]) "append_1" #[(<- JR.getStatic "StreetAddressData" "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StreetAddressesEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_drop_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "UserDbInitInfo" #[])]
    let _ <- jfields this
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "UserDbInitInfo" #[])]
    let _ <- jfields this
    JR.setField this "userName" l_userName
    pure this

initialize JR.registerClass {
    name := "StreetAddressesEntity",
    javaName := "org.allbinary.data.tables.user.address.StreetAddressesEntity",
    super := "AbSqlBean",
    interfaces := #["StreetAddressesEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_StreetAddressesEntity", JV.null), ("userName", JV.null)],
    statics := #[],
    methods := #[
        ("remove_1", #["Integer"], false, m_remove_1), 
        ("add_1", #["StreetAddress"], false, m_add_1), 
        ("add_2", #["StreetAddress", "String"], false, m_add_2), 
        ("update_1", #["StreetAddress"], false, m_update_1), 
        ("getLastId_0", #[], false, m_getLastId_0), 
        ("get_0", #[], false, m_get_0), 
        ("get_1", #["Integer"], false, m_get_1), 
        ("getDefault_0", #[], false, m_getDefault_0), 
        ("setDefault_1", #["String"], false, m_setDefault_1), 
        ("getUserName_0", #[], false, m_getUserName_0), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("drop_0", #[], false, m_drop_0), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StreetAddressesEntity


