-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user.commerce.inventory.order
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OrderItemsEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_OrderItemsEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    JR.setField this "tableName_OrderItemsEntity" (JV.str "orderitems")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_order : JV := (JR.arg jargs 1)
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    try
        let mut l_basket : JV := (<- JR.call l_order "getBasket_0" #[])
        let mut l_items : JV := (<- JR.call l_basket "getIds_0" #[])
        let mut l_ZERO_STRING : JV := (<- JR.getField (<- JR.callStatic "TableDataFactory" "getInstance_0" #[]) "ZERO_STRING")
        let mut l_EMPTY_STRING : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
        let mut l_inventoryEntity : JV := (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[])
        let mut l_itemsArray : JV := (<- JR.call l_items "toArray_0" #[])
        let mut l_itemsSize : JV := (JR.asI (<- JR.alen l_itemsArray))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_itemsSize)) then break
                let mut l_item : JV := (<- JR.aget l_itemsArray l_i)
                let mut l_itemInterface : JV := (<- JR.call l_inventoryEntity "getItem_1" #[l_item])
                l_vector := (<- JR.new "BasicArrayListD" #[])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.new "OrderItemIdGenerator" #[]) "getNext_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_order "getId_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField (<- JR.callStatic "TableDataFactory" "getInstance_0" #[]) "INTEGER_MAX_VALUE_STRING")])
                let _ := (<- JR.call l_vector "add_1" #[l_userName])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_order "getStoreName_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getId_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.call l_basket "getNumberOf_1" #[l_item]) "toString_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getNewOrUsed_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getSummary_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getDistributor_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getIdUsedByDistributor_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getProducedBy_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getProductionDate_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getStartProductionDate_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getDescription_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getKeywords_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getCategory_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getType_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getSmallImage_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getMediumImage_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getLargeImage_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getWeight_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.call l_itemInterface "getPrice_0" #[]) "toString_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getComment_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getCustoms_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_itemInterface "getDownloads_0" #[])])
                let _ := (<- JR.call l_vector "add_1" #[l_EMPTY_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_EMPTY_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_EMPTY_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_EMPTY_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_EMPTY_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_EMPTY_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_EMPTY_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_EMPTY_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_EMPTY_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_EMPTY_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_EMPTY_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_EMPTY_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_EMPTY_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_ZERO_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_ZERO_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_ZERO_STRING])
                let _ := (<- JR.call l_vector "add_1" #[l_ZERO_STRING])
                let _ := (<- JR.call this "insert_1" #[l_vector])
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_OrderItemsEntity") "putF_3" #[(<- JR.concat (JV.str "Command Success Added: ") (<- JR.call l_items "size_0" #[])), this, (<- JR.getInherited this "OrderItemsEntity" "INSERT")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_OrderItemsEntity") "put_4" #[(<- JR.concat (JV.str "Command Failed: ") (<- JR.call l_vector "toString_0" #[])), this, (<- JR.getInherited this "OrderItemsEntity" "INSERT"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_setStatus_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_orderId : JV := (JR.arg jargs 0)
    let mut l_groupId : JV := (JR.arg jargs 1)
    let mut l_status : JV := (JR.arg jargs 2)
    try
        let mut l_whereHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let mut l_updateHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.getStatic "OrderData" "ID"), l_orderId])
        let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.getStatic "ShippingMethodData" "GROUP"), l_groupId])
        let _ := (<- JR.call l_updateHashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "STATUS"), l_status])
        let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_2" #[l_whereHashMap, l_updateHashMap])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_OrderItemsEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "commonStrings") "FAILURE"), this, (JV.str "setStatus"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_isEverythingShipped_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_orderId : JV := (JR.arg jargs 0)
    try
        let mut l_itemStatusVector : JV := (<- JR.callSuper "AbSqlBean" this "getColumnWhere_3" #[(<- JR.getStatic "OrderHistoryData" "STATUS"), (<- JR.getStatic "OrderData" "ID"), l_orderId])
        let mut l_size : JV := (JR.asI (<- JR.call l_itemStatusVector "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_status : JV := (<- JR.call l_itemStatusVector "get_1" #[l_index])
                if JR.truth (<- JR.ne (<- JR.call l_status "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "SHIPPED")]) (JV.int 0)) then
                    return (JV.bool false)
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return (JV.bool true)
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_OrderItemsEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "commonStrings") "FAILURE"), this, (JV.str "isEverythingShipped"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex2
    pure JV.null


def m_getBasketReview_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_orderId : JV := (JR.arg jargs 0)
    try
        let mut l_basketReview : JV := (<- JR.new "BasketReview" #[])
        let mut l_keyValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_keyValues "put_2" #[(<- JR.getStatic "OrderData" "ID"), l_orderId])
        let mut l_items : JV := (<- JR.callSuper "AbSqlBean" this "getRows_1" #[l_keyValues])
        let mut l_entryData : JV := (<- JR.callStatic "EntryData" "getInstance_0" #[])
        if JR.truth (<- JR.cand (<- JR.ne l_items JV.null) (do pure (<- JR.gt (<- JR.call l_items "size_0" #[]) (JV.int 0)))) then
            let mut l_EMPTY_STRING : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
            let mut l_itemsArray : JV := (<- JR.call l_items "toArray_0" #[])
            let mut l_itemsSize : JV := (JR.asI (<- JR.alen l_itemsArray))
            if true then
                let mut l_i : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_i l_itemsSize)) then break
                    let mut l_itemHashMap : JV := (<- JR.aget l_itemsArray l_i)
                    let _ := (<- JR.call l_itemHashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "INBASKETS"), l_EMPTY_STRING])
                    let _ := (<- JR.call l_itemHashMap "put_2" #[(<- JR.getField l_entryData "ENABLE"), l_EMPTY_STRING])
                    let _ := (<- JR.call l_itemHashMap "put_2" #[(<- JR.getField l_entryData "TIMECREATED"), l_EMPTY_STRING])
                    let _ := (<- JR.call l_itemHashMap "put_2" #[(<- JR.getField l_entryData "LASTMODIFIED"), l_EMPTY_STRING])
                    let _ := (<- JR.call l_itemHashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "GROUPS"), l_EMPTY_STRING])
                    let _ := (<- JR.call l_itemHashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "OPTIONS"), l_EMPTY_STRING])
                    let _ := (<- JR.call l_itemHashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "PERMISSIONS"), l_EMPTY_STRING])
                    let _ := (<- JR.call l_itemHashMap "put_2" #[(<- JR.getField (<- JR.getField this "basicItemData") "SPECIALS"), l_EMPTY_STRING])
                    let mut l_item : JV := (<- JR.new "Item" #[l_itemHashMap])
                    let _ := (<- JR.call l_basketReview "addItem_1" #[l_item])
                    l_i := (JR.inc l_i)
                    pure ()
                pure ()
            return l_basketReview
        else
            return JV.null
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_OrderItemsEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "commonStrings") "FAILURE"), this, (JV.str "getBasketReview"), l_e])
                pure ()
            return JV.null
        else
            throw jex3
    pure JV.null


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_entryData : JV := (<- JR.callStatic "EntryData" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "CREATE TABLE ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "tableName_OrderItemsEntity")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " (")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_entryData "ID")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderData" "ID")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingMethodData" "GROUP")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "UserData" "USERNAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "NUMBER")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "NEWORUSED")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "SUMMARY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "DISTRIBUTOR")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "IDUSEDBYDISTRIBUTOR")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "PRODUCEDBY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "PRODUCTIONDATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "STARTPRODUCTIONDATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "DESCRIPTION")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "KEYWORDS")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "CATEGORY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "TYPE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "SMALLIMAGE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "MEDIUMIMAGE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "LARGEIMAGE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "WEIGHT")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "PRICE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " VARCHAR(20) NOT NULL,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "COMMENT")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "CUSTOMS")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "DOWNLOADS")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingMethodData" "COST")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "TAX")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingAddressData" "NAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingAddressData" "STREET")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingAddressData" "CITY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingAddressData" "STATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingAddressData" "CODE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingAddressData" "COUNTRY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingMethodData" "NAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_entryData "SPECIAL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " VARCHAR(255) ,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "STATUS")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "CANCELINFO")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "CANCELTYPE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "SHIPPEDDATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " BIGINT(19) UNSIGNED ,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "ORDERDATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderItemsEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "TRANSDATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " BIGINT(19) UNSIGNED ,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "CANCELDATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " BIGINT(19) UNSIGNED ,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "PRIMARY KEY(")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_entryData "ID")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ") )")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "HistoryDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "OrderItemsEntity" "setTableName_1" #[(<- JR.getField this "tableName_OrderItemsEntity")])
    pure this

initialize JR.registerClass {
    name := "OrderItemsEntity",
    javaName := "org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity",
    super := "AbSqlBean",
    interfaces := #["OrderItemsEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_OrderItemsEntity", JV.null), ("basicItemData", JV.null), ("tableName_OrderItemsEntity", JV.null)],
    statics := #[],
    methods := #[
        ("insert_2", #["String", "OrderInterface"], false, m_insert_2), 
        ("setStatus_3", #["String", "String", "String"], false, m_setStatus_3), 
        ("isEverythingShipped_1", #["String"], false, m_isEverythingShipped_1), 
        ("getBasketReview_1", #["String"], false, m_getBasketReview_1), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OrderItemsEntity


