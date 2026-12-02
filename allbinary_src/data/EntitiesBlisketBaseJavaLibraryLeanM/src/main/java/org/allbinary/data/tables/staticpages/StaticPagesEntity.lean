-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.staticpages
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StaticPagesEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_StaticPagesEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    JR.setField this "TABLENAME" (JV.str "staticpages")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_StaticPagesEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "StaticPagesEntity" "commonStrings") "SUCCESS"), this, (<- JR.getInherited this "StaticPagesEntity" "INSERT")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StaticPagesEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "StaticPagesEntity" "commonStrings") "FAILURE"), this, (<- JR.getInherited this "StaticPagesEntity" "INSERT"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_getFile_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_store : JV := (JR.arg jargs 0)
    let mut l_keywords : JV := (JR.arg jargs 1)
    let mut l_whereHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), l_store])
    let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "KEYWORDS"), l_keywords])
    let mut l_file : JV := (<- JR.callSuper "AbSqlBean" this "getField_2" #[l_whereHashMap, (<- JR.getStatic "SearchData" "PAGE")])
    return l_file


def m_delete_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keywords : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "KEYWORDS"), l_keywords])
    pure JV.null


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_returnStr : JV := (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])
    return l_returnStr


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_updatedValues : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_3" #[(<- JR.getField (<- JR.getField this "basicItemData") "KEYWORDS"), (<- JR.call l_updatedValues "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "KEYWORDS")]), l_updatedValues])
    pure JV.null


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "StaticPagesEntity" "sqlStrings") "CREATE_TABLE")]) "append_1" #[(<- JR.getField this "TABLENAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StaticPagesEntity" "sqlStrings") "START")]) "append_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StaticPagesEntity" "sqlTypeStrings") "SIXTY_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "KEYWORDS")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StaticPagesEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "SearchData" "PAGE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StaticPagesEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StaticPagesEntity" "sqlStrings") "PRIMARY_KEY")]) "append_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COMMA_SEP")]) "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "KEYWORDS")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "StaticPagesEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "StaticPagesDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "StaticPagesEntity" "setTableName_1" #[(<- JR.getField this "TABLENAME")])
    pure this

initialize JR.registerClass {
    name := "StaticPagesEntity",
    javaName := "org.allbinary.data.tables.staticpages.StaticPagesEntity",
    super := "AbSqlBean",
    interfaces := #["StaticPagesEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_StaticPagesEntity", JV.null), ("basicItemData", JV.null), ("TABLENAME", JV.null)],
    statics := #[],
    methods := #[
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("getFile_2", #["String", "String"], false, m_getFile_2), 
        ("delete_1", #["String"], false, m_delete_1), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("update_1", #["HashMap"], false, m_update_1), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StaticPagesEntity


