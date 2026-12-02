-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user.commerce.inventory.item
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InventoryEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_InventoryEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    JR.setField this "tableName_InventoryEntity" (JV.str "basicinventory")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InventoryEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "commonStrings") "SUCCESS"), this, (<- JR.getInherited this "InventoryEntity" "INSERT")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InventoryEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "commonStrings") "FAILURE"), this, (<- JR.getInherited this "InventoryEntity" "INSERT"), l_e])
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
            let _ := (<- JR.call (<- JR.getField this "logUtil_InventoryEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "commonStrings") "SUCCESS"), this, (<- JR.getField (<- JR.getInherited this "InventoryEntity" "commonStrings") "delete")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InventoryEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "InventoryEntity" "commonStrings") "delete"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_getItems_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontInterface : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_InventoryEntity") "putF_3" #[(<- JR.concat (JV.str "Getting Items For: ") (<- JR.call l_storeFrontInterface "getName_0" #[])), this, (JV.str "getItems")])
        pure ()
    let mut l_itemVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_keysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_itemHashMapVector : JV := (<- JR.callSuper "AbSqlBean" this "getRows_1" #[l_keysAndValues])
    let mut l_size : JV := (JR.asI (<- JR.call l_itemHashMapVector "size_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_itemHashMap : JV := (<- JR.call l_itemHashMapVector "get_1" #[l_i])
            if JR.truth (<- JR.ne l_itemHashMap JV.null) then
                let mut l_category : JV := (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "CATEGORY")])
                if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_category])) (do pure (<- JR.call l_category "startsWith_1" #[(<- JR.call l_storeFrontInterface "getCategoryPath_0" #[])]))) then
                    let _ := (<- JR.call l_itemVector "add_1" #[(<- JR.new "BasicItem" #[l_itemHashMap])])
                    pure ()
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_itemVector


def m_getItem_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_keysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID"), l_id])
    let mut l_itemHashMap : JV := (<- JR.callSuper "AbSqlBean" this "getRow_1" #[l_keysAndValues])
    if JR.truth (<- JR.ne l_itemHashMap JV.null) then
        return (<- JR.new "BasicItem" #[l_itemHashMap])
    else
        return JV.null
    pure JV.null


def m_getWeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "AbSqlBean" this "getField_3" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID"), l_id, (<- JR.getField (<- JR.getField this "basicItemData") "WEIGHT")])


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlStrings") "CREATE_TABLE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "tableName_InventoryEntity")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlStrings") "START")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "NUMBER")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "INBASKETS")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "WEIGHT")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " VARCHAR(20) NOT NULL,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "NEWORUSED")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "SUMMARY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "DISTRIBUTOR")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "IDUSEDBYDISTRIBUTOR")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "PRODUCEDBY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "PRODUCTIONDATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "STARTPRODUCTIONDATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "DESCRIPTION")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "KEYWORDS")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "CATEGORY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "TYPE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "SMALLIMAGE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "MEDIUMIMAGE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "LARGEIMAGE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "PRICE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " VARCHAR(20) NOT NULL,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "COMMENT")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "CUSTOMS")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "DOWNLOADS")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "GROUPS")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "OPTIONS")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "PERMISSIONS")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "SPECIALS")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlStrings") "PRIMARY_KEY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "InventoryEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_updatedValues : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_3" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID"), (<- JR.call l_updatedValues "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")]), l_updatedValues])
    pure JV.null


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def m_deleteWhere_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_2" #[l_key, l_value])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "InventoryDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "InventoryEntity" "setTableName_1" #[(<- JR.getField this "tableName_InventoryEntity")])
    pure this

initialize JR.registerClass {
    name := "InventoryEntity",
    javaName := "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity",
    super := "AbSqlBean",
    interfaces := #["InventoryEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_InventoryEntity", JV.null), ("basicItemData", JV.null), ("tableName_InventoryEntity", JV.null)],
    statics := #[],
    methods := #[
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("delete_1", #["String"], false, m_delete_1), 
        ("getItems_1", #["StoreFrontInterface"], false, m_getItems_1), 
        ("getItem_1", #["String"], false, m_getItem_1), 
        ("getWeight_1", #["String"], false, m_getWeight_1), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("update_1", #["HashMap"], false, m_update_1), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("deleteWhere_2", #["String", "String"], false, m_deleteWhere_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InventoryEntity


