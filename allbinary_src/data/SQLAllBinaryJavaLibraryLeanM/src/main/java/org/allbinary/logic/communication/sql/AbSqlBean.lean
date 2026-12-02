-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbSqlBean

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_AbSqlBean" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "METHOD_GET_FIELD" (JV.str "getField")
    JR.setField this "METHOD_IS_SUBSET_OF_ENTRY" (JV.str "isSubsetOfEntry")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getField_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let mut l_requestedField : JV := (JR.arg jargs 2)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "SELECT")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_requestedField])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "FROM")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlBean" "getTableName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "WHERE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "EQUAL_QUOTE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_value])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "CLOSE_QUOTE")])
    let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
    try
        let mut l_field : JV := (<- JR.getField (<- JR.getInherited this "AbSqlBean" "stringUtil") "EMPTY_STRING")
        let mut l_rset : JV := (<- JR.callInherited this "AbSqlBean" "executeSQLStatement_1" #[l_sqlStatement])
        repeat
            if !(JR.truth (<- JR.call l_rset "next_0" #[])) then break
            l_field := (<- JR.call l_rset "getString_1" #[l_requestedField])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "SQL_STATEMENT_LABEL")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_sqlStatement])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "FIELD_VALUE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_field])
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlBean") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "METHOD_GET_FIELD")])
                pure ()
            return l_field
        return JV.null
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlBean") "put_4" #[(<- JR.concat (<- JR.getInherited this "AbSqlBean" "FAILED_SQL_STATEMENT") l_sqlStatement), this, (<- JR.getField this "METHOD_GET_FIELD"), l_e])
                pure ()
            return (<- JR.concat (<- JR.getInherited this "AbSqlBean" "FAILED_SQL_STATEMENT") l_sqlStatement)
        else
            throw jex0
    pure JV.null


def m_getField_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keysAndValues : JV := (JR.arg jargs 0)
    let mut l_requestedField : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "SELECT")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_requestedField])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "FROM")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlBean" "getTableName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "WHERE")])
    try
        let mut l_field : JV := (<- JR.getField (<- JR.getInherited this "AbSqlBean" "stringUtil") "EMPTY_STRING")
        let mut l_set : JV := (<- JR.call l_keysAndValues "keySet_0" #[])
        let mut l_keyArray : JV := (<- JR.call l_set "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
        let mut l_key : JV := JV.null
        let mut l_value : JV := JV.null
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_size)) then break
                l_key := (<- JR.aget l_keyArray l_i)
                l_value := (<- JR.new "String" #[(<- JR.call l_keysAndValues "get_1" #[l_key])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "EQUAL_QUOTE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_value])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "CLOSE_QUOTE")])
                if JR.truth (<- JR.lt l_i (<- JR.sub l_size (JV.int 1))) then
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "AND")])
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let mut l_rset : JV := (<- JR.callInherited this "AbSqlBean" "executeSQLStatement_1" #[l_sqlStatement])
        repeat
            if !(JR.truth (<- JR.call l_rset "next_0" #[])) then break
            l_field := (<- JR.call l_rset "getString_1" #[l_requestedField])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "SQL_STATEMENT_LABEL")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_sqlStatement])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "FIELD_VALUE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_field])
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlBean") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "METHOD_GET_FIELD")])
                pure ()
            return l_field
        return JV.null
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlBean") "put_4" #[(<- JR.concat (<- JR.getInherited this "AbSqlBean" "FAILED_SQL_STATEMENT") l_sqlStatement), this, (<- JR.getField this "METHOD_GET_FIELD"), l_e])
                pure ()
            return (<- JR.concat (<- JR.getInherited this "AbSqlBean" "FAILED_SQL_STATEMENT") l_sqlStatement)
        else
            throw jex1
    pure JV.null


def m_isSubsetOfEntry_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let mut l_columnsAndValues : JV := (JR.arg jargs 2)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "SELECT")])
    try
        let mut l_keyArray : JV := (<- JR.call (<- JR.call l_columnsAndValues "keySet_0" #[]) "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "commonSeps") "SPACE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_size)) then break
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "commonSeps") "SPACE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.aget l_keyArray l_i) "toString_0" #[])])
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "FROM")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlBean" "getTableName_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "WHERE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "EQUAL_QUOTE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_value])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlBean" "sqlStrings") "CLOSE_QUOTE")])
        let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let mut l_rset : JV := (<- JR.callInherited this "AbSqlBean" "executeSQLStatement_1" #[l_sqlStatement])
        let mut l_columnName : JV := JV.null
        let mut l_field : JV := JV.null
        repeat
            if !(JR.truth (<- JR.call l_rset "next_0" #[])) then break
            let mut l_keyArray2 : JV := (<- JR.call (<- JR.call l_columnsAndValues "keySet_0" #[]) "toArray_0" #[])
            let mut l_size2 : JV := (JR.asI (<- JR.alen l_keyArray2))
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i l_size2)) then break
                    l_columnName := (<- JR.call (<- JR.aget l_keyArray2 l_i) "toString_0" #[])
                    l_field := (<- JR.call (<- JR.call l_rset "getObject_1" #[l_columnName]) "toString_0" #[])
                    if JR.truth (<- JR.ne (<- JR.call l_field "compareTo_1" #[(<- JR.call l_columnsAndValues "get_1" #[l_columnName])]) (JV.int 0)) then
                        return (<- JR.getStatic "GLOBALS2" "NOTASUBSET")
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            pure ()
        if JR.truth (<- JR.ne (<- JR.call l_rset "getRow_0" #[]) (JV.int 1)) then
            return (<- JR.getStatic "GLOBALS2" "NOTASUBSET")
        else
            return (<- JR.getStatic "GLOBALS2" "ISASUBSET")
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlBean") "put_4" #[(<- JR.concat (<- JR.getInherited this "AbSqlBean" "FAILED_SQL_STATEMENT") l_sqlStatement), this, (<- JR.getField this "METHOD_IS_SUBSET_OF_ENTRY"), l_e])
                pure ()
            return (<- JR.concat (<- JR.getInherited this "AbSqlBean" "FAILED_SQL_STATEMENT") l_sqlStatement)
        else
            throw jex2
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_databaseConnectionInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AbSqlRow" this #[l_databaseConnectionInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbSqlBean",
    javaName := "org.allbinary.logic.communication.sql.AbSqlBean",
    super := "AbSqlRow",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_AbSqlBean", JV.null), ("METHOD_GET_FIELD", JV.null), ("METHOD_IS_SUBSET_OF_ENTRY", JV.null)],
    statics := #[],
    methods := #[
        ("getField_3", #["String", "String", "String"], false, m_getField_3), 
        ("getField_2", #["HashMap", "String"], false, m_getField_2), 
        ("isSubsetOfEntry_3", #["String", "String", "HashMap"], false, m_isSubsetOfEntry_3), 
        ("jinit_1", #["DbConnectionInfo"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbSqlBean


