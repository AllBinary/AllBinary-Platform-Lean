-- Generated Code Do Not Modify
-- package org.allbinary.business.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InitInfoEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "InitInfoEntity")
    JR.setField this "NOTHING" (JV.str "NOTHING")
    JR.setField this "tableName_InitInfoEntity" (JV.str "initdata")
    JR.setField this "NOT_IN_DB" (JV.str "Not In DB")
    JR.setField this "METHOD_GET" (JV.str "get()")
    JR.setField this "METHOD_IS" (JV.str "is()")
    JR.setField this "METHOD_ADD" (JV.str "add()")
    JR.setField this "CREATED_SUCCESS" (JV.str " Created Successfully")
    JR.setField this "FAILED_TO_CREATE" (JV.str "Failed to create ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_keyAndValue : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_keyAndValue "put_2" #[(<- JR.getField this "NOTHING"), (<- JR.getField this "NOTHING")])
        let mut l_hashMap : JV := (<- JR.callInherited this "InitInfoEntity" "getRow_1" #[l_keyAndValue])
        if JR.truth (<- JR.ne l_hashMap JV.null) then
            let _ := (<- JR.call (<- JR.callStatic "InitInfo" "getInstance_0" #[]) "set_1" #[l_hashMap])
            return (JV.bool true)
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADER")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.getField this "NOT_IN_DB"), (<- JR.getField this "NAME"), (<- JR.getField this "METHOD_GET")])
                pure ()
            return (JV.bool false)
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getInherited this "InitInfoEntity" "commonStrings") "EXCEPTION"), (<- JR.getField this "NAME"), (<- JR.getField this "METHOD_GET"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_is_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_keyAndValue : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_keyAndValue "put_2" #[(<- JR.getField this "NOTHING"), (<- JR.getField this "NOTHING")])
        let mut l_hashMap : JV := (<- JR.callInherited this "InitInfoEntity" "getRow_1" #[l_keyAndValue])
        if JR.truth (<- JR.ne l_hashMap JV.null) then
            return (JV.bool true)
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADER")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.getField this "NOT_IN_DB"), (<- JR.getField this "NAME"), (<- JR.getField this "METHOD_IS")])
                pure ()
            return (JV.bool false)
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getInherited this "InitInfoEntity" "commonStrings") "EXCEPTION"), (<- JR.getField this "NAME"), (<- JR.getField this "METHOD_IS"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "InitInfoEntity" "updateWhere_3" #[(<- JR.getField this "NOTHING"), (<- JR.getField this "NOTHING"), (<- JR.call (<- JR.callStatic "InitInfo" "getInstance_0" #[]) "toHashMap_0" #[])])
    pure JV.null


def m_add_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_values : JV := (<- JR.new "BasicArrayListD" #[])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "NOTHING")])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.call (<- JR.callStatic "InitInfo" "getInstance_0" #[]) "getTesting_0" #[])])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.call (<- JR.callStatic "InitInfo" "getInstance_0" #[]) "getTestHtmlPath_0" #[])])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.call (<- JR.callStatic "InitInfo" "getInstance_0" #[]) "getMainPath_0" #[])])
        let _ := (<- JR.callInherited this "InitInfoEntity" "insert_1" #[l_values])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getInherited this "InitInfoEntity" "commonStrings") "EXCEPTION"), (<- JR.getField this "NAME"), (<- JR.getField this "METHOD_ADD"), l_e])
                pure ()
            pure ()
        else
            throw jex2
    pure JV.null


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.callSuper "InitSql" this "createTable_1" #[(<- JR.getField this "tableData")]) then
        return (<- JR.concat (<- JR.getField this "tableName_InitInfoEntity") (<- JR.getField this "CREATED_SUCCESS"))
    else
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "FAILED_TO_CREATE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "tableData")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "InitSql" this #[(<- JR.new "UserDbInitInfo" #[])]
    let _ <- jfields this
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InitInfoEntity" "sqlStrings") "CREATE_TABLE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "tableName_InitInfoEntity")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InitInfoEntity" "sqlStrings") "START")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "NOTHING")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InitInfoEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "InitInfo" "getInstance_0" #[]) "TESTING")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InitInfoEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "InitInfo" "getInstance_0" #[]) "TESTHTMLPATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InitInfoEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "InitInfo" "getInstance_0" #[]) "MAINPATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InitInfoEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InitInfoEntity" "sqlStrings") "PRIMARY_KEY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "NOTHING")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InitInfoEntity" "sqlStrings") "END")])
    JR.setField this "tableData" (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.callInherited this "InitInfoEntity" "setTable_1" #[(<- JR.getField this "tableName_InitInfoEntity")])
    pure this

initialize JR.registerClass {
    name := "InitInfoEntity",
    javaName := "org.allbinary.business.init.InitInfoEntity",
    super := "InitSql",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("NOTHING", JV.null), ("tableName_InitInfoEntity", JV.null), ("tableData", JV.null), ("NOT_IN_DB", JV.null), ("METHOD_GET", JV.null), ("METHOD_IS", JV.null), ("METHOD_ADD", JV.null), ("CREATED_SUCCESS", JV.null), ("FAILED_TO_CREATE", JV.null)],
    statics := #[],
    methods := #[
        ("get_0", #[], false, m_get_0), 
        ("is_0", #[], false, m_is_0), 
        ("update_0", #[], false, m_update_0), 
        ("add_0", #[], false, m_add_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InitInfoEntity


