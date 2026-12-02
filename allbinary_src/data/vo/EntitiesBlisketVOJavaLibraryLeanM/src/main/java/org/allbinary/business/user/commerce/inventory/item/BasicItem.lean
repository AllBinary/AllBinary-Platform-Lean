-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.item
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicItem

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setId_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_itemId : JV := (JR.arg jargs 0)
    JR.setField this "itemId" l_itemId
    pure JV.null


def m_setNumber_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_number : JV := (JR.arg jargs 0)
    JR.setField this "number" l_number
    pure JV.null


def m_setInBaskets_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "inBaskets" l_value
    pure JV.null


def m_setWeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "weight" l_value
    pure JV.null


def m_setNewOrUsed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "newOrUsed" l_value
    pure JV.null


def m_setSummary_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "summary" l_value
    pure JV.null


def m_setDistributor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "distributor" l_value
    pure JV.null


def m_setIdUsedByDistributor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "idUsedByDistributor" l_value
    pure JV.null


def m_setProducedBy_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "producedBy" l_value
    pure JV.null


def m_setProductionDate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "productionDate" l_value
    pure JV.null


def m_setStartProductionDate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "startProductionDate" l_value
    pure JV.null


def m_setDescription_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "description" l_value
    pure JV.null


def m_setKeywords_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "keywords" l_value
    pure JV.null


def m_setCategory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "category" l_value
    pure JV.null


def m_setType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "type" l_value
    pure JV.null


def m_setSmallImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "smallImage" l_value
    pure JV.null


def m_setMediumImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "mediumImage" l_value
    pure JV.null


def m_setLargeImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "largeImage" l_value
    pure JV.null


def m_setTimeEntered_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "timeEntered" l_value
    pure JV.null


def m_setLastModified_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "lastModified" l_value
    pure JV.null


def m_setPrice_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "price" l_value
    pure JV.null


def m_setComment_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "comment" l_value
    pure JV.null


def m_setCustoms_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "customs" l_value
    pure JV.null


def m_setDownloads_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "downloads" l_value
    if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "downloads")])) then
        let mut l_downloadInteger : JV := (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.getField this "downloads")])
        if JR.truth (<- JR.ne (<- JR.call l_downloadInteger "intValue_0" #[]) (JV.int 0)) then
            let _ := (<- JR.call this "setDownloadable_1" #[(JV.bool true)])
            pure ()
        pure ()
    pure JV.null


def m_setGroups_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "groups" l_value
    pure JV.null


def m_setOptions_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "options" l_value
    pure JV.null


def m_setPermissions_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "permissions" l_value
    pure JV.null


def m_setSpecials_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "specials" l_value
    pure JV.null


def m_setEnabled_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "enabled" l_value
    pure JV.null


def m_getId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "itemId")


def m_getNumber_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "number")


def m_getInBaskets_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inBaskets")


def m_getWeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "weight")


def m_getNewOrUsed_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "newOrUsed")


def m_getSummary_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "summary")


def m_getDistributor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "distributor")


def m_getIdUsedByDistributor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "idUsedByDistributor")


def m_getProducedBy_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "producedBy")


def m_getProductionDate_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "productionDate")


def m_getStartProductionDate_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "startProductionDate")


def m_getDescription_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "description")


def m_getKeywords_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "keywords")


def m_getCategory_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "category")


def m_getType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "type")


def m_getSmallImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "smallImage")


def m_getMediumImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "mediumImage")


def m_getLargeImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "largeImage")


def m_getTimeEntered_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "timeEntered")


def m_getLastModified_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "lastModified")


def m_getPrice_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "price")


def m_getComment_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "comment")


def m_getCustoms_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "customs")


def m_getDownloads_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "downloads")


def m_getGroups_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "groups")


def m_getOptions_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "options")


def m_getPermissions_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "permissions")


def m_getSpecials_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "specials")


def m_setDownloadable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_downloadable : JV := (JR.arg jargs 0)
    JR.setField this "downloadable" l_downloadable
    pure JV.null


def m_isDownloadable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "downloadable")


def m_getEnabled_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "enabled")


def m_getTotal_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_itemTotal : JV := (<- JR.new "Money" #[(<- JR.getField this "price")])
    let _ := (<- JR.call l_itemTotal "multiply_1" #[(<- JR.call (<- JR.new "Integer" #[(<- JR.getField this "number")]) "intValue_0" #[])])
    return l_itemTotal


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRODUCTSEARCHLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "toHashMap")])
        pure ()
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID"), (<- JR.getField this "itemId")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "NUMBER"), (<- JR.getField this "number")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "INBASKETS"), (<- JR.getField this "inBaskets")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "WEIGHT"), (<- JR.getField this "weight")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE"), (<- JR.getField this "enabled")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "NEWORUSED"), (<- JR.getField this "newOrUsed")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "SUMMARY"), (<- JR.getField this "summary")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "DISTRIBUTOR"), (<- JR.getField this "distributor")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "IDUSEDBYDISTRIBUTOR"), (<- JR.getField this "idUsedByDistributor")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "PRODUCEDBY"), (<- JR.getField this "producedBy")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "PRODUCTIONDATE"), (<- JR.getField this "productionDate")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "STARTPRODUCTIONDATE"), (<- JR.getField this "startProductionDate")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "DESCRIPTION"), (<- JR.getField this "description")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "KEYWORDS"), (<- JR.getField this "keywords")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "CATEGORY"), (<- JR.getField this "category")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "TYPE"), (<- JR.getField this "type")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "SMALLIMAGE"), (<- JR.getField this "smallImage")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "MEDIUMIMAGE"), (<- JR.getField this "mediumImage")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "LARGEIMAGE"), (<- JR.getField this "largeImage")])
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_time : JV := (<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED"), l_time])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "PRICE"), (<- JR.call (<- JR.getField this "price") "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "COMMENT"), (<- JR.getField this "comment")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "CUSTOMS"), (<- JR.getField this "customs")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "DOWNLOADS"), (<- JR.call this "getDownloads_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "GROUPS"), (<- JR.getField this "groups")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "OPTIONS"), (<- JR.getField this "options")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "PERMISSIONS"), (<- JR.getField this "permissions")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "SPECIALS"), (<- JR.getField this "specials")])
    return l_hashMap


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRODUCTSEARCHLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "toVector")])
        pure ()
    let mut l_values : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "itemId")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "number")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "inBaskets")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "weight")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "enabled")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "newOrUsed")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "summary")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "distributor")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "idUsedByDistributor")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "producedBy")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "productionDate")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "startProductionDate")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "description")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "keywords")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "category")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "type")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call this "getSmallImage_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call this "getMediumImage_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call this "getLargeImage_0" #[])])
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_time : JV := (<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])
    let _ := (<- JR.call l_values "add_1" #[l_time])
    let _ := (<- JR.call l_values "add_1" #[l_time])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call (<- JR.getField this "price") "toString_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "comment")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "customs")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.call this "getDownloads_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "groups")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "options")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "permissions")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "specials")])
    return l_values


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getId_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_itemHashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRODUCTSEARCHLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "Constructor(HashMap)")])
        pure ()
    JR.setField this "itemId" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")])
    JR.setField this "number" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "NUMBER")])
    JR.setField this "inBaskets" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "INBASKETS")])
    JR.setField this "weight" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "WEIGHT")])
    JR.setField this "enabled" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE")])
    JR.setField this "newOrUsed" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "NEWORUSED")])
    JR.setField this "summary" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "SUMMARY")])
    JR.setField this "distributor" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "DISTRIBUTOR")])
    JR.setField this "idUsedByDistributor" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "IDUSEDBYDISTRIBUTOR")])
    JR.setField this "producedBy" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "PRODUCEDBY")])
    JR.setField this "productionDate" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "PRODUCTIONDATE")])
    JR.setField this "startProductionDate" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "STARTPRODUCTIONDATE")])
    JR.setField this "description" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "DESCRIPTION")])
    JR.setField this "keywords" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "KEYWORDS")])
    JR.setField this "category" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "CATEGORY")])
    JR.setField this "type" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "TYPE")])
    JR.setField this "smallImage" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "SMALLIMAGE")])
    JR.setField this "mediumImage" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "MEDIUMIMAGE")])
    JR.setField this "largeImage" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "LARGEIMAGE")])
    JR.setField this "timeEntered" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED")])
    JR.setField this "lastModified" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED")])
    JR.setField this "price" (<- JR.new "Money" #[(<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "PRICE")])])
    JR.setField this "comment" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "COMMENT")])
    JR.setField this "customs" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "CUSTOMS")])
    let _ := (<- JR.call this "setDownloads_1" #[(<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "DOWNLOADS")])])
    JR.setField this "groups" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "GROUPS")])
    JR.setField this "options" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "OPTIONS")])
    JR.setField this "permissions" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "PERMISSIONS")])
    JR.setField this "specials" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "SPECIALS")])
    pure this


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRODUCTSEARCHLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    let mut l_EMPTY : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "itemId" (<- JR.call (<- JR.new "ProductIdGenerator" #[]) "getNext_0" #[])
    JR.setField this "number" (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")
    JR.setField this "inBaskets" l_EMPTY
    JR.setField this "weight" l_EMPTY
    JR.setField this "enabled" l_EMPTY
    JR.setField this "newOrUsed" l_EMPTY
    JR.setField this "summary" l_EMPTY
    JR.setField this "distributor" l_EMPTY
    JR.setField this "idUsedByDistributor" l_EMPTY
    JR.setField this "producedBy" l_EMPTY
    JR.setField this "productionDate" l_EMPTY
    JR.setField this "startProductionDate" l_EMPTY
    JR.setField this "description" l_EMPTY
    JR.setField this "keywords" l_EMPTY
    JR.setField this "category" l_EMPTY
    JR.setField this "type" l_EMPTY
    JR.setField this "smallImage" l_EMPTY
    JR.setField this "mediumImage" l_EMPTY
    JR.setField this "largeImage" l_EMPTY
    JR.setField this "timeEntered" l_EMPTY
    JR.setField this "lastModified" l_EMPTY
    JR.setField this "price" (<- JR.new "Money" #[])
    JR.setField this "comment" l_EMPTY
    JR.setField this "customs" l_EMPTY
    let _ := (<- JR.call this "setDownloads_1" #[l_EMPTY])
    JR.setField this "groups" l_EMPTY
    JR.setField this "options" l_EMPTY
    JR.setField this "permissions" l_EMPTY
    JR.setField this "specials" l_EMPTY
    pure this

initialize JR.registerClass {
    name := "BasicItem",
    javaName := "org.allbinary.business.user.commerce.inventory.item.BasicItem",
    super := "Object",
    interfaces := #["ItemInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("basicItemData", JV.null), ("itemId", JV.null), ("number", JV.null), ("inBaskets", JV.null), ("weight", JV.null), ("enabled", JV.null), ("newOrUsed", JV.null), ("summary", JV.null), ("distributor", JV.null), ("idUsedByDistributor", JV.null), ("producedBy", JV.null), ("productionDate", JV.null), ("startProductionDate", JV.null), ("description", JV.null), ("keywords", JV.null), ("category", JV.null), ("type", JV.null), ("smallImage", JV.null), ("mediumImage", JV.null), ("largeImage", JV.null), ("price", JV.null), ("comment", JV.null), ("customs", JV.null), ("downloads", JV.null), ("groups", JV.null), ("options", JV.null), ("permissions", JV.null), ("specials", JV.null), ("downloadable", (JV.bool false)), ("timeEntered", JV.null), ("lastModified", JV.null)],
    statics := #[],
    methods := #[
        ("setId_1", #["String"], false, m_setId_1), 
        ("setNumber_1", #["String"], false, m_setNumber_1), 
        ("setInBaskets_1", #["String"], false, m_setInBaskets_1), 
        ("setWeight_1", #["String"], false, m_setWeight_1), 
        ("setNewOrUsed_1", #["String"], false, m_setNewOrUsed_1), 
        ("setSummary_1", #["String"], false, m_setSummary_1), 
        ("setDistributor_1", #["String"], false, m_setDistributor_1), 
        ("setIdUsedByDistributor_1", #["String"], false, m_setIdUsedByDistributor_1), 
        ("setProducedBy_1", #["String"], false, m_setProducedBy_1), 
        ("setProductionDate_1", #["String"], false, m_setProductionDate_1), 
        ("setStartProductionDate_1", #["String"], false, m_setStartProductionDate_1), 
        ("setDescription_1", #["String"], false, m_setDescription_1), 
        ("setKeywords_1", #["String"], false, m_setKeywords_1), 
        ("setCategory_1", #["String"], false, m_setCategory_1), 
        ("setType_1", #["String"], false, m_setType_1), 
        ("setSmallImage_1", #["String"], false, m_setSmallImage_1), 
        ("setMediumImage_1", #["String"], false, m_setMediumImage_1), 
        ("setLargeImage_1", #["String"], false, m_setLargeImage_1), 
        ("setTimeEntered_1", #["String"], false, m_setTimeEntered_1), 
        ("setLastModified_1", #["String"], false, m_setLastModified_1), 
        ("setPrice_1", #["Money"], false, m_setPrice_1), 
        ("setComment_1", #["String"], false, m_setComment_1), 
        ("setCustoms_1", #["String"], false, m_setCustoms_1), 
        ("setDownloads_1", #["String"], false, m_setDownloads_1), 
        ("setGroups_1", #["String"], false, m_setGroups_1), 
        ("setOptions_1", #["String"], false, m_setOptions_1), 
        ("setPermissions_1", #["String"], false, m_setPermissions_1), 
        ("setSpecials_1", #["String"], false, m_setSpecials_1), 
        ("setEnabled_1", #["String"], false, m_setEnabled_1), 
        ("getId_0", #[], false, m_getId_0), 
        ("getNumber_0", #[], false, m_getNumber_0), 
        ("getInBaskets_0", #[], false, m_getInBaskets_0), 
        ("getWeight_0", #[], false, m_getWeight_0), 
        ("getNewOrUsed_0", #[], false, m_getNewOrUsed_0), 
        ("getSummary_0", #[], false, m_getSummary_0), 
        ("getDistributor_0", #[], false, m_getDistributor_0), 
        ("getIdUsedByDistributor_0", #[], false, m_getIdUsedByDistributor_0), 
        ("getProducedBy_0", #[], false, m_getProducedBy_0), 
        ("getProductionDate_0", #[], false, m_getProductionDate_0), 
        ("getStartProductionDate_0", #[], false, m_getStartProductionDate_0), 
        ("getDescription_0", #[], false, m_getDescription_0), 
        ("getKeywords_0", #[], false, m_getKeywords_0), 
        ("getCategory_0", #[], false, m_getCategory_0), 
        ("getType_0", #[], false, m_getType_0), 
        ("getSmallImage_0", #[], false, m_getSmallImage_0), 
        ("getMediumImage_0", #[], false, m_getMediumImage_0), 
        ("getLargeImage_0", #[], false, m_getLargeImage_0), 
        ("getTimeEntered_0", #[], false, m_getTimeEntered_0), 
        ("getLastModified_0", #[], false, m_getLastModified_0), 
        ("getPrice_0", #[], false, m_getPrice_0), 
        ("getComment_0", #[], false, m_getComment_0), 
        ("getCustoms_0", #[], false, m_getCustoms_0), 
        ("getDownloads_0", #[], false, m_getDownloads_0), 
        ("getGroups_0", #[], false, m_getGroups_0), 
        ("getOptions_0", #[], false, m_getOptions_0), 
        ("getPermissions_0", #[], false, m_getPermissions_0), 
        ("getSpecials_0", #[], false, m_getSpecials_0), 
        ("setDownloadable_1", #["boolean"], false, m_setDownloadable_1), 
        ("isDownloadable_0", #[], false, m_isDownloadable_0), 
        ("getEnabled_0", #[], false, m_getEnabled_0), 
        ("getTotal_0", #[], false, m_getTotal_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("jinit_1", #["HashMap"], false, jinit_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicItem


