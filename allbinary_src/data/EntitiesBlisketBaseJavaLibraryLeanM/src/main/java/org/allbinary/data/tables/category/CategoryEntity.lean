-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.category
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_CategoryEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "tableName_CategoryEntity" (JV.str "categories")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_1_Category (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_category : JV := (JR.arg jargs 0)
    try
        let mut l_categoryVector : JV := (<- JR.call l_category "toVector_0" #[])
        let mut l_values : JV := (<- JR.new "BasicArrayListD" #[])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.call l_categoryVector "get_1" #[(JV.int 0)])])
        let _ := (<- JR.call l_values "add_1" #[(<- JR.call l_categoryVector "get_1" #[(JV.int 1)])])
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "CategoryEntity" "commonStrings") "SUCCESS"), this, (<- JR.getInherited this "CategoryEntity" "INSERT")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryEntity" "commonStrings") "FAILURE"), this, (<- JR.getInherited this "CategoryEntity" "INSERT"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_delete_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_2" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME"), l_value])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "CategoryEntity" "commonStrings") "SUCCESS"), this, (<- JR.getField (<- JR.getInherited this "CategoryEntity" "commonStrings") "delete")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryEntity" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "CategoryEntity" "commonStrings") "delete"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "CategoryEntity" "sqlStrings") "CREATE_TABLE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "tableName_CategoryEntity")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "CategoryEntity" "sqlStrings") "START")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "CategoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "LEVEL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "CategoryEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "CategoryEntity" "sqlStrings") "PRIMARY_KEY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "CategoryEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_updatedValues : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_3" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME"), (<- JR.call l_updatedValues "get_1" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME")]), l_updatedValues])
    pure JV.null


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def m_insert_1_BasicArrayList (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryFactoryInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "InventoryDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "CategoryEntity" "setTableName_1" #[(<- JR.getField this "tableName_CategoryEntity")])
    pure this


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "InventoryDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "CategoryEntity" "setTableName_1" #[(<- JR.getField this "tableName_CategoryEntity")])
    pure this

initialize JR.registerClass {
    name := "CategoryEntity",
    javaName := "org.allbinary.data.tables.category.CategoryEntity",
    super := "AbSqlBean",
    interfaces := #["CategoryEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_CategoryEntity", JV.null), ("tableName_CategoryEntity", JV.null)],
    statics := #[],
    methods := #[
        ("insert_1", #["Category"], false, m_insert_1_Category), 
        ("delete_1", #["String"], false, m_delete_1), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("update_1", #["HashMap"], false, m_update_1), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("insert_1", #["BasicArrayList"], false, m_insert_1_BasicArrayList), 
        ("jinit_1", #["CategoryFactoryInterface"], false, jinit_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryEntity


