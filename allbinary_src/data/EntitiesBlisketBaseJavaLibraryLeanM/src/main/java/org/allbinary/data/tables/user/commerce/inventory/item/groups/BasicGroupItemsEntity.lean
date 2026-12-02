-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user.commerce.inventory.item.groups
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicGroupItemsEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_BasicGroupItemsEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    JR.setField this "tableName_BasicGroupItemsEntity" (JV.str "basicgroupeditems")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_BasicGroupItemsEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "commonStrings") "SUCCESS"), this, (<- JR.getInherited this "BasicGroupItemsEntity" "INSERT")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_BasicGroupItemsEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "commonStrings") "FAILURE"), this, (<- JR.getInherited this "BasicGroupItemsEntity" "INSERT"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_delete_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID"), l_value])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_BasicGroupItemsEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "commonStrings") "SUCCESS"), this, (<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "commonStrings") "delete")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_BasicGroupItemsEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "commonStrings") "delete"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlStrings") "CREATE_TABLE")]) "append_1" #[(<- JR.getField this "tableName_BasicGroupItemsEntity")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlStrings") "START")]) "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicGroupItemData" "ITEM_ONE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicGroupItemData" "ITEM_TWO")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicGroupItemData" "ITEM_THREE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicGroupItemData" "ITEM_FOUR")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicGroupItemData" "ITEM_FIVE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicGroupItemData" "ITEM_SIX")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicGroupItemData" "ITEM_SEVEN")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicGroupItemData" "ITEM_EIGHT")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicGroupItemData" "ITEM_NINE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicGroupItemData" "ITEM_TEN")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlStrings") "PRIMARY_KEY")]) "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicGroupItemsEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_updatedValues : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_3" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID"), (<- JR.call l_updatedValues "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")]), l_updatedValues])
    pure JV.null


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "InventoryDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "BasicGroupItemsEntity" "setTableName_1" #[(<- JR.getField this "tableName_BasicGroupItemsEntity")])
    pure this

initialize JR.registerClass {
    name := "BasicGroupItemsEntity",
    javaName := "org.allbinary.data.tables.user.commerce.inventory.item.groups.BasicGroupItemsEntity",
    super := "AbSqlBean",
    interfaces := #["BasicGroupItemsEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_BasicGroupItemsEntity", JV.null), ("basicItemData", JV.null), ("tableName_BasicGroupItemsEntity", JV.null)],
    statics := #[],
    methods := #[
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("delete_1", #["String"], false, m_delete_1), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("update_1", #["HashMap"], false, m_update_1), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicGroupItemsEntity


