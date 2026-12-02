-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user.commerce.inventory.item.options
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicOptionItemsEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_BasicOptionItemsEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    JR.setField this "tableName_BasicOptionItemsEntity" (JV.str "basicoptionitems")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_BasicOptionItemsEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "commonStrings") "SUCCESS"), this, (<- JR.getInherited this "BasicOptionItemsEntity" "INSERT")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_BasicOptionItemsEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "commonStrings") "FAILURE"), this, (<- JR.getInherited this "BasicOptionItemsEntity" "INSERT"), l_e])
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
            let _ := (<- JR.call (<- JR.getField this "logUtil_BasicOptionItemsEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "commonStrings") "SUCCESS"), this, (<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "commonStrings") "delete")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_BasicOptionItemsEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "commonStrings") "delete"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlStrings") "CREATE_TABLE")]) "append_1" #[(<- JR.getField this "tableName_BasicOptionItemsEntity")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlStrings") "START")]) "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_TITLE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "DEFAULT_OPTION_ITEM")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "DEFAULT_OPTION_VALUE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_ONE_ITEM")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_ONE_VALUE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_TWO_ITEM")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_TWO_VALUE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_THREE_ITEM")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_THREE_VALUE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_FOUR_ITEM")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_FOUR_VALUE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_FIVE_ITEM")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_FIVE_VALUE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_SIX_ITEM")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_SIX_VALUE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_SEVEN_ITEM")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_SEVEN_VALUE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_EIGHT_ITEM")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_EIGHT_VALUE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_NINE_ITEM")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getStatic "BasicOptionItemData" "OPTION_ONE_NINE_VALUE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlStrings") "PRIMARY_KEY")]) "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "BasicOptionItemsEntity" "sqlStrings") "END")])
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
    let _ := (<- JR.callInherited this "BasicOptionItemsEntity" "setTableName_1" #[(<- JR.getField this "tableName_BasicOptionItemsEntity")])
    pure this

initialize JR.registerClass {
    name := "BasicOptionItemsEntity",
    javaName := "org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntity",
    super := "AbSqlBean",
    interfaces := #["BasicOptionItemsEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_BasicOptionItemsEntity", JV.null), ("basicItemData", JV.null), ("tableName_BasicOptionItemsEntity", JV.null)],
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

end jclass_BasicOptionItemsEntity


