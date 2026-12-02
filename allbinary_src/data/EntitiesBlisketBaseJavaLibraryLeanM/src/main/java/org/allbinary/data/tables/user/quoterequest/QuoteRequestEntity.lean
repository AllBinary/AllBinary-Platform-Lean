-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user.quoterequest
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_QuoteRequestEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_QuoteRequestEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "tableName_QuoteRequestEntity" (JV.str "quoterequest")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_QuoteRequestEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "commonStrings") "SUCCESS"), this, (<- JR.getInherited this "QuoteRequestEntity" "INSERT")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_QuoteRequestEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "commonStrings") "FAILURE"), this, (<- JR.getInherited this "QuoteRequestEntity" "INSERT"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_get_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_id : JV := (JR.asI (JR.arg jargs 1))
    let mut l_row : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_row "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), l_userName])
    let _ := (<- JR.call l_row "put_2" #[(<- JR.getField (<- JR.callStatic "QuoteRequestData" "getInstance_0" #[]) "ID"), (<- JR.callStatic "Integer" "toString_1" #[l_id])])
    let mut l_quoteRequestHashMap : JV := (<- JR.callSuper "AbSqlBean" this "getRow_1" #[l_row])
    if JR.truth (<- JR.ne l_quoteRequestHashMap JV.null) then
        return (<- JR.new "QuoteRequest" #[l_quoteRequestHashMap])
    else
        return JV.null
    pure JV.null


def m_getIds_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "AbSqlBean" this "getColumnWhere_3" #[(<- JR.getField (<- JR.callStatic "QuoteRequestData" "getInstance_0" #[]) "ID"), (<- JR.getStatic "UserData" "USERNAME"), l_userName])


def m_deleteWhere_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_2" #[l_key, l_value])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_QuoteRequestEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "commonStrings") "SUCCESS"), this, (JV.str "deleteWhere")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_QuoteRequestEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "commonStrings") "FAILURE"), this, (JV.str "deleteWhere"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_quoteRequestData : JV := (<- JR.callStatic "QuoteRequestData" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "sqlStrings") "CREATE_TABLE")]) "append_1" #[(<- JR.getField this "tableName_QuoteRequestEntity")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "sqlStrings") "START")])
    let _ := (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_quoteRequestData "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "UserData" "USERNAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_quoteRequestData "PROJECT_INFO")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_quoteRequestData "CUSTOMER_COMMENTS")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_quoteRequestData "BUDGET")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_quoteRequestData "TIMEFRAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_quoteRequestData "COMMENTS")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "sqlStrings") "PRIMARY_KEY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_quoteRequestData "ID")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_result : JV := (<- JR.new "String" #[(<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])])
    return l_result


def m_update_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_updatedValues : JV := (JR.arg jargs 1)
    let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_3" #[(<- JR.getStatic "UserData" "USERNAME"), l_userName, l_updatedValues])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "UserDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "QuoteRequestEntity" "setTableName_1" #[(<- JR.getField this "tableName_QuoteRequestEntity")])
    pure this

initialize JR.registerClass {
    name := "QuoteRequestEntity",
    javaName := "org.allbinary.data.tables.user.quoterequest.QuoteRequestEntity",
    super := "AbSqlBean",
    interfaces := #["QuoteRequestEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_QuoteRequestEntity", JV.null), ("tableName_QuoteRequestEntity", JV.null)],
    statics := #[],
    methods := #[
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("get_2", #["String", "int"], false, m_get_2), 
        ("getIds_1", #["String"], false, m_getIds_1), 
        ("deleteWhere_2", #["String", "String"], false, m_deleteWhere_2), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("update_2", #["String", "HashMap"], false, m_update_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_QuoteRequestEntity


