-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbDatabaseManagement

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_AbDatabaseManagement" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings_AbDatabaseManagement" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "sqlCommandLog" (<- JR.new "StringMaker" #[])
    JR.setField this "GRANT_ALL" (JV.str "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ")
    JR.setField this "DOT_STAR" (JV.str ".*")
    JR.setField this "TO" (JV.str " TO ")
    JR.setField this "AT_LOCALHOST" (JV.str "@localhost")
    JR.setField this "IDENTIFIED_BY" (JV.str " IDENTIFIED BY '")
    JR.setField this "WITH_GRANT_OPTION" (JV.str "' WITH GRANT OPTION")
    JR.setField this "FAILED" (JV.str "Failed")
    JR.setField this "GET_HOST_NAME" (JV.str "getHostName()")
    JR.setField this "METHOD_ADD_USER" (JV.str "addUser()")
    JR.setField this "METHOD_ADD_USERS" (JV.str "addUsers()")
    JR.setField this "METHOD_ADD_DB" (JV.str "addDb()")
    JR.setField this "METHOD_ADD_DATABASES" (JV.str "addDatabases()")
    JR.setField this "METHOD_ADD_TABLES" (JV.str "addTables()")
    JR.setField this "UNABLE_TO_CREATE_USER" (JV.str "Unable to Create User: ")
    JR.setField this "UNABLE_TO_CREATE_DATABASE" (JV.str "Unable to Create Database: ")
    JR.setField this "UNABLE_TO_CREATE_TABLES" (JV.str "Unable to Create Tables")
    JR.setField this "ADD_TABLES_RESULTS_LABEL" (JV.str "Add Table Results: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getHostName_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_addr : JV := (<- JR.callStatic "InetAddress" "getLocalHost_0" #[])
        return (<- JR.call l_addr "getHostName_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbDatabaseManagement") "put_4" #[(<- JR.getField this "FAILED"), this, (<- JR.getField this "GET_HOST_NAME"), l_e])
            return JV.null
        else
            throw jex0
    pure JV.null


def m_addDbUser_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hostName : JV := (JR.arg jargs 0)
    let mut l_db : JV := (JR.arg jargs 1)
    let mut l_userName : JV := (JR.arg jargs 2)
    let mut l_password : JV := (JR.arg jargs 3)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "GRANT_ALL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_db])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "DOT_STAR")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "TO")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_userName])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_hostName])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "IDENTIFIED_BY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_password])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "WITH_GRANT_OPTION")])
    let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call (<- JR.getField this "sqlCommandLog") "append_1" #[l_sqlStatement])
    let _ := (<- JR.call (<- JR.getField this "sqlCommandLog") "append_1" #[(<- JR.getField (<- JR.getInherited this "AbDatabaseManagement" "commonSeps") "NEW_LINE")])
    let _ := (<- JR.callSuper "AbSqlBean" this "executeSQLStatement_1" #[l_sqlStatement])
    return (JV.bool true)


def m_addDbUser_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_db : JV := (JR.arg jargs 0)
    let mut l_userName : JV := (JR.arg jargs 1)
    let mut l_password : JV := (JR.arg jargs 2)
    try
        let _ := (<- JR.call this "addDbUser_4" #[(<- JR.getField this "AT_LOCALHOST"), l_db, l_userName, l_password])
        let mut l_hostName : JV := (<- JR.call this "getHostName_0" #[])
        if JR.truth (<- JR.ne l_hostName JV.null) then
            let _ := (<- JR.call this "addDbUser_4" #[l_hostName, l_db, l_userName, l_password])
            pure ()
        return (JV.bool true)
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbDatabaseManagement") "put_4" #[(<- JR.concat (<- JR.getField this "UNABLE_TO_CREATE_USER") l_userName), this, (<- JR.getField this "METHOD_ADD_USER"), l_e])
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_addDb_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_db : JV := (JR.arg jargs 0)
    try
        let mut l_sqlStatement : JV := (<- JR.concat (<- JR.getField (<- JR.getInherited this "AbDatabaseManagement" "sqlStrings") "CREATE_DATABASE") l_db)
        let _ := (<- JR.call (<- JR.getField this "sqlCommandLog") "append_1" #[l_sqlStatement])
        let _ := (<- JR.call (<- JR.getField this "sqlCommandLog") "append_1" #[(<- JR.getField (<- JR.getInherited this "AbDatabaseManagement" "commonSeps") "NEW_LINE")])
        let _ := (<- JR.callSuper "AbSqlBean" this "executeSQLStatement_1" #[l_sqlStatement])
        return (JV.bool true)
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbDatabaseManagement") "put_4" #[(<- JR.concat (<- JR.getField this "UNABLE_TO_CREATE_DATABASE") l_db), this, (<- JR.getField this "METHOD_ADD_DB"), l_e])
            return (JV.bool false)
        else
            throw jex2
    pure JV.null


def jinit_1_DatabaseConnectionInfoInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_databaseConnectionInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AbSqlBean" this #[l_databaseConnectionInfoInterface]
    let _ <- jfields this
    pure this


def jinit_1_DbConnectionInfo (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_connectionInfo : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AbSqlBean" this #[l_connectionInfo]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbDatabaseManagement",
    javaName := "org.allbinary.logic.communication.sql.AbDatabaseManagement",
    super := "AbSqlBean",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_AbDatabaseManagement", JV.null), ("commonStrings_AbDatabaseManagement", JV.null), ("sqlCommandLog", JV.null), ("GRANT_ALL", JV.null), ("DOT_STAR", JV.null), ("TO", JV.null), ("AT_LOCALHOST", JV.null), ("IDENTIFIED_BY", JV.null), ("WITH_GRANT_OPTION", JV.null), ("FAILED", JV.null), ("GET_HOST_NAME", JV.null), ("METHOD_ADD_USER", JV.null), ("METHOD_ADD_USERS", JV.null), ("METHOD_ADD_DB", JV.null), ("METHOD_ADD_DATABASES", JV.null), ("METHOD_ADD_TABLES", JV.null), ("UNABLE_TO_CREATE_USER", JV.null), ("UNABLE_TO_CREATE_DATABASE", JV.null), ("UNABLE_TO_CREATE_TABLES", JV.null), ("ADD_TABLES_RESULTS_LABEL", JV.null)],
    statics := #[],
    methods := #[
        ("getHostName_0", #[], false, m_getHostName_0), 
        ("addDbUser_4", #["String", "String", "String", "String"], false, m_addDbUser_4), 
        ("addDbUser_3", #["String", "String", "String"], false, m_addDbUser_3), 
        ("addDb_1", #["String"], false, m_addDb_1), 
        ("jinit_1", #["DatabaseConnectionInfoInterface"], false, jinit_1_DatabaseConnectionInfoInterface), 
        ("jinit_1", #["DbConnectionInfo"], false, jinit_1_DbConnectionInfo)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbDatabaseManagement


