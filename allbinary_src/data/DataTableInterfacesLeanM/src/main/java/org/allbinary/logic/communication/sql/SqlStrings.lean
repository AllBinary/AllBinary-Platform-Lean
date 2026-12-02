-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SqlStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "CREATE_DATABASE" (JV.str "CREATE DATABASE ")
    JR.setField this "DROP_TABLE" (JV.str "DROP TABLE ")
    JR.setField this "CREATE_TABLE" (JV.str "CREATE TABLE ")
    JR.setField this "START" (JV.str " (")
    JR.setField this "SELECT" (JV.str "SELECT ")
    JR.setField this "FROM" (JV.str " FROM ")
    JR.setField this "SELECT_ALL" (JV.str "SELECT *")
    JR.setField this "WHERE" (JV.str " WHERE ")
    JR.setField this "AND" (JV.str " AND ")
    JR.setField this "UPDATE" (JV.str "UPDATE ")
    JR.setField this "SET" (JV.str " SET ")
    JR.setField this "SELECT_ALL_FROM" (<- JR.concat (<- JR.getField this "SELECT_ALL") (<- JR.getField this "FROM"))
    JR.setField this "DELETE" (JV.str "DELETE")
    JR.setField this "LIKE_QUOTE" (JV.str " LIKE \"")
    JR.setField this "INSERT_INTO" (JV.str "INSERT INTO ")
    JR.setField this "VALUES" (JV.str " VALUES ('")
    JR.setField this "ORDER_BY" (JV.str "ORDER BY")
    JR.setField this "COUNT" (JV.str "COUNT(")
    JR.setField this "ASC" (JV.str "ASC")
    JR.setField this "DESC" (JV.str "DESC")
    JR.setField this "PRIMARY_KEY" (JV.str "PRIMARY KEY(")
    JR.setField this "END" (JV.str ") )")
    JR.setField this "EQUAL_QUOTE" (JV.str " = \"")
    JR.setField this "CLOSE_QUOTE" (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "QUOTE")
    JR.setField this "EQUAL_QUOTE_NO_SPACE" (JV.str "=\"")
    JR.setField this "ESCAPE" (JV.str "\\")
    JR.setField this "DOUBLE_ESCAPE" (JV.str "\\\\")
    JR.setField this "MORE_THAN_QUOTE" (JV.str " > \"")
    JR.setField this "LESS_THAN_QUOTE" (JV.str " < \"")
    JR.setField this "SINGLE_QUOTE_COMMA_SEP" (JV.str "','")
    JR.setField this "ID" (JV.str "ID")
    JR.setField this "SQL_STATEMENT_LABEL" (JV.str "SQL Statement: ")
    JR.setField this "COLUMN_VALUE" (JV.str "\nColumn Value: ")
    JR.setField this "CREATE_RETURN" (JV.str " Created Successfully")
    JR.setField this "FIELD_VALUE" (JV.str "\nField Value: ")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "SqlStrings" "instance" (<- JR.new "SqlStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "SqlStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SqlStrings",
    javaName := "org.allbinary.logic.communication.sql.SqlStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("CREATE_DATABASE", JV.null), ("DROP_TABLE", JV.null), ("CREATE_TABLE", JV.null), ("START", JV.null), ("SELECT", JV.null), ("FROM", JV.null), ("SELECT_ALL", JV.null), ("WHERE", JV.null), ("AND", JV.null), ("UPDATE", JV.null), ("SET", JV.null), ("SELECT_ALL_FROM", JV.null), ("DELETE", JV.null), ("LIKE_QUOTE", JV.null), ("INSERT_INTO", JV.null), ("VALUES", JV.null), ("ORDER_BY", JV.null), ("COUNT", JV.null), ("ASC", JV.null), ("DESC", JV.null), ("PRIMARY_KEY", JV.null), ("END", JV.null), ("EQUAL_QUOTE", JV.null), ("CLOSE_QUOTE", JV.null), ("EQUAL_QUOTE_NO_SPACE", JV.null), ("ESCAPE", JV.null), ("DOUBLE_ESCAPE", JV.null), ("MORE_THAN_QUOTE", JV.null), ("LESS_THAN_QUOTE", JV.null), ("SINGLE_QUOTE_COMMA_SEP", JV.null), ("ID", JV.null), ("SQL_STATEMENT_LABEL", JV.null), ("COLUMN_VALUE", JV.null), ("CREATE_RETURN", JV.null), ("FIELD_VALUE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SqlStrings


