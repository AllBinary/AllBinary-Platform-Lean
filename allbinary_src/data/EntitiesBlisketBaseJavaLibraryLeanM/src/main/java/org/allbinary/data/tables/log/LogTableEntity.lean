-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.log
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LogTableEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "tableName_LogTableEntity" (JV.str "log")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeHttpRequestInfoData : JV := (<- JR.callStatic "AbeHttpRequestInfoData" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "LogTableEntity" "sqlStrings") "CREATE_TABLE")]) "append_1" #[(<- JR.getField this "tableName_LogTableEntity")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "LogTableEntity" "sqlStrings") "START")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "LogTableEntity" "sqlStrings") "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "LogTableEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField l_abeHttpRequestInfoData "HTTP_USER_AGENT")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "LogTableEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField l_abeHttpRequestInfoData "REMOTE_HOST")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "LogTableEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN")]) "append_1" #[(<- JR.getField l_abeHttpRequestInfoData "REMOTE_ADDRESS")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "LogTableEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField l_abeHttpRequestInfoData "REQUEST_FILE_PATH")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "LogTableEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField l_abeHttpRequestInfoData "REMOTE_PORT")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "LogTableEntity" "sqlTypeStrings") "MAX_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "LogTableEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "LogTableEntity" "sqlStrings") "PRIMARY_KEY")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "LogTableEntity" "sqlStrings") "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "LogTableEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_deleteWhere_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_2" #[l_key, l_value])
    pure JV.null


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
    pure JV.null


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "LogDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "LogTableEntity" "setTableName_1" #[(<- JR.getField this "tableName_LogTableEntity")])
    pure this

initialize JR.registerClass {
    name := "LogTableEntity",
    javaName := "org.allbinary.data.tables.log.LogTableEntity",
    super := "AbSqlBean",
    interfaces := #["LogTableEntityInterface"],
    isInterface := false,
    fields := #[("tableName_LogTableEntity", JV.null)],
    statics := #[],
    methods := #[
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("deleteWhere_2", #["String", "String"], false, m_deleteWhere_2), 
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LogTableEntity


