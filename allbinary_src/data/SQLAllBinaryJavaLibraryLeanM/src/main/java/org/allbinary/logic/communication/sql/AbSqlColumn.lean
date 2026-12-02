-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbSqlColumn

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_AbSqlColumn" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "LARGEST_INT_VALUE_IN_COLUMN" (JV.str "\nLargest Int Value in column: ")
    JR.setField this "METHOD_GET_LARGETS_INTEGER_IN_COLUMN" (JV.str "getLargestIntegerInColumn")
    JR.setField this "METHOD_GET_COLUMN" (JV.str "getColumn")
    JR.setField this "METHOD_GET_COLUMN_WHERE" (JV.str "getColumnWhere")
    JR.setField this "INVALID_RESULT" (JV.str "-1")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getLargestIntegerInColumnWhere_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_columnName : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.arg jargs 2)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "SELECT")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_columnName])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "FROM")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlColumn" "getTableName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "WHERE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "EQUAL_QUOTE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_value])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "CLOSE_QUOTE")])
    let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
    try
        let mut l_largest : JV := (JR.asI (JV.int 0))
        let mut l_rset : JV := (<- JR.callInherited this "AbSqlColumn" "executeSQLStatement_1" #[l_sqlStatement])
        repeat
            if !(JR.truth (<- JR.call l_rset "next_0" #[])) then break
            let mut l_intValue : JV := (JR.asI (<- JR.call l_rset "getInt_1" #[l_columnName]))
            if JR.truth (<- JR.gt l_intValue l_largest) then
                l_largest := (JR.asI l_intValue)
                pure ()
            pure ()
        let mut l_largestAsString : JV := (<- JR.call (<- JR.new "Integer" #[l_largest]) "toString_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "SQL_STATEMENT_LABEL")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_sqlStatement])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "LARGEST_INT_VALUE_IN_COLUMN")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_largestAsString])
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlColumn") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "METHOD_GET_LARGETS_INTEGER_IN_COLUMN")])
            pure ()
        return l_largestAsString
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlColumn") "put_4" #[(<- JR.concat (<- JR.getInherited this "AbSqlColumn" "FAILED_SQL_STATEMENT") l_sqlStatement), this, (<- JR.getField this "METHOD_GET_LARGETS_INTEGER_IN_COLUMN"), l_e])
                pure ()
            return (<- JR.getField this "INVALID_RESULT")
        else
            throw jex0
    pure JV.null


def m_getColumn_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_columnName : JV := (JR.arg jargs 0)
    let mut l_column : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "SELECT")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_columnName])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "FROM")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlColumn" "getTableName_0" #[])])
    let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
    try
        let mut l_rset : JV := (<- JR.callInherited this "AbSqlColumn" "executeSQLStatement_1" #[l_sqlStatement])
        repeat
            if !(JR.truth (<- JR.call l_rset "next_0" #[])) then break
            let mut l_field : JV := (<- JR.call (<- JR.call l_rset "getObject_1" #[l_columnName]) "toString_0" #[])
            let _ := (<- JR.call l_column "add_1" #[l_field])
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "SQL_STATEMENT_LABEL")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_sqlStatement])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "COLUMN_VALUE")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_column "toString_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlColumn") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "METHOD_GET_COLUMN")])
            pure ()
        return l_column
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlColumn") "put_4" #[(<- JR.concat (<- JR.getInherited this "AbSqlColumn" "FAILED_SQL_STATEMENT") l_sqlStatement), this, (<- JR.getField this "METHOD_GET_COLUMN"), l_e])
                pure ()
            return l_column
        else
            throw jex1
    pure JV.null


def m_getColumnWhere_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_columnName : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.arg jargs 2)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "SELECT")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_columnName])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "FROM")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlColumn" "getTableName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "WHERE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "EQUAL_QUOTE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_value])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "CLOSE_QUOTE")])
    let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
    let mut l_column : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_rset : JV := JV.null
    let mut l_field : JV := JV.null
    try
        l_rset := (<- JR.callInherited this "AbSqlColumn" "executeSQLStatement_1" #[l_sqlStatement])
        repeat
            if !(JR.truth (<- JR.call l_rset "next_0" #[])) then break
            l_field := (<- JR.call (<- JR.call l_rset "getObject_1" #[l_columnName]) "toString_0" #[])
            let _ := (<- JR.call l_column "add_1" #[l_field])
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "SQL_STATEMENT_LABEL")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_sqlStatement])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlColumn" "sqlStrings") "COLUMN_VALUE")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_column "toString_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlColumn") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "METHOD_GET_COLUMN_WHERE")])
            pure ()
        return l_column
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlColumn") "put_4" #[(<- JR.concat (<- JR.getInherited this "AbSqlColumn" "FAILED_SQL_STATEMENT") l_sqlStatement), this, (<- JR.getField this "METHOD_GET_COLUMN_WHERE"), l_e])
                pure ()
            return l_column
        else
            throw jex2
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_databaseConnectionInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AbSqlTable" this #[l_databaseConnectionInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbSqlColumn",
    javaName := "org.allbinary.logic.communication.sql.AbSqlColumn",
    super := "AbSqlTable",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_AbSqlColumn", JV.null), ("LARGEST_INT_VALUE_IN_COLUMN", JV.null), ("METHOD_GET_LARGETS_INTEGER_IN_COLUMN", JV.null), ("METHOD_GET_COLUMN", JV.null), ("METHOD_GET_COLUMN_WHERE", JV.null), ("INVALID_RESULT", JV.null)],
    statics := #[],
    methods := #[
        ("getLargestIntegerInColumnWhere_3", #["String", "String", "String"], false, m_getLargestIntegerInColumnWhere_3), 
        ("getColumn_1", #["String"], false, m_getColumn_1), 
        ("getColumnWhere_3", #["String", "String", "String"], false, m_getColumnWhere_3), 
        ("jinit_1", #["DbConnectionInfo"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbSqlColumn


