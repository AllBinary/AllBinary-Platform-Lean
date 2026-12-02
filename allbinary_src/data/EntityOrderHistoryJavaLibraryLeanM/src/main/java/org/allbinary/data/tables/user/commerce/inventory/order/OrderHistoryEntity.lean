-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.user.commerce.inventory.order
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OrderHistoryEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_OrderHistoryEntity" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "tableName_OrderHistoryEntity" (JV.str "orderhistory")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_order : JV := (JR.arg jargs 1)
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    try
        let mut l_paymentInterface : JV := (<- JR.call (<- JR.new "PaymentEntity" #[]) "getDefault_1" #[l_userName])
        let mut l_billingAddress : JV := (<- JR.call (<- JR.new "BillingAddressesEntity" #[l_userName]) "getDefault_0" #[])
        let mut l_shippingAddress : JV := (<- JR.call (<- JR.new "ShippingAddressesEntity" #[l_userName]) "getDefault_0" #[])
        let mut l_abeClientInformation : JV := (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
        let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call l_order "getStoreName_0" #[])])
        let mut l_shippingInterface : JV := (<- JR.call (<- JR.new "ShippingMethods" #[l_abeClientInformation, l_storeFrontInterface]) "getShippingInterface_1" #[(<- JR.call l_order "getShippingMethod_0" #[])])
        let mut l_shippingCost : JV := (<- JR.call l_shippingInterface "getCost_1" #[l_order])
        let mut l_basketInterface : JV := (<- JR.call l_order "getBasket_0" #[])
        let mut l_subTotal : JV := (<- JR.call l_basketInterface "getSubTotal_0" #[])
        let mut l_taxRate : JV := (<- JR.call (<- JR.call (<- JR.callStatic "TaxFactory" "getInstance_0" #[]) "getInstance_2" #[l_abeClientInformation, l_storeFrontInterface]) "getTaxRate_2" #[l_shippingAddress, l_storeFrontInterface])
        let mut l_tax : JV := (<- JR.new "Money" #[])
        let mut l_total : JV := (<- JR.new "Money" #[])
        let _ := (<- JR.call l_total "add_1" #[(<- JR.call l_shippingCost "toString_0" #[])])
        let _ := (<- JR.call l_total "add_1" #[(<- JR.call l_subTotal "toString_0" #[])])
        let _ := (<- JR.call l_tax "add_1" #[(<- JR.call l_total "toString_0" #[])])
        let _ := (<- JR.call l_tax "multiply_1" #[l_taxRate])
        let _ := (<- JR.call l_total "add_1" #[(<- JR.call l_tax "toString_0" #[])])
        let mut l_empty : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.new "OrderHistoryIdGenerator" #[]) "getNext_0" #[])])
        let mut l_ZERO : JV := (<- JR.getField (<- JR.callStatic "TableDataFactory" "getInstance_0" #[]) "ZERO_STRING")
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_order "getId_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[l_userName])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_order "getStoreName_0" #[])])
        let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
        let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[l_ZERO])
        let _ := (<- JR.call l_vector "add_1" #[l_time])
        let _ := (<- JR.call l_vector "add_1" #[l_ZERO])
        let _ := (<- JR.call l_vector "add_1" #[l_ZERO])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.getStatic "OrderHistoryData" "PREPROCESSING")])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_order "getPaymentMethod_0" #[])])
        if JR.truth (<- JR.ne l_paymentInterface JV.null) then
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_paymentInterface "getName_0" #[])])
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_paymentInterface "getType_0" #[])])
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_paymentInterface "getExpiration_0" #[])])
            let mut l_random : JV := (JR.asI (<- JR.call (<- JR.new "Random" #[]) "nextInt_1" #[(<- JR.getStatic "SuperCrypt" "KEYMAX")]))
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.new "SuperCrypt" #[l_random]) "encrypt_1" #[(<- JR.call l_paymentInterface "getNumber_0" #[])])])
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.new "Integer" #[l_random]) "toString_0" #[])])
            pure ()
        else
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            let _ := (<- JR.call l_vector "add_1" #[l_ZERO])
            pure ()
        if JR.truth (<- JR.ne l_billingAddress JV.null) then
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_billingAddress "getName_0" #[])])
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_billingAddress "getStreet_0" #[])])
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_billingAddress "getCity_0" #[])])
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_billingAddress "getState_0" #[])])
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_billingAddress "getCode_0" #[])])
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_billingAddress "getCountry_0" #[])])
            pure ()
        else
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            pure ()
        if JR.truth (<- JR.ne l_shippingAddress JV.null) then
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_shippingAddress "getName_0" #[])])
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_shippingAddress "getStreet_0" #[])])
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_shippingAddress "getCity_0" #[])])
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_shippingAddress "getState_0" #[])])
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_shippingAddress "getCode_0" #[])])
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_shippingAddress "getCountry_0" #[])])
            pure ()
        else
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            let _ := (<- JR.call l_vector "add_1" #[l_empty])
            pure ()
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_order "getShippingMethod_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_subTotal "toString_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_shippingCost "toString_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_tax "toString_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_total "toString_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_order "getSpecial_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_order "getUserComments_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_order "getUserCancelComments_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_order "getStoreComments_0" #[])])
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call l_order "getStoreCancelComments_0" #[])])
        let _ := (<- JR.call this "insert_1" #[l_vector])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_OrderHistoryEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "commonStrings") "SUCCESS"), this, (<- JR.getInherited this "OrderHistoryEntity" "INSERT")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_OrderHistoryEntity") "put_4" #[(<- JR.concat (JV.str "Command Failed: ") l_vector), this, (<- JR.getInherited this "OrderHistoryEntity" "INSERT"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_insert_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "AbSqlBean" this "insert_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_OrderHistoryEntity") "putF_3" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "commonStrings") "SUCCESS"), this, (<- JR.getInherited this "OrderHistoryEntity" "INSERT")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_OrderHistoryEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "commonStrings") "FAILURE"), this, (<- JR.getInherited this "OrderHistoryEntity" "INSERT"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_setStatus_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_orderId : JV := (JR.arg jargs 0)
    let mut l_status : JV := (JR.arg jargs 1)
    try
        let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
        let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
        let mut l_updateHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_updateHashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "STATUS"), l_status])
        if JR.truth (<- JR.eq (<- JR.call l_status "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "CANCELLED")]) (JV.int 0)) then
            let _ := (<- JR.call l_updateHashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "CANCELDATE"), l_time])
            pure ()
        else
            if JR.truth (<- JR.eq (<- JR.call l_status "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "SHIPPED")]) (JV.int 0)) then
                let _ := (<- JR.call l_updateHashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "SHIPPEDDATE"), l_time])
                pure ()
        let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_3" #[(<- JR.getStatic "OrderData" "ID"), l_orderId, l_updateHashMap])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_OrderHistoryEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "commonStrings") "FAILURE"), this, (JV.str "setStatus"), l_e])
                pure ()
            pure ()
        else
            throw jex2
    pure JV.null


def m_setPaymentMethod_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_orderId : JV := (JR.arg jargs 0)
    let mut l_paymentMethod : JV := (JR.arg jargs 1)
    try
        let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
        let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
        let mut l_updateHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_updateHashMap "put_2" #[(<- JR.getStatic "PaymentData" "METHOD"), l_paymentMethod])
        let _ := (<- JR.call l_updateHashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "TRANSDATE"), l_time])
        let _ := (<- JR.callSuper "AbSqlBean" this "updateWhere_3" #[(<- JR.getStatic "OrderData" "ID"), l_orderId, l_updateHashMap])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_OrderHistoryEntity") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "commonStrings") "FAILURE"), this, (JV.str "setPaymentMethod"), l_e])
                pure ()
            pure ()
        else
            throw jex3
    pure JV.null


def m_getStoreOrders_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontInterface : JV := (JR.arg jargs 0)
    let mut l_orderReviewVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_whereHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), (<- JR.call l_storeFrontInterface "getName_0" #[])])
    let mut l_orderHashMapVector : JV := (<- JR.callSuper "AbSqlBean" this "getRows_1" #[l_whereHashMap])
    let mut l_size : JV := (JR.asI (<- JR.call l_orderHashMapVector "size_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_orderReviewHashMap : JV := (<- JR.call l_orderHashMapVector "get_1" #[l_i])
            let mut l_orderReview : JV := (<- JR.new "OrderHistory" #[(<- JR.new "Basket" #[]), l_orderReviewHashMap])
            let _ := (<- JR.call l_orderReviewVector "add_1" #[l_orderReview])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_orderReviewVector


def m_getOrders_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_orderReviewVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_whereHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), l_userName])
    let mut l_orderHashMapVector : JV := (<- JR.callSuper "AbSqlBean" this "getRows_1" #[l_whereHashMap])
    let mut l_size : JV := (JR.asI (<- JR.call l_orderHashMapVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_orderReviewHashMap : JV := (<- JR.call l_orderHashMapVector "get_1" #[l_index])
            let mut l_orderReview : JV := (<- JR.new "OrderHistory" #[(<- JR.new "Basket" #[]), l_orderReviewHashMap])
            let _ := (<- JR.call l_orderReviewVector "add_1" #[l_orderReview])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_orderReviewVector


def m_getOrders_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_status : JV := (JR.arg jargs 0)
    let mut l_fromDate : JV := (JR.arg jargs 1)
    let mut l_toDate : JV := (JR.arg jargs 2)
    let mut l_orderReviewVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_whereHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "STATUS"), l_status])
    let mut l_orderHashMapVector : JV := (<- JR.callSuper "AbSqlBean" this "getRowsWhereBetween_4" #[l_whereHashMap, (<- JR.getStatic "OrderHistoryData" "ORDERDATE"), l_fromDate, l_toDate])
    let mut l_size : JV := (JR.asI (<- JR.call l_orderHashMapVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_orderReviewHashMap : JV := (<- JR.call l_orderHashMapVector "get_1" #[l_index])
            let mut l_orderReview : JV := (<- JR.new "OrderHistory" #[(<- JR.new "Basket" #[]), l_orderReviewHashMap])
            let _ := (<- JR.call l_orderReviewVector "add_1" #[l_orderReview])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_orderReviewVector


def m_getOrders_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromDate : JV := (JR.arg jargs 0)
    let mut l_toDate : JV := (JR.arg jargs 1)
    let mut l_orderReviewVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_orderHashMapVector : JV := (<- JR.callSuper "AbSqlBean" this "getRowsWhereBetween_3" #[(<- JR.getStatic "OrderHistoryData" "ORDERDATE"), l_fromDate, l_toDate])
    let mut l_size : JV := (JR.asI (<- JR.call l_orderHashMapVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_orderReviewHashMap : JV := (<- JR.call l_orderHashMapVector "get_1" #[l_index])
            let mut l_orderReview : JV := (<- JR.new "OrderHistory" #[(<- JR.new "Basket" #[]), l_orderReviewHashMap])
            let _ := (<- JR.call l_orderReviewVector "add_1" #[l_orderReview])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_orderReviewVector


def m_getOrder_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    let mut l_whereHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.getStatic "OrderData" "ID"), l_id])
    let mut l_orderReviewHashMap : JV := (<- JR.callSuper "AbSqlBean" this "getRow_1" #[l_whereHashMap])
    if JR.truth (<- JR.ne l_orderReviewHashMap JV.null) then
        let mut l_orderHistory : JV := (<- JR.new "OrderHistory" #[(<- JR.new "Basket" #[]), l_orderReviewHashMap])
        return l_orderHistory
    else
        return JV.null
    pure JV.null


def m_createTableStatement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_entryData : JV := (<- JR.callStatic "EntryData" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "CREATE TABLE ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "tableName_OrderHistoryEntity")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " (")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_entryData "ID")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderData" "ID")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "UserData" "USERNAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "SHIPPEDDATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " BIGINT(19) UNSIGNED ,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "ORDERDATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_BIG_INT_UNSIGNED_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "TRANSDATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " BIGINT(19) UNSIGNED ,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "CANCELDATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " BIGINT(19) UNSIGNED ,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "STATUS")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PaymentData" "METHOD")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PaymentData" "NAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " VARCHAR(255) ,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PaymentData" "TYPE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " VARCHAR(255) ,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PaymentData" "EXPIRATION")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " VARCHAR(255) ,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PaymentData" "NUMBER")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " VARCHAR(255) ,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_entryData "ENCRYPTION")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " BIGINT(19) UNSIGNED ,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "BillingAddressData" "NAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "BillingAddressData" "STREET")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "BillingAddressData" "CITY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "BillingAddressData" "STATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "BillingAddressData" "CODE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "BillingAddressData" "COUNTRY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingAddressData" "NAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingAddressData" "STREET")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingAddressData" "CITY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingAddressData" "STATE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingAddressData" "CODE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingAddressData" "COUNTRY")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingMethodData" "NAME")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "SUBTOTAL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "SHIPPINGCOST")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "TAX")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderHistoryData" "TOTAL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "MAX_CHAR_COLUMN_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_entryData "SPECIAL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " VARCHAR(255) ,")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderData" "CUSTOMERCOMMENT")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderData" "CUSTOMERCANCELCOMMENT")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderData" "STORECOMMENT")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "OrderData" "STORECANCELCOMMENT")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryEntity" "sqlTypeStrings") "BLOB_NOT_NULL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "PRIMARY KEY(")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_entryData "ID")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ") )")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_createTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "createTable_1" #[(<- JR.call this "createTableStatement_0" #[])])


def m_dropTable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "AbSqlBean" this "dropTable_0" #[])


def m_update_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_whereHashMap : JV := (JR.arg jargs 0)
    let mut l_orderHashMap : JV := (JR.arg jargs 1)
    try
        let _ := (<- JR.callInherited this "OrderHistoryEntity" "updateWhere_2" #[l_whereHashMap, l_orderHashMap])
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            throw l_e
        else
            throw jex4
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbSqlBean" this #[(<- JR.new "HistoryDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "OrderHistoryEntity" "setTableName_1" #[(<- JR.getField this "tableName_OrderHistoryEntity")])
    pure this

initialize JR.registerClass {
    name := "OrderHistoryEntity",
    javaName := "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity",
    super := "AbSqlBean",
    interfaces := #["OrderHistoryEntityInterface"],
    isInterface := false,
    fields := #[("logUtil_OrderHistoryEntity", JV.null), ("tableName_OrderHistoryEntity", JV.null)],
    statics := #[],
    methods := #[
        ("insert_2", #["String", "Order"], false, m_insert_2), 
        ("insert_1", #["BasicArrayList"], false, m_insert_1), 
        ("setStatus_2", #["String", "String"], false, m_setStatus_2), 
        ("setPaymentMethod_2", #["String", "String"], false, m_setPaymentMethod_2), 
        ("getStoreOrders_1", #["StoreFrontInterface"], false, m_getStoreOrders_1), 
        ("getOrders_1", #["String"], false, m_getOrders_1), 
        ("getOrders_3", #["String", "String", "String"], false, m_getOrders_3), 
        ("getOrders_2", #["String", "String"], false, m_getOrders_2), 
        ("getOrder_1", #["String"], false, m_getOrder_1), 
        ("createTableStatement_0", #[], false, m_createTableStatement_0), 
        ("createTable_0", #[], false, m_createTable_0), 
        ("dropTable_0", #[], false, m_dropTable_0), 
        ("update_2", #["HashMap", "HashMap"], false, m_update_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OrderHistoryEntity


