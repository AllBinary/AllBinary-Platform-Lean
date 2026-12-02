-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user.commerce.inventory.item.downloads
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DownloadItemsEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_DownloadItemsEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    JR.setField this "tableName_DownloadItemsEntity" (JV.str "downloaditems")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_DownloadItemsEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "commonStrings") "SUCCESS"), this, (<- JR.getInherited this "DownloadItemsEntity" "INSERT")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DownloadItemsEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "commonStrings") "FAILURE"), this, (<- JR.getInherited this "DownloadItemsEntity" "INSERT"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_delete_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_2" #[(<- JR.getStatic "DownloadItemData" "ID"), l_value])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_DownloadItemsEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "commonStrings") "SUCCESS"), this, (<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "commonStrings") "delete")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DownloadItemsEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "commonStrings") "delete"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_updatedValues : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_3" #[(<- JR.getStatic "DownloadItemData" "ID"), (<- JR.call l_updatedValues "get_1" #[(<- JR.getStatic "DownloadItemData" "ID")]), l_updatedValues])
    pure JV.null


def m_getForItem_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_returnVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_keysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID"), l_id])
    let mut l_vector : JV := (<- JR.callSuper "AbSqlBean" this "getRows_1" #[l_keysAndValues])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_hashMap : JV := (<- JR.call l_vector "get_1" #[l_index])
            let _ := (<- JR.call l_returnVector "add_1" #[(<- JR.new "DownloadableItem" #[l_hashMap])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_DownloadItemsEntity") "putF_3" #[(<- JR.concat (JV.str "Found: ") l_size), this, (JV.str "getForItem")])
        pure ()
    return l_returnVector


def m_getForItem_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_downloadItemId : JV := (JR.arg jargs 1)
    let mut l_returnVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_keysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID"), l_id])
    let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getStatic "DownloadItemData" "ID"), l_downloadItemId])
    let mut l_vector : JV := (<- JR.callSuper "AbSqlBean" this "getRows_1" #[l_keysAndValues])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_hashMap : JV := (<- JR.call l_vector "get_1" #[l_index])
            let _ := (<- JR.call l_returnVector "add_1" #[(<- JR.new "DownloadableItem" #[l_hashMap])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_DownloadItemsEntity") "putF_3" #[(<- JR.concat (JV.str "Found: ") l_size), this, (JV.str "getForItem")])
        pure ()
    return l_returnVector


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlStrings") "CREATE_TABLE")]) "append_1" #[(<- JR.getField this "tableName_DownloadItemsEntity")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlStrings") "START")]) "append_1" #[(<- JR.getStatic "DownloadItemData" "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "DownloadItemData" "SPECIAL_NAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "DownloadItemData" "VERSION")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "DownloadItemData" "CHANGES")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlTypeStrings") "BLOB_NOT_NULL")]) "append_1" #[(<- JR.getStatic "DownloadItemData" "SYSTEM")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "DownloadItemData" "PLATFORM")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "DownloadItemData" "LICENSE_FILE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "DownloadItemData" "FILE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getStatic "DownloadItemData" "SIZE")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getStatic "DownloadItemData" "VALID_TIME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getStatic "DownloadItemData" "RETRIES")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlStrings") "PRIMARY_KEY")]) "append_1" #[(<- JR.getStatic "DownloadItemData" "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "DownloadItemsEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "InventoryDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "DownloadItemsEntity" "setTableName_1" #[(<- JR.getField this "tableName_DownloadItemsEntity")])
    pure this

initialize JR.registerClass {
    name := "DownloadItemsEntity",
    javaName := "org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity",
    super := "AbSqlBean",
    interfaces := #["DownloadItemsEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_DownloadItemsEntity", JV.null), ("basicItemData", JV.null), ("tableName_DownloadItemsEntity", JV.null)],
    statics := #[],
    methods := #[
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("delete_1", #["String"], false, m_delete_1), 
        ("update_1", #["HashMap"], false, m_update_1), 
        ("getForItem_1", #["String"], false, m_getForItem_1), 
        ("getForItem_2", #["String", "String"], false, m_getForItem_2), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DownloadItemsEntity


