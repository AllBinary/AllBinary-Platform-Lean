-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbSqlBasic

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "sqlConnectionPool" (<- JR.callStatic "SqlConnectionPool" "getInstance_0" #[])
    JR.setField this "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "stdUtil" (<- JR.callStatic "StdUtil" "getInstance_0" #[])
    JR.setField this "sqlTypeStrings" (<- JR.callStatic "SqlTypeStrings" "getInstance_0" #[])
    JR.setField this "sqlStrings" (<- JR.callStatic "SqlStrings" "getInstance_0" #[])
    JR.setField this "INSERT" (JV.str "insert")
    JR.setField this "UPDATE" (JV.str "update")
    JR.setField this "FAILED_SQL_STATEMENT" (JV.str "Failed\nSQL Statement: ")
    JR.setField this "SUCCESS_SQL_STATEMENT" (JV.str "Success\nSQL Statement: ")
    JR.setField this "METHOD_EXECUTED_SQL_STATEMENT" (JV.str "executedSQLStatement")
    JR.setField this "METHOD_CREATE" (JV.str "create")
    JR.setField this "DATABASE_CREATED_LABEL" (JV.str "Database Created: ")
    JR.setField this "DATABASE_CREATION_FAILED_LABEL" (JV.str "Database Creation Failed: ")
    JR.setField this "SQL_CONNECTION_FAILED" (JV.str "SQL Connection Failed")
    JR.setField this "SQL_CONNECTION_RETRYING" (JV.str "SQL Connection Retrying")
    JR.setField this "SQL_CONNECTION_RETRY" (JV.str "SQL Connection Retry")
    JR.setField this "METHOD_CREATE_CONNECTION" (JV.str "createConnection()")
    JR.setField this "METHOD_INITIALIZE" (JV.str "initialize")
    JR.setField this "LOAD_JDBC_DRIVER_FAILED_LABEL" (JV.str "Load JDBC Driver Failed: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_executeSQLStatement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_statement : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call this "initialize_0" #[])
        let mut l_stmt : JV := (<- JR.call (<- JR.getField this "conn") "createStatement_0" #[])
        let _ := (<- JR.call l_stmt "execute_1" #[l_statement])
        let mut l_rset : JV := (<- JR.call l_stmt "getResultSet_0" #[])
        let _ := (<- JR.call l_stmt "close_0" #[])
        let mut l_tempConnection : JV := (<- JR.getField this "conn")
        JR.setField this "conn" JV.null
        let _ := (<- JR.call (<- JR.getField this "sqlConnectionPool") "add_2" #[(<- JR.call (<- JR.call this "getDatabaseConnectionInfoInterface_0" #[]) "getUrl_0" #[]), l_tempConnection])
        return l_rset
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["SQLException"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (<- JR.getField this "FAILED_SQL_STATEMENT") l_statement), this, (<- JR.getField this "METHOD_EXECUTED_SQL_STATEMENT"), l_e])
                pure ()
            let _ := (<- JR.call (<- JR.getField this "conn") "close_0" #[])
            JR.setField this "conn" JV.null
            throw l_e
        else
            throw jex0
    pure JV.null


def m_create_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_databaseName : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call this "executeSQLStatement_1" #[(<- JR.concat (<- JR.getField (<- JR.getField this "sqlStrings") "CREATE_DATABASE") l_databaseName)])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "DATABASE_CREATED_LABEL") l_databaseName), this, (<- JR.getField this "METHOD_CREATE")])
            pure ()
        return (<- JR.concat l_databaseName (<- JR.getField (<- JR.getField this "sqlStrings") "CREATE_RETURN"))
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (<- JR.getField this "DATABASE_CREATION_FAILED_LABEL") l_databaseName), this, (<- JR.getField this "METHOD_CREATE"), l_e])
                pure ()
            return (<- JR.concat (<- JR.getField this "DATABASE_CREATION_FAILED_LABEL") l_databaseName)
        else
            throw jex1
    pure JV.null


def m_createConnection_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        JR.setField this "conn" (<- JR.call (<- JR.getField this "sqlConnectionPool") "get_1" #[(<- JR.call (<- JR.call this "getDatabaseConnectionInfoInterface_0" #[]) "getUrl_0" #[])])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["SQLException"]) then
            let mut l_se : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField this "SQL_CONNECTION_RETRYING"), this, (<- JR.getField this "METHOD_CREATE_CONNECTION"), l_se])
                pure ()
            try
                let _ := (<- JR.call (<- JR.callStatic "Thread" "currentThread_0" #[]) "sleep_1" #[(JV.int 2000)])
                if JR.truth (<- JR.lt (<- JR.getField this "connectAttemptCounter") (JV.int 10)) then
                    JR.setField this "connectAttemptCounter" (JR.inc (<- JR.getField this "connectAttemptCounter"))
                    let _ := (<- JR.call this "initialize_0" #[])
                    pure ()
                pure ()
            catch jex3 =>
                if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
                    let mut l_e : JV := jex3
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (<- JR.getField this "SQL_CONNECTION_RETRY") (<- JR.call l_se "getMessage_0" #[])), this, (<- JR.getField this "METHOD_CREATE_CONNECTION"), l_e])
                        pure ()
                    pure ()
                else
                    throw jex3
            pure ()
        else
            throw jex2
    pure JV.null


def m_initialize_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if true then
            try
                let mut l_loader : JV := (<- JR.call (<- JR.callStatic "Thread" "currentThread_0" #[]) "getContextClassLoader_0" #[])
                let mut l_jdbcDriverClass : JV := (<- JR.call l_loader "loadClass_1" #[(<- JR.call (<- JR.call this "getDatabaseConnectionInfoInterface_0" #[]) "getJdbcDriver_0" #[])])
                let _ := (<- JR.call l_jdbcDriverClass "newInstance_0" #[])
                pure ()
            catch jex5 =>
                if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
                    let mut l_e : JV := jex5
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (<- JR.getField this "LOAD_JDBC_DRIVER_FAILED_LABEL") (<- JR.call (<- JR.call this "getDatabaseConnectionInfoInterface_0" #[]) "getJdbcDriver_0" #[])), this, (<- JR.getField this "METHOD_INITIALIZE"), l_e])
                        pure ()
                    pure ()
                else
                    throw jex5
            pure ()
        let _ := (<- JR.call this "createConnection_0" #[])
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_se : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField this "SQL_CONNECTION_FAILED"), this, (<- JR.getField this "METHOD_INITIALIZE"), l_se])
                pure ()
            pure ()
        else
            throw jex4
    pure JV.null


def m_getDatabaseConnectionInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "databaseConnectionInfoInterface")


def m_setDatabaseConnectionInfoInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_databaseConnectionInfoInterface : JV := (JR.arg jargs 0)
    JR.setField this "databaseConnectionInfoInterface" l_databaseConnectionInfoInterface
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_databaseConnectionInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "databaseConnectionInfoInterface" l_databaseConnectionInfoInterface
    JR.setField this "connectAttemptCounter" (JR.asI (JV.int 0))
    JR.setField this "conn" JV.null
    pure this

initialize JR.registerClass {
    name := "AbSqlBasic",
    javaName := "org.allbinary.logic.communication.sql.AbSqlBasic",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("sqlConnectionPool", JV.null), ("databaseConnectionInfoInterface", JV.null), ("connectAttemptCounter", (JV.int 0)), ("conn", JV.null), ("stringUtil", JV.null), ("commonStrings", JV.null), ("commonSeps", JV.null), ("stdUtil", JV.null), ("sqlTypeStrings", JV.null), ("sqlStrings", JV.null), ("INSERT", JV.null), ("UPDATE", JV.null), ("FAILED_SQL_STATEMENT", JV.null), ("SUCCESS_SQL_STATEMENT", JV.null), ("METHOD_EXECUTED_SQL_STATEMENT", JV.null), ("METHOD_CREATE", JV.null), ("DATABASE_CREATED_LABEL", JV.null), ("DATABASE_CREATION_FAILED_LABEL", JV.null), ("SQL_CONNECTION_FAILED", JV.null), ("SQL_CONNECTION_RETRYING", JV.null), ("SQL_CONNECTION_RETRY", JV.null), ("METHOD_CREATE_CONNECTION", JV.null), ("METHOD_INITIALIZE", JV.null), ("LOAD_JDBC_DRIVER_FAILED_LABEL", JV.null)],
    statics := #[],
    methods := #[
        ("executeSQLStatement_1", #["String"], false, m_executeSQLStatement_1), 
        ("create_1", #["String"], false, m_create_1), 
        ("createConnection_0", #[], false, m_createConnection_0), 
        ("initialize_0", #[], false, m_initialize_0), 
        ("getDatabaseConnectionInfoInterface_0", #[], false, m_getDatabaseConnectionInfoInterface_0), 
        ("setDatabaseConnectionInfoInterface_1", #["DbConnectionInfo"], false, m_setDatabaseConnectionInfoInterface_1), 
        ("jinit_1", #["DbConnectionInfo"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbSqlBasic


