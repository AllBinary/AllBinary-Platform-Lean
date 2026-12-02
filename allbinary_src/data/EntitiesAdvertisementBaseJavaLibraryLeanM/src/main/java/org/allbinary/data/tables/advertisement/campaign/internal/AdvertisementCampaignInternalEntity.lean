-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.advertisement.campaign.internal
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvertisementCampaignInternalEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_AdvertisementCampaignInternalEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "tableName_AdvertisementCampaignInternalEntity" (JV.str "adCampaignInternal")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_delete_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "deleteWhere_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), l_value])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_AdvertisementCampaignInternalEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "commonStrings") "SUCCESS"), this, (<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "commonStrings") "delete")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AdvertisementCampaignInternalEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "commonStrings") "delete"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_getCampaignsInStore_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    let mut l_keysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), l_storeName])
    let mut l_hashMapVector : JV := (<- JR.callSuper "AbSqlBean" this "getRows_1" #[l_keysAndValues])
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_hashMapVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_hashMap : JV := (<- JR.call l_hashMapVector "get_1" #[l_index])
            if JR.truth (<- JR.ne l_hashMap JV.null) then
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.new "AdvertisementCampaign" #[l_hashMap])])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.new "AdvertisementCampaigns" #[l_vector])


def m_get_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_keysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), l_storeName])
    let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getField (<- JR.callStatic "AdvertisementCampaignData" "getInstance_0" #[]) "NAME"), l_name])
    let mut l_hashMap : JV := (<- JR.callSuper "AbSqlBean" this "getRow_1" #[l_keysAndValues])
    if JR.truth (<- JR.ne l_hashMap JV.null) then
        return (<- JR.new "AdvertisementCampaign" #[l_hashMap])
    else
        return JV.null
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_updatedValues : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_3" #[(<- JR.getField (<- JR.call (<- JR.callStatic "EntryData" "getInstance_0" #[]) "getInstance_0" #[]) "ID"), (<- JR.call l_updatedValues "get_1" #[(<- JR.getField (<- JR.call (<- JR.callStatic "EntryData" "getInstance_0" #[]) "getInstance_0" #[]) "ID")]), l_updatedValues])
    pure JV.null


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_entryData : JV := (<- JR.call (<- JR.callStatic "EntryData" "getInstance_0" #[]) "getInstance_0" #[])
    let mut l_advertisementCampaignData : JV := (<- JR.callStatic "AdvertisementCampaignData" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "sqlStrings") "CREATE_TABLE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "AdvertisementCampaignInternalEntity" "getTableName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "sqlStrings") "START")])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_entryData "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField l_advertisementCampaignData "NAME")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField l_advertisementCampaignData "DESCRIPTION")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")]) "append_1" #[(<- JR.getField l_advertisementCampaignData "CONFIG")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "sqlTypeStrings") "BLOB_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "TimeData" "getInstance_0" #[]) "START")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.callStatic "TimeData" "getInstance_0" #[]) "END")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField l_entryData "TIMECREATED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField l_entryData "LASTMODIFIED")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "sqlStrings") "PRIMARY_KEY")]) "append_1" #[(<- JR.getField l_entryData "ID")]) "append_1" #[(<- JR.getField (<- JR.getInherited this "AdvertisementCampaignInternalEntity" "sqlStrings") "END")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_returnStr : JV := (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])
    return l_returnStr


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "UserDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "AdvertisementCampaignInternalEntity" "setTableName_1" #[(<- JR.getField this "tableName_AdvertisementCampaignInternalEntity")])
    pure this

initialize JR.registerClass {
    name := "AdvertisementCampaignInternalEntity",
    javaName := "org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntity",
    super := "AbSqlBean",
    interfaces := #["AdvertisementCampaignInternalEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_AdvertisementCampaignInternalEntity", JV.null), ("tableName_AdvertisementCampaignInternalEntity", JV.null)],
    statics := #[],
    methods := #[
        ("delete_1", #["String"], false, m_delete_1), 
        ("getCampaignsInStore_1", #["String"], false, m_getCampaignsInStore_1), 
        ("get_2", #["String", "String"], false, m_get_2), 
        ("update_1", #["HashMap"], false, m_update_1), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvertisementCampaignInternalEntity


