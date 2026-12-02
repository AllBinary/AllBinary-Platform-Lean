-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbSqlTable

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_AbSqlTable" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "METHOD_CREATED_TABLE" (JV.str "createTable()")
    JR.setField this "METHOD_DROP_TABLE" (JV.str "dropTable()")
    JR.setField this "TABLE_CREATION_SUCCESS" (JV.str "Table Creation Successful: ")
    JR.setField this "DROPPED_SUCCESS" (JV.str " Dropped Successfully")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setTableName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tableName : JV := (JR.arg jargs 0)
    JR.setField this "tableName" l_tableName
    pure JV.null


def m_getTableName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "tableName")


def m_createTable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callInherited this "AbSqlTable" "executeSQLStatement_1" #[l_data])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlTable") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.getField this "TABLE_CREATION_SUCCESS") (<- JR.getField this "tableName")) (JV.str " with statement: ")) l_data), this, (<- JR.getField this "METHOD_CREATED_TABLE")])
            pure ()
        return (<- JR.concat (<- JR.getField this "tableName") (<- JR.getField (<- JR.getInherited this "AbSqlTable" "sqlStrings") "CREATE_RETURN"))
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlTable") "put_4" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Table Creation Failed: ") (<- JR.getField this "tableName")) (JV.str " with statement: ")) l_data), this, (<- JR.getField this "METHOD_CREATED_TABLE"), l_e])
                pure ()
            return (<- JR.concat (<- JR.concat (JV.str "Failed to Create ") (<- JR.getField this "tableName")) (JV.str " table."))
        else
            throw jex0
    pure JV.null


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sqlStatement : JV := (<- JR.concat (<- JR.getField (<- JR.getInherited this "AbSqlTable" "sqlStrings") "DROP_TABLE") (<- JR.getField this "tableName"))
    try
        let _ := (<- JR.callInherited this "AbSqlTable" "executeSQLStatement_1" #[l_sqlStatement])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlTable") "putF_3" #[(<- JR.concat (<- JR.getInherited this "AbSqlTable" "SUCCESS_SQL_STATEMENT") l_sqlStatement), this, (<- JR.getField this "METHOD_DROP_TABLE")])
            pure ()
        return (<- JR.concat (<- JR.getField this "tableName") (<- JR.getField this "DROPPED_SUCCESS"))
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlTable") "put_4" #[(<- JR.concat (<- JR.getInherited this "AbSqlTable" "FAILED_SQL_STATEMENT") l_sqlStatement), this, (<- JR.getField this "METHOD_DROP_TABLE"), l_e])
                pure ()
            return (<- JR.concat (<- JR.concat (JV.str "Failed to Drop ") (<- JR.getField this "tableName")) (JV.str " table."))
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_databaseConnectionInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AbSqlBasic" this #[l_databaseConnectionInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbSqlTable",
    javaName := "org.allbinary.logic.communication.sql.AbSqlTable",
    super := "AbSqlBasic",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_AbSqlTable", JV.null), ("tableName", JV.null), ("METHOD_CREATED_TABLE", JV.null), ("METHOD_DROP_TABLE", JV.null), ("TABLE_CREATION_SUCCESS", JV.null), ("DROPPED_SUCCESS", JV.null)],
    statics := #[],
    methods := #[
        ("setTableName_1", #["String"], false, m_setTableName_1), 
        ("getTableName_0", #[], false, m_getTableName_0), 
        ("createTable_1", #["String"], false, m_createTable_1), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("jinit_1", #["DbConnectionInfo"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbSqlTable


