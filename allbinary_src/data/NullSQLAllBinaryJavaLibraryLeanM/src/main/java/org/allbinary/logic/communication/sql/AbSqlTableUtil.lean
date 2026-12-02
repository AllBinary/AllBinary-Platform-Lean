-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbSqlTableUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "TABLE_LABEL" (JV.str "Table: ")
    JR.setField this "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "sqlStrings" (<- JR.callStatic "SqlStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AbSqlTableUtil" "instance" (<- JR.new "AbSqlTableUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AbSqlTableUtil" "instance")


def m_backupTable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abSqlTable : JV := (JR.arg jargs 0)
    let mut l_tableName : JV := (<- JR.call l_abSqlTable "getTableName_0" #[])
    return (<- JR.concat (<- JR.concat (<- JR.getField this "TABLE_LABEL") l_tableName) (JV.str " Backup Failed"))


def m_restoreTable_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abSqlTable : JV := (JR.arg jargs 0)
    let mut l_portion : JV := (JR.arg jargs 1)
    let mut l_tableName : JV := (<- JR.call l_abSqlTable "getTableName_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "TABLE_LABEL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_tableName])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Restoration Failed")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbSqlTableUtil",
    javaName := "org.allbinary.logic.communication.sql.AbSqlTableUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("TABLE_LABEL", JV.null), ("stringUtil", JV.null), ("commonStrings", JV.null), ("commonSeps", JV.null), ("sqlStrings", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("backupTable_1", #["AbSqlTable"], false, m_backupTable_1), 
        ("restoreTable_2", #["AbSqlTable", "Portion"], false, m_restoreTable_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbSqlTableUtil


