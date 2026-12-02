-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user.commerce.inventory.item.permissions
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PermissionItemsEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_PermissionItemsEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    JR.setField this "tableName_PermissionItemsEntity" (JV.str "permissionitems")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_PermissionItemsEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "commonStrings") "SUCCESS"), this, (<- JR.getInherited this "PermissionItemsEntity" "INSERT")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PermissionItemsEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "commonStrings") "FAILURE"), this, (<- JR.getInherited this "PermissionItemsEntity" "INSERT"), l_e])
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
            let _ := (<- JR.call (<- JR.getField this "logUtil_PermissionItemsEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "commonStrings") "SUCCESS"), this, (<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "commonStrings") "delete")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PermissionItemsEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "commonStrings") "delete"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "sqlStrings") "CREATE_TABLE")]) "append_1" #[(<- JR.getField this "tableName_PermissionItemsEntity")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "sqlStrings") "START")]) "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "NUMBER")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PermissionItemData" "WHO")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "PermissionItemData" "WHAT")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "PermissionItemData" "TYPE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "PermissionItemData" "REMOTE_ADDR")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "PermissionItemData" "START_TIME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getStatic "PermissionItemData" "END_TIME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "PRICE")]) "append_1" #[(JV.str " DECIMAL (11,2) NOT NULL,")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "sqlStrings") "PRIMARY_KEY")]) "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "PermissionItemsEntity" "sqlStrings") "END")])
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
    let _ := (<- JR.callInherited this "PermissionItemsEntity" "setTableName_1" #[(<- JR.getField this "tableName_PermissionItemsEntity")])
    pure this

initialize JR.registerClass {
    name := "PermissionItemsEntity",
    javaName := "org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntity",
    super := "AbSqlBean",
    interfaces := #["PermissionItemsEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_PermissionItemsEntity", JV.null), ("basicItemData", JV.null), ("tableName_PermissionItemsEntity", JV.null)],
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

end jclass_PermissionItemsEntity


