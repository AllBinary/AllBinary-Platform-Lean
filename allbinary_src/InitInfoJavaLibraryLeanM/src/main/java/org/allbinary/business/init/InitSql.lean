-- Generated Code Do Not Modify
-- package org.allbinary.business.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InitSql

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "sqlTypeStrings" (<- JR.callStatic "SqlTypeStrings" "getInstance_0" #[])
    JR.setField this "sqlStrings" (<- JR.callStatic "SqlStrings" "getInstance_0" #[])
    JR.setField this "stdUtil" (<- JR.callStatic "StdUtil" "getInstance_0" #[])
    JR.setField this "INSERT" (JV.str "insert")
    JR.setField this "UPDATE" (JV.str "update")
    JR.setField this "SUCCESS_SQL_STATEMENT" (JV.str "Success\nSQL Statement: ")
    JR.setField this "FAILED_SQL_STATEMENT" (JV.str "Failed\nSQL Statement: ")
    JR.setField this "INIT_SQL" (JV.str "InitSql")
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "EQUAL_QUOTE" (JV.str "=\"")
    JR.setField this "METHOD_GET_ROW" (JV.str "getRow()")
    JR.setField this "METHOD_UPDATE_WHERE" (JV.str "updateWhere()")
    JR.setField this "ROW_VALUE_LABEL" (JV.str "Row Value: ")
    JR.setField this "NO_RESULTS_IN_RESULT_SET" (JV.str "No Results in ResultSet")
    JR.setField this "INSERT_END" (JV.str "')")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setTable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tableName : JV := (JR.arg jargs 0)
    JR.setField this "tableName" l_tableName
    pure JV.null


def m_setDatabaseConnectionInfoInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_databaseConnectionInfoInterface : JV := (JR.arg jargs 0)
    JR.setField this "databaseConnectionInfoInterface" l_databaseConnectionInfoInterface
    pure JV.null


def m_createTable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tableData : JV := (JR.arg jargs 0)
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Creating Table: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_tableData])
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getField this "INIT_SQL"), (JV.str "createTable()")])
        let _ := (<- JR.call this "executeSQLStatement_1" #[l_tableData])
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), (<- JR.getField this "INIT_SQL"), (JV.str "createTable()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sqlStatement : JV := (<- JR.concat (<- JR.getField (<- JR.getField this "sqlStrings") "DROP_TABLE") (<- JR.getField this "tableName"))
    try
        let _ := (<- JR.call this "executeSQLStatement_1" #[l_sqlStatement])
        return (JV.bool true)
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), (<- JR.getField this "INIT_SQL"), (JV.str "dropTables()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_getRow_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keysAndValues : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "SELECT_ALL_FROM")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "tableName")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "WHERE")])
    try
        let mut l_result : JV := JV.null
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
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "EQUAL_QUOTE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getValue_1" #[l_value])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "CLOSE_QUOTE")])
                if JR.truth (<- JR.lt l_i (<- JR.sub l_size (JV.int 1))) then
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "AND")])
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (<- JR.getField (<- JR.getField this "sqlStrings") "SQL_STATEMENT_LABEL") l_sqlStatement), (<- JR.getField this "INIT_SQL"), (<- JR.getField this "METHOD_GET_ROW")])
            pure ()
        let mut l_rset : JV := (<- JR.call this "executeSQLStatement_1" #[l_sqlStatement])
        let mut l_resultSetMetaData : JV := (<- JR.call l_rset "getMetaData_0" #[])
        repeat
            if !(JR.truth (<- JR.call l_rset "next_0" #[])) then break
            l_result := (<- JR.call (<- JR.getField this "stdUtil") "createHashMap_0" #[])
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
                let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (<- JR.getField this "ROW_VALUE_LABEL") (<- JR.call l_result "toString_0" #[])), (<- JR.getField this "INIT_SQL"), (<- JR.getField this "METHOD_GET_ROW")])
                pure ()
            return l_result
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.getField this "NO_RESULTS_IN_RESULT_SET"), (<- JR.getField this "INIT_SQL"), (<- JR.getField this "METHOD_GET_ROW")])
            pure ()
        return JV.null
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.concat (<- JR.getField this "FAILED_SQL_STATEMENT") l_stringBuffer), (<- JR.getField this "INIT_SQL"), (<- JR.getField this "METHOD_GET_ROW"), l_e])
                pure ()
            return JV.null
        else
            throw jex2
    pure JV.null


def m_updateWhere_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let mut l_updatedKeyValuePairs : JV := (JR.arg jargs 2)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "UPDATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "tableName")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "SET")])
    try
        let mut l_columnArray : JV := (<- JR.call (<- JR.call l_updatedKeyValuePairs "keySet_0" #[]) "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_columnArray))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_size)) then break
                let mut l_columnName : JV := (<- JR.call (<- JR.aget l_columnArray l_i) "toString_0" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_columnName])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "EQUAL_QUOTE")])
                let mut l_columnValue : JV := (<- JR.call l_updatedKeyValuePairs "get_1" #[l_columnName])
                if JR.truth (<- JR.eq l_columnValue JV.null) then
                    l_columnValue := (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
                    pure ()
                else
                    pure ()
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getValue_1" #[l_columnValue])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "CLOSE_QUOTE")])
                if JR.truth (<- JR.lt l_i (<- JR.sub l_size (JV.int 1))) then
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "COMMA")])
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "WHERE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "EQUAL_QUOTE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getValue_1" #[l_value])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "CLOSE_QUOTE")])
        let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let _ := (<- JR.call this "executeSQLStatement_1" #[l_sqlStatement])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (<- JR.getField this "SUCCESS_SQL_STATEMENT") l_sqlStatement), (<- JR.getField this "INIT_SQL"), (<- JR.getField this "METHOD_UPDATE_WHERE")])
            pure ()
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.concat (<- JR.getField this "FAILED_SQL_STATEMENT") l_stringBuffer), (<- JR.getField this "INIT_SQL"), (<- JR.getField this "METHOD_UPDATE_WHERE"), l_e])
                pure ()
            pure ()
        else
            throw jex3
    pure JV.null


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "INSERT_INTO")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "tableName")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "VALUES")])
    try
        let mut l_size : JV := (JR.asI (<- JR.call l_values "size_0" #[]))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.sub l_size (JV.int 1)))) then break
                let mut l_value : JV := (<- JR.call this "getValue_1" #[(<- JR.call l_values "get_1" #[l_i])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_value])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "sqlStrings") "SINGLE_QUOTE_COMMA_SEP")])
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        let mut l_value : JV := (<- JR.call this "getValue_1" #[(<- JR.call l_values "get_1" #[(<- JR.sub (<- JR.call l_values "size_0" #[]) (JV.int 1))])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_value])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "INSERT_END")])
        let mut l_sqlStatement : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let _ := (<- JR.call this "executeSQLStatement_1" #[l_sqlStatement])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (<- JR.getField this "SUCCESS_SQL_STATEMENT") l_sqlStatement), (<- JR.getField this "INIT_SQL"), (<- JR.getField this "INSERT")])
            pure ()
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.concat (<- JR.getField this "FAILED_SQL_STATEMENT") (<- JR.call l_stringBuffer "toString_0" #[])), (<- JR.getField this "INIT_SQL"), (<- JR.getField this "INSERT"), l_e])
                pure ()
            pure ()
        else
            throw jex4
    pure JV.null


def m_getValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_value]) then
        return (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    else
        return l_value
    pure JV.null


def m_executeSQLStatement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_statement : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.eq (<- JR.getField this "conn") JV.null) then
            let _ := (<- JR.call this "initialize_0" #[])
            pure ()
        let mut l_stmt : JV := (<- JR.call (<- JR.getField this "conn") "createStatement_0" #[])
        let _ := (<- JR.call l_stmt "execute_1" #[l_statement])
        let mut l_rset : JV := (<- JR.call l_stmt "getResultSet_0" #[])
        let _ := (<- JR.call l_stmt "close_0" #[])
        return l_rset
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["SQLException"]) then
            let mut l_e : JV := jex5
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), (<- JR.getField this "INIT_SQL"), (JV.str "executeSQLStatement()"), l_e])
                pure ()
            throw l_e
        else if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), (<- JR.getField this "INIT_SQL"), (JV.str "executeSQLStatement()"), l_e])
                pure ()
            throw l_e
        else
            throw jex5
    pure JV.null


def m_createConnection_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.eq (<- JR.getField this "useridAndPassword") (JV.bool true)) then
            JR.setField this "conn" (<- JR.callStatic "DriverManager" "getConnection_3" #[(<- JR.call (<- JR.getField this "databaseConnectionInfoInterface") "getUrl_0" #[]), (<- JR.getField this "userid"), (<- JR.getField this "password")])
            pure ()
        else
            JR.setField this "conn" (<- JR.callStatic "DriverManager" "getConnection_1" #[(<- JR.call (<- JR.getField this "databaseConnectionInfoInterface") "getUrl_0" #[])])
            pure ()
        pure ()
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["SQLException"]) then
            let mut l_se : JV := jex6
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), (<- JR.getField this "INIT_SQL"), (JV.str "createConnection()"), l_se])
            throw l_se
        else
            throw jex6
    pure JV.null


def m_initialize_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        try
            let mut l_jdbcDriver : JV := (<- JR.call (<- JR.getField this "databaseConnectionInfoInterface") "getJdbcDriver_0" #[])
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Loading DbConnnectionInfo: ")]) "append_1" #[(<- JR.call (<- JR.call (<- JR.getField this "databaseConnectionInfoInterface") "getClass_0" #[]) "getName_0" #[])]) "append_1" #[(JV.str " Driver: ")]) "append_1" #[l_jdbcDriver]) "toString_0" #[]), (<- JR.getField this "INIT_SQL"), (JV.str "initialize()")])
            let _ := (<- JR.call (<- JR.callStatic "Class" "forName_1" #[l_jdbcDriver]) "newInstance_0" #[])
            pure ()
        catch jex8 =>
            if (<- JR.isInstanceOfAny jex8 #["Exception"]) then
                let mut l_e : JV := jex8
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                    let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.concat (JV.str "LoadDriver Failed: ") (<- JR.call (<- JR.getField this "databaseConnectionInfoInterface") "getJdbcDriver_0" #[])), (<- JR.getField this "INIT_SQL"), (JV.str "initialize()"), l_e])
                    pure ()
                throw l_e
            else
                throw jex8
        if JR.truth (<- JR.cand (<- JR.eq (<- JR.getField this "userid") JV.null) (do pure (<- JR.eq (<- JR.getField this "password") JV.null))) then
            JR.setField this "useridAndPassword" (JV.bool true)
            pure ()
        let _ := (<- JR.call this "createConnection_0" #[])
        pure ()
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_se : JV := jex7
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), (<- JR.getField this "INIT_SQL"), (JV.str "initialize()"), l_se])
                pure ()
            throw l_se
        else
            throw jex7
    pure JV.null


def m_getDatabaseConnectionInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "databaseConnectionInfoInterface")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_databaseConnectionInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setDatabaseConnectionInfoInterface_1" #[l_databaseConnectionInfoInterface])
    pure this

initialize JR.registerClass {
    name := "InitSql",
    javaName := "org.allbinary.business.init.InitSql",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("commonSeps", JV.null), ("sqlTypeStrings", JV.null), ("sqlStrings", JV.null), ("stdUtil", JV.null), ("INSERT", JV.null), ("UPDATE", JV.null), ("databaseConnectionInfoInterface", JV.null), ("userid", JV.null), ("password", JV.null), ("tableName", JV.null), ("conn", JV.null), ("useridAndPassword", (JV.bool false)), ("SUCCESS_SQL_STATEMENT", JV.null), ("FAILED_SQL_STATEMENT", JV.null), ("INIT_SQL", JV.null), ("commonStrings", JV.null), ("EQUAL_QUOTE", JV.null), ("METHOD_GET_ROW", JV.null), ("METHOD_UPDATE_WHERE", JV.null), ("ROW_VALUE_LABEL", JV.null), ("NO_RESULTS_IN_RESULT_SET", JV.null), ("INSERT_END", JV.null)],
    statics := #[],
    methods := #[
        ("setTable_1", #["String"], false, m_setTable_1), 
        ("setDatabaseConnectionInfoInterface_1", #["DbConnectionInfo"], false, m_setDatabaseConnectionInfoInterface_1), 
        ("createTable_1", #["String"], false, m_createTable_1), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("getRow_1", #["HashMap"], false, m_getRow_1), 
        ("updateWhere_3", #["String", "String", "HashMap"], false, m_updateWhere_3), 
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("getValue_1", #["String"], false, m_getValue_1), 
        ("executeSQLStatement_1", #["String"], false, m_executeSQLStatement_1), 
        ("createConnection_0", #[], false, m_createConnection_0), 
        ("initialize_0", #[], false, m_initialize_0), 
        ("getDatabaseConnectionInfoInterface_0", #[], false, m_getDatabaseConnectionInfoInterface_0), 
        ("jinit_1", #["DbConnectionInfo"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InitSql


