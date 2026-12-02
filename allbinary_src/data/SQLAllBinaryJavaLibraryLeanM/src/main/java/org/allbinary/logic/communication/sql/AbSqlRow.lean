-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbSqlRow

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_AbSqlRow" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "EQUAL_QUOTE" (JV.str "=\"")
    JR.setField this "ESCAPE_QUOTES" (JV.str "\\\"")
    JR.setField this "GET_ROW" (JV.str "Row Value: ")
    JR.setField this "METHOD_GET_ROW" (JV.str "getRow()")
    JR.setField this "METHOD_GET_ROWS" (JV.str "getRows()")
    JR.setField this "METHOD_GET_ALL_ROWS" (JV.str "getAllRows()")
    JR.setField this "METHOD_UPDATE_WHERE" (JV.str "updateWhere()")
    JR.setField this "METHOD_GET_ROWS_WHERE_BETWEEN" (JV.str "getRowsWhereBetween()")
    JR.setField this "METHOD_DELETE_WHERE" (JV.str "deleteWhere()")
    JR.setField this "ROW_VALUE_LABEL" (JV.str "Row Value: ")
    JR.setField this "ROW_VALUES_LABEL" (JV.str "Row Values: ")
    JR.setField this "NO_RESULTS_IN_RESULT_SET" (JV.str "No Results in ResultSet")
    JR.setField this "COLUMN_NAME_LABEL" (JV.str "columnName: ")
    JR.setField this "INSERT_END" (JV.str "')")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_value]) then
        return (<- JR.getField (<- JR.getInherited this "AbSqlRow" "stringUtil") "EMPTY_STRING")
    else
        return l_value
    pure JV.null


def m_updateWhere_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let mut l_updatedKeyValuePairs : JV := (JR.arg jargs 2)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "UPDATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlRow" "getTableName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "SET")])
    try
        let mut l_keyArray : JV := (<- JR.call (<- JR.call l_updatedKeyValuePairs "keySet_0" #[]) "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_size)) then break
                let mut l_columnName : JV := (<- JR.call (<- JR.aget l_keyArray l_i) "toString_0" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "commonSeps") "SPACE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_columnName])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "EQUAL_QUOTE")])
                let mut l_columnValue : JV := (<- JR.call l_updatedKeyValuePairs "get_1" #[l_columnName])
                if JR.truth (<- JR.eq l_columnValue JV.null) then
                    l_columnValue := (<- JR.getField (<- JR.getInherited this "AbSqlRow" "stringUtil") "EMPTY_STRING")
                    pure ()
                else
                    l_columnValue := (<- JR.call (<- JR.new "Replace" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "CLOSE_QUOTE"), (<- JR.getField this "ESCAPE_QUOTES")]) "all_1" #[l_columnValue])
                    pure ()
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getValue_1" #[l_columnValue])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "CLOSE_QUOTE")])
                if JR.truth (<- JR.lt l_i (<- JR.sub l_size (JV.int 1))) then
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "commonSeps") "COMMA")])
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "WHERE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "EQUAL_QUOTE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getValue_1" #[l_value])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "CLOSE_QUOTE")])
        let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let _ := (<- JR.callInherited this "AbSqlRow" "executeSQLStatement_1" #[l_sqlStatement])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getInherited this "AbSqlRow" "SUCCESS_SQL_STATEMENT") l_sqlStatement), this, (<- JR.getField this "METHOD_UPDATE_WHERE")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "put_4" #[(<- JR.add (<- JR.getInherited this "AbSqlRow" "FAILED_SQL_STATEMENT") l_stringBuffer), this, (<- JR.getField this "METHOD_UPDATE_WHERE"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_updateWhere_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_whereKeyValuePairs : JV := (JR.arg jargs 0)
    let mut l_updatedKeyValuePairs : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "UPDATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlRow" "getTableName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "SET")])
    try
        let mut l_keyArray : JV := (<- JR.call (<- JR.call l_updatedKeyValuePairs "keySet_0" #[]) "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_size)) then break
                let mut l_columnName : JV := (<- JR.call (<- JR.aget l_keyArray l_i) "toString_0" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "commonSeps") "SPACE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_columnName])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "EQUAL_QUOTE")])
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getField this "COLUMN_NAME_LABEL") l_columnName), this, (<- JR.getField this "METHOD_UPDATE_WHERE")])
                    pure ()
                let mut l_columnValue : JV := (<- JR.call l_updatedKeyValuePairs "get_1" #[l_columnName])
                if JR.truth (<- JR.eq l_columnValue JV.null) then
                    l_columnValue := (<- JR.getField (<- JR.getInherited this "AbSqlRow" "stringUtil") "EMPTY_STRING")
                    pure ()
                else
                    l_columnValue := (<- JR.call (<- JR.new "Replace" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "CLOSE_QUOTE"), (<- JR.getField this "ESCAPE_QUOTES")]) "all_1" #[l_columnValue])
                    pure ()
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getValue_1" #[l_columnValue])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "CLOSE_QUOTE")])
                if JR.truth (<- JR.lt l_i (<- JR.sub l_size (JV.int 1))) then
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "commonSeps") "COMMA")])
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "WHERE")])
        let mut l_set : JV := (<- JR.call l_whereKeyValuePairs "keySet_0" #[])
        let mut l_keyArray2 : JV := (<- JR.call l_set "toArray_0" #[])
        let mut l_size2 : JV := (JR.asI (<- JR.alen l_keyArray2))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_size2)) then break
                let mut l_key : JV := (<- JR.aget l_keyArray2 l_i)
                let mut l_value : JV := (<- JR.call l_whereKeyValuePairs "get_1" #[l_key])
                if true then
                    let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "EQUAL_QUOTE")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getValue_1" #[l_value])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "CLOSE_QUOTE")])
                    if JR.truth (<- JR.lt l_i (<- JR.sub l_size2 (JV.int 1))) then
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "AND")])
                        pure ()
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let _ := (<- JR.callInherited this "AbSqlRow" "executeSQLStatement_1" #[l_sqlStatement])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getInherited this "AbSqlRow" "SUCCESS_SQL_STATEMENT") l_sqlStatement), this, (<- JR.getField this "METHOD_UPDATE_WHERE")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "put_4" #[(<- JR.add (<- JR.getInherited this "AbSqlRow" "FAILED_SQL_STATEMENT") l_stringBuffer), this, (<- JR.getField this "METHOD_UPDATE_WHERE"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def m_deleteWhere_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "DELETE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "FROM")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlRow" "getTableName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "WHERE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "EQUAL_QUOTE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_value])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "CLOSE_QUOTE")])
    try
        let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let _ := (<- JR.callInherited this "AbSqlRow" "executeSQLStatement_1" #[l_sqlStatement])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getInherited this "AbSqlRow" "SUCCESS_SQL_STATEMENT") l_sqlStatement), this, (<- JR.getField this "METHOD_DELETE_WHERE")])
            pure ()
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "put_4" #[(<- JR.concat (<- JR.getInherited this "AbSqlRow" "FAILED_SQL_STATEMENT") (<- JR.call l_stringBuffer "toString_0" #[])), this, (<- JR.getField this "METHOD_DELETE_WHERE"), l_e])
                pure ()
            pure ()
        else
            throw jex2
    pure JV.null


def m_deleteWhere_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keysAndValues : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "DELETE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "FROM")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlRow" "getTableName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "WHERE")])
    try
        let mut l_set : JV := (<- JR.call l_keysAndValues "keySet_0" #[])
        let mut l_keyArray : JV := (<- JR.call l_set "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_size)) then break
                let mut l_key : JV := (<- JR.aget l_keyArray l_i)
                let mut l_value : JV := (<- JR.new "String" #[(<- JR.call l_keysAndValues "get_1" #[l_key])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "EQUAL_QUOTE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getValue_1" #[l_value])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "CLOSE_QUOTE")])
                if JR.truth (<- JR.lt l_i (<- JR.sub l_size (JV.int 1))) then
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "AND")])
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let _ := (<- JR.callInherited this "AbSqlRow" "executeSQLStatement_1" #[l_sqlStatement])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getInherited this "AbSqlRow" "SUCCESS_SQL_STATEMENT") l_sqlStatement), this, (<- JR.getField this "METHOD_DELETE_WHERE")])
            pure ()
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "put_4" #[(<- JR.concat (<- JR.getInherited this "AbSqlRow" "FAILED_SQL_STATEMENT") (<- JR.call l_stringBuffer "toString_0" #[])), this, (<- JR.getField this "METHOD_DELETE_WHERE"), l_e])
                pure ()
            pure ()
        else
            throw jex3
    pure JV.null


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "INSERT_INTO")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlRow" "getTableName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "VALUES")])
    try
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.sub (<- JR.call l_values "size_0" #[]) (JV.int 1)))) then break
                let mut l_value : JV := (<- JR.call this "getValue_1" #[(<- JR.call l_values "get_1" #[l_i])])
                l_value := (<- JR.call (<- JR.new "Replace" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "ESCAPE"), (<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "DOUBLE_ESCAPE")]) "all_1" #[l_value])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_value])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "SINGLE_QUOTE_COMMA_SEP")])
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        let mut l_value : JV := (<- JR.call this "getValue_1" #[(<- JR.call l_values "get_1" #[(<- JR.sub (<- JR.call l_values "size_0" #[]) (JV.int 1))])])
        l_value := (<- JR.call (<- JR.new "Replace" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "ESCAPE"), (<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "DOUBLE_ESCAPE")]) "all_1" #[l_value])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_value])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "INSERT_END")])
        let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let _ := (<- JR.callInherited this "AbSqlRow" "executeSQLStatement_1" #[l_sqlStatement])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getInherited this "AbSqlRow" "SUCCESS_SQL_STATEMENT") l_sqlStatement), this, (<- JR.getInherited this "AbSqlRow" "INSERT")])
            pure ()
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "put_4" #[(<- JR.concat (<- JR.getInherited this "AbSqlRow" "FAILED_SQL_STATEMENT") (<- JR.call l_stringBuffer "toString_0" #[])), this, (<- JR.getInherited this "AbSqlRow" "INSERT"), l_e])
                pure ()
            pure ()
        else
            throw jex4
    pure JV.null


def m_getRow_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keysAndValues : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "SELECT_ALL_FROM")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlRow" "getTableName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "WHERE")])
    try
        let mut l_result : JV := JV.null
        let mut l_set : JV := (<- JR.call l_keysAndValues "keySet_0" #[])
        let mut l_keyArray : JV := (<- JR.call l_set "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_key : JV := (<- JR.aget l_keyArray l_index)
                let mut l_value : JV := (<- JR.new "String" #[(<- JR.call l_keysAndValues "get_1" #[l_key])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "EQUAL_QUOTE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getValue_1" #[l_value])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "CLOSE_QUOTE")])
                if JR.truth (<- JR.lt l_index (<- JR.sub l_size (JV.int 1))) then
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "AND")])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "SQL_STATEMENT_LABEL") l_sqlStatement), this, (<- JR.getField this "METHOD_GET_ROW")])
            pure ()
        let mut l_rset : JV := (<- JR.callInherited this "AbSqlRow" "executeSQLStatement_1" #[l_sqlStatement])
        let mut l_resultSetMetaData : JV := (<- JR.call l_rset "getMetaData_0" #[])
        repeat
            if !(JR.truth (<- JR.call l_rset "next_0" #[])) then break
            l_result := (<- JR.call (<- JR.getInherited this "AbSqlRow" "stdUtil") "createHashMap_0" #[])
            let mut l_columnCount : JV := (JR.asI (<- JR.call l_resultSetMetaData "getColumnCount_0" #[]))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 1))
                repeat
                    if !(JR.truth (<- JR.le l_index l_columnCount)) then break
                    let mut l_columnName : JV := (<- JR.call l_resultSetMetaData "getColumnName_1" #[l_index])
                    let mut l_field : JV := (<- JR.call l_rset "getString_1" #[l_columnName])
                    let _ := (<- JR.call l_result "put_2" #[l_columnName, l_field])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getField this "ROW_VALUE_LABEL") (<- JR.call l_result "toString_0" #[])), this, (<- JR.getField this "METHOD_GET_ROW")])
                pure ()
            return l_result
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.getField this "NO_RESULTS_IN_RESULT_SET"), this, (<- JR.getField this "METHOD_GET_ROW")])
            pure ()
        return JV.null
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "put_4" #[(<- JR.add (<- JR.getInherited this "AbSqlRow" "FAILED_SQL_STATEMENT") l_stringBuffer), this, (<- JR.getField this "METHOD_GET_ROW"), l_e])
                pure ()
            return JV.null
        else
            throw jex5
    pure JV.null


def m_getRows_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keysAndValues : JV := (JR.arg jargs 0)
    return (<- JR.call this "getRows_2" #[l_keysAndValues, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])


def m_getRows_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keysAndValues : JV := (JR.arg jargs 0)
    let mut l_more : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "SELECT_ALL_FROM")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlRow" "getTableName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "WHERE")])
    try
        let mut l_rows : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_set : JV := (<- JR.call l_keysAndValues "keySet_0" #[])
        let mut l_keyArray : JV := (<- JR.call l_set "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_key : JV := (<- JR.aget l_keyArray l_index)
                let mut l_value : JV := (<- JR.new "String" #[(<- JR.call l_keysAndValues "get_1" #[l_key])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "EQUAL_QUOTE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getValue_1" #[l_value])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "CLOSE_QUOTE")])
                if JR.truth (<- JR.lt l_index (<- JR.sub l_size (JV.int 1))) then
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "AND")])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "SQL_STATEMENT_LABEL") l_stringBuffer), this, (<- JR.getField this "METHOD_GET_ROWS")])
            pure ()
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_more])
        let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let mut l_rset : JV := (<- JR.callInherited this "AbSqlRow" "executeSQLStatement_1" #[l_sqlStatement])
        let mut l_resultSetMetaData : JV := (<- JR.call l_rset "getMetaData_0" #[])
        repeat
            if !(JR.truth (<- JR.call l_rset "next_0" #[])) then break
            let mut l_result : JV := (<- JR.call (<- JR.getInherited this "AbSqlRow" "stdUtil") "createHashMap_0" #[])
            let mut l_columnCount : JV := (JR.asI (<- JR.call l_resultSetMetaData "getColumnCount_0" #[]))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 1))
                repeat
                    if !(JR.truth (<- JR.le l_index l_columnCount)) then break
                    let mut l_columnName : JV := (<- JR.call l_resultSetMetaData "getColumnName_1" #[l_index])
                    let mut l_field : JV := (<- JR.call l_rset "getString_1" #[l_columnName])
                    let _ := (<- JR.call l_result "put_2" #[l_columnName, l_field])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            let mut l_resultAsString : JV := (<- JR.call l_result "toString_0" #[])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getField this "GET_ROW") l_resultAsString), this, (<- JR.getField this "METHOD_GET_ROWS")])
                pure ()
            let _ := (<- JR.call l_rows "add_1" #[l_result])
            pure ()
        return l_rows
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "put_4" #[(<- JR.add (<- JR.getInherited this "AbSqlRow" "FAILED_SQL_STATEMENT") l_stringBuffer), this, (<- JR.getField this "METHOD_GET_ROWS"), l_e])
                pure ()
            return JV.null
        else
            throw jex6
    pure JV.null


def m_getAllRows_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "SELECT_ALL_FROM")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlRow" "getTableName_0" #[])])
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "SQL_STATEMENT_LABEL") l_stringBuffer), this, (<- JR.getField this "METHOD_GET_ALL_ROWS")])
            pure ()
        let mut l_rows : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let mut l_rset : JV := (<- JR.callInherited this "AbSqlRow" "executeSQLStatement_1" #[l_sqlStatement])
        let mut l_resultSetMetaData : JV := (<- JR.call l_rset "getMetaData_0" #[])
        repeat
            if !(JR.truth (<- JR.call l_rset "next_0" #[])) then break
            let mut l_result : JV := (<- JR.call (<- JR.getInherited this "AbSqlRow" "stdUtil") "createHashMap_0" #[])
            let mut l_columnCount : JV := (JR.asI (<- JR.call l_resultSetMetaData "getColumnCount_0" #[]))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 1))
                repeat
                    if !(JR.truth (<- JR.le l_index l_columnCount)) then break
                    let mut l_columnName : JV := (<- JR.call l_resultSetMetaData "getColumnName_1" #[l_index])
                    let mut l_field : JV := (<- JR.call l_rset "getString_1" #[l_columnName])
                    let _ := (<- JR.call l_result "put_2" #[l_columnName, l_field])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getField this "ROW_VALUES_LABEL") (<- JR.call l_result "toString_0" #[])), this, (<- JR.getField this "METHOD_GET_ALL_ROWS")])
                pure ()
            let _ := (<- JR.call l_rows "add_1" #[l_result])
            pure ()
        return l_rows
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "put_4" #[(<- JR.add (<- JR.getInherited this "AbSqlRow" "FAILED_SQL_STATEMENT") l_stringBuffer), this, (<- JR.getField this "METHOD_GET_ALL_ROWS"), l_e])
                pure ()
            return JV.null
        else
            throw jex7
    pure JV.null


def m_getRowsWhereBetween_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_whereKeyValuePairs : JV := (JR.arg jargs 0)
    let mut l_betweenColumn : JV := (JR.arg jargs 1)
    let mut l_smallest : JV := (JR.arg jargs 2)
    let mut l_largest : JV := (JR.arg jargs 3)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "SELECT_ALL_FROM")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlRow" "getTableName_0" #[])])
    try
        let mut l_rows : JV := (<- JR.new "BasicArrayListD" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "WHERE")])
        let mut l_set : JV := (<- JR.call l_whereKeyValuePairs "keySet_0" #[])
        let mut l_key : JV := JV.null
        let mut l_value : JV := JV.null
        let mut l_keyArray : JV := (<- JR.call l_set "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_key := (<- JR.aget l_keyArray l_index)
                l_value := (<- JR.call l_whereKeyValuePairs "get_1" #[l_key])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "EQUAL_QUOTE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getValue_1" #[l_value])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "CLOSE_QUOTE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "AND")])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_betweenColumn])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "MORE_THAN_QUOTE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_smallest])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "CLOSE_QUOTE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "AND")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_betweenColumn])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "LESS_THAN_QUOTE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_largest])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "CLOSE_QUOTE")])
        let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "SQL_STATEMENT_LABEL") l_sqlStatement), this, (<- JR.getField this "METHOD_GET_ROWS_WHERE_BETWEEN")])
            pure ()
        let mut l_rset : JV := (<- JR.callInherited this "AbSqlRow" "executeSQLStatement_1" #[l_sqlStatement])
        let mut l_resultSetMetaData : JV := (<- JR.call l_rset "getMetaData_0" #[])
        let mut l_result : JV := JV.null
        let mut l_columnNames : JV := JV.null
        let mut l_columnCount : JV := (JR.asI (JV.int 0))
        let mut l_columnName : JV := JV.null
        let mut l_field : JV := JV.null
        repeat
            if !(JR.truth (<- JR.call l_rset "next_0" #[])) then break
            l_result := (<- JR.call (<- JR.getInherited this "AbSqlRow" "stdUtil") "createHashMap_0" #[])
            l_columnNames := (<- JR.new "BasicArrayListD" #[])
            l_columnCount := (JR.asI (<- JR.call l_resultSetMetaData "getColumnCount_0" #[]))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 1))
                repeat
                    if !(JR.truth (<- JR.le l_index l_columnCount)) then break
                    l_columnName := (<- JR.call l_resultSetMetaData "getColumnName_1" #[l_index])
                    l_field := (<- JR.call l_rset "getString_1" #[l_columnName])
                    let _ := (<- JR.call l_result "put_2" #[l_columnName, l_field])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getField this "ROW_VALUE_LABEL") (<- JR.call l_result "toString_0" #[])), this, (<- JR.getField this "METHOD_GET_ROWS_WHERE_BETWEEN")])
                pure ()
            let _ := (<- JR.call l_rows "add_1" #[l_result])
            pure ()
        return l_rows
    catch jex8 =>
        if (<- JR.isInstanceOfAny jex8 #["Exception"]) then
            let mut l_e : JV := jex8
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "put_4" #[(<- JR.add (<- JR.getInherited this "AbSqlRow" "FAILED_SQL_STATEMENT") l_stringBuffer), this, (<- JR.getField this "METHOD_GET_ROWS_WHERE_BETWEEN"), l_e])
                pure ()
            return JV.null
        else
            throw jex8
    pure JV.null


def m_getRowsWhereBetween_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_betweenColumn : JV := (JR.arg jargs 0)
    let mut l_smallest : JV := (JR.arg jargs 1)
    let mut l_largest : JV := (JR.arg jargs 2)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "SELECT_ALL_FROM")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AbSqlRow" "getTableName_0" #[])])
    try
        let mut l_rows : JV := (<- JR.new "BasicArrayListD" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "WHERE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_betweenColumn])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "MORE_THAN_QUOTE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_smallest])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "CLOSE_QUOTE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "AND")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_betweenColumn])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "LESS_THAN_QUOTE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_largest])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "CLOSE_QUOTE")])
        let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.getInherited this "AbSqlRow" "sqlStrings") "SQL_STATEMENT_LABEL") l_sqlStatement), this, (<- JR.getField this "METHOD_GET_ROWS_WHERE_BETWEEN")])
            pure ()
        let mut l_rset : JV := (<- JR.callInherited this "AbSqlRow" "executeSQLStatement_1" #[l_sqlStatement])
        let mut l_resultSetMetaData : JV := (<- JR.call l_rset "getMetaData_0" #[])
        let mut l_columnName : JV := JV.null
        let mut l_field : JV := JV.null
        let mut l_result : JV := JV.null
        let mut l_columnNames : JV := JV.null
        let mut l_columnCount : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.call l_rset "next_0" #[])) then break
            l_result := (<- JR.call (<- JR.getInherited this "AbSqlRow" "stdUtil") "createHashMap_0" #[])
            l_columnNames := (<- JR.new "BasicArrayListD" #[])
            l_columnCount := (JR.asI (<- JR.call l_resultSetMetaData "getColumnCount_0" #[]))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 1))
                repeat
                    if !(JR.truth (<- JR.le l_index l_columnCount)) then break
                    l_columnName := (<- JR.call l_resultSetMetaData "getColumnName_1" #[l_index])
                    l_field := (<- JR.call l_rset "getString_1" #[l_columnName])
                    let _ := (<- JR.call l_result "put_2" #[l_columnName, l_field])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "putF_3" #[(<- JR.concat (<- JR.getField this "ROW_VALUE_LABEL") (<- JR.call l_result "toString_0" #[])), this, (<- JR.getField this "METHOD_GET_ROWS_WHERE_BETWEEN")])
                pure ()
            let _ := (<- JR.call l_rows "add_1" #[l_result])
            pure ()
        return l_rows
    catch jex9 =>
        if (<- JR.isInstanceOfAny jex9 #["Exception"]) then
            let mut l_e : JV := jex9
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AbSqlRow") "put_4" #[(<- JR.add (<- JR.getInherited this "AbSqlRow" "FAILED_SQL_STATEMENT") l_stringBuffer), this, (<- JR.getField this "METHOD_GET_ROWS_WHERE_BETWEEN"), l_e])
                pure ()
            return JV.null
        else
            throw jex9
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_databaseConnectionInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AbSqlColumn" this #[l_databaseConnectionInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbSqlRow",
    javaName := "org.allbinary.logic.communication.sql.AbSqlRow",
    super := "AbSqlColumn",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_AbSqlRow", JV.null), ("EQUAL_QUOTE", JV.null), ("ESCAPE_QUOTES", JV.null), ("GET_ROW", JV.null), ("METHOD_GET_ROW", JV.null), ("METHOD_GET_ROWS", JV.null), ("METHOD_GET_ALL_ROWS", JV.null), ("METHOD_UPDATE_WHERE", JV.null), ("METHOD_GET_ROWS_WHERE_BETWEEN", JV.null), ("METHOD_DELETE_WHERE", JV.null), ("ROW_VALUE_LABEL", JV.null), ("ROW_VALUES_LABEL", JV.null), ("NO_RESULTS_IN_RESULT_SET", JV.null), ("COLUMN_NAME_LABEL", JV.null), ("INSERT_END", JV.null)],
    statics := #[],
    methods := #[
        ("getValue_1", #["String"], false, m_getValue_1), 
        ("updateWhere_3", #["String", "String", "HashMap"], false, m_updateWhere_3), 
        ("updateWhere_2", #["HashMap", "HashMap"], false, m_updateWhere_2), 
        ("deleteWhere_2", #["String", "String"], false, m_deleteWhere_2), 
        ("deleteWhere_1", #["HashMap"], false, m_deleteWhere_1), 
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("getRow_1", #["HashMap"], false, m_getRow_1), 
        ("getRows_1", #["HashMap"], false, m_getRows_1), 
        ("getRows_2", #["HashMap", "String"], false, m_getRows_2), 
        ("getAllRows_0", #[], false, m_getAllRows_0), 
        ("getRowsWhereBetween_4", #["HashMap", "String", "String", "String"], false, m_getRowsWhereBetween_4), 
        ("getRowsWhereBetween_3", #["String", "String", "String"], false, m_getRowsWhereBetween_3), 
        ("jinit_1", #["DbConnectionInfo"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbSqlRow


