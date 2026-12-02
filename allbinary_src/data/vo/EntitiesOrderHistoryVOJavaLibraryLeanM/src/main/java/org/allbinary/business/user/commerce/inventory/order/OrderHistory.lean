-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.order
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OrderHistory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setUserName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "userName" l_value
    pure JV.null


def m_setDefaultShippingAddress_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_shippingAddress : JV := (JR.arg jargs 0)
    JR.setField this "shippingAddress" l_shippingAddress
    pure JV.null


def m_setBillingAddress_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_billingAddress : JV := (JR.arg jargs 0)
    JR.setField this "billingAddress" l_billingAddress
    pure JV.null


def m_setPaymentInfo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_payment : JV := (JR.arg jargs 0)
    JR.setField this "payment" l_payment
    pure JV.null


def m_setShipDate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "shipDate" l_value
    pure JV.null


def m_setOrderDate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "orderDate" l_value
    pure JV.null


def m_setTransDate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "transDate" l_value
    pure JV.null


def m_setCancelDate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "cancelDate" l_value
    pure JV.null


def m_setStatus_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "status" l_value
    pure JV.null


def m_setSubTotal_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "subTotal" l_value
    pure JV.null


def m_setShippingCost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "shippingCost" l_value
    pure JV.null


def m_setTaxes_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "taxes" l_value
    pure JV.null


def m_setTotal_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "total" l_value
    pure JV.null


def m_getUserName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userName")


def m_getShippingAddress_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "shippingAddress")


def m_getBillingAddress_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "billingAddress")


def m_getPaymentInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "payment")


def m_getShipDate_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "shipDate")


def m_getOrderDate_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "orderDate")


def m_getTransDate_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "transDate")


def m_getCancelDate_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "cancelDate")


def m_getStatus_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "status")


def m_getSubTotal_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "subTotal")


def m_getShippingCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "shippingCost")


def m_getTaxes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "taxes")


def m_getTotal_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "total")


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), (<- JR.getField this "userName")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "ORDERDATE"), (<- JR.getField this "orderDate")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "SHIPPEDDATE"), (<- JR.getField this "shipDate")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "TRANSDATE"), (<- JR.getField this "transDate")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "CANCELDATE"), (<- JR.getField this "cancelDate")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "ORDERDATEFORMATTED"), (<- JR.call (<- JR.new "Date" #[(<- JR.call (<- JR.new "Long" #[(<- JR.getField this "orderDate")]) "longValue_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "SHIPPEDDATEFORMATTED"), (<- JR.call (<- JR.new "Date" #[(<- JR.call (<- JR.new "Long" #[(<- JR.getField this "shipDate")]) "longValue_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "TRANSDATEFORMATTED"), (<- JR.call (<- JR.new "Date" #[(<- JR.call (<- JR.new "Long" #[(<- JR.getField this "transDate")]) "longValue_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "CANCELDATEFORMATTED"), (<- JR.call (<- JR.new "Date" #[(<- JR.call (<- JR.new "Long" #[(<- JR.getField this "cancelDate")]) "longValue_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "STATUS"), (<- JR.getField this "status")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "SUBTOTAL"), (<- JR.call (<- JR.getField this "subTotal") "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "TOTAL"), (<- JR.call (<- JR.getField this "total") "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "SHIPPINGCOST"), (<- JR.call (<- JR.getField this "shippingCost") "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "TAX"), (<- JR.call (<- JR.getField this "taxes") "toString_0" #[])])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call this "toHashMap_0" #[])
    let mut l_keySet : JV := (<- JR.call l_hashMap "keySet_0" #[])
    let mut l_keyArray : JV := (<- JR.call l_keySet "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "OrderHistoryData" "ORDERHISTORY")])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callSuper "Order" this "toXmlNode_1" #[l_document])])
    let mut l_billingAddressNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "BillingAddressData" "BILLINGADDRESS")])
    let _ := (<- JR.call l_billingAddressNode "appendChild_1" #[(<- JR.call (<- JR.getField this "billingAddress") "toXmlNode_1" #[l_document])])
    let mut l_shippingAddressNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "ShippingAddressData" "SHIPPINGADDRESS")])
    let _ := (<- JR.call l_shippingAddressNode "appendChild_1" #[(<- JR.call (<- JR.getField this "shippingAddress") "toXmlNode_1" #[l_document])])
    let _ := (<- JR.call l_node "appendChild_1" #[l_billingAddressNode])
    let _ := (<- JR.call l_node "appendChild_1" #[l_shippingAddressNode])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call (<- JR.getField this "payment") "toXmlNode_1" #[l_document])])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_name : JV := (<- JR.aget l_keyArray l_i)
            let mut l_value : JV := (<- JR.call l_hashMap "get_1" #[l_name])
            l_value := (<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "getNonNull_1" #[l_value])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, l_name, l_value])])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_node


def m_getPaymentMethod_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "Order" this "getPaymentMethod_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basketInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Order" this #[l_basketInterface]
    let _ <- jfields this
    pure this


def jinit_2_BasketInterface_OrderHistory (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basketInterface : JV := (JR.arg jargs 0)
    let mut l_orderHistory : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Order" this #[(<- JR.call l_orderHistory "getStoreName_0" #[]), l_basketInterface, (<- JR.call l_orderHistory "getId_0" #[]), (<- JR.call l_orderHistory "getShippingMethod_0" #[]), (<- JR.call l_orderHistory "getSpecial_0" #[]), (<- JR.call l_orderHistory "getPaymentMethod_0" #[])]
    let _ <- jfields this
    JR.setField this "userName" (<- JR.call l_orderHistory "getUserName_0" #[])
    JR.setField this "shippingAddress" (<- JR.call l_orderHistory "getShippingAddress_0" #[])
    JR.setField this "billingAddress" (<- JR.call l_orderHistory "getBillingAddress_0" #[])
    JR.setField this "payment" (<- JR.call l_orderHistory "getPaymentInfo_0" #[])
    JR.setField this "shipDate" (<- JR.call l_orderHistory "getShipDate_0" #[])
    JR.setField this "orderDate" (<- JR.call l_orderHistory "getOrderDate_0" #[])
    JR.setField this "transDate" (<- JR.call l_orderHistory "getTransDate_0" #[])
    JR.setField this "cancelDate" (<- JR.call l_orderHistory "getCancelDate_0" #[])
    JR.setField this "status" (<- JR.call l_orderHistory "getStatus_0" #[])
    JR.setField this "subTotal" (<- JR.call l_orderHistory "getSubTotal_0" #[])
    JR.setField this "shippingCost" (<- JR.call l_orderHistory "getShippingCost_0" #[])
    JR.setField this "taxes" (<- JR.call l_orderHistory "getTaxes_0" #[])
    JR.setField this "total" (<- JR.call l_orderHistory "getTotal_0" #[])
    let _ := (<- JR.callSuper "Order" this "setUserComments_1" #[(<- JR.call l_orderHistory "getUserComments_0" #[])])
    let _ := (<- JR.callSuper "Order" this "setUserCancelComments_1" #[(<- JR.call l_orderHistory "getUserCancelComments_0" #[])])
    let _ := (<- JR.callSuper "Order" this "setStoreComments_1" #[(<- JR.call l_orderHistory "getStoreComments_0" #[])])
    let _ := (<- JR.callSuper "Order" this "setStoreCancelComments_1" #[(<- JR.call l_orderHistory "getStoreCancelComments_0" #[])])
    pure this


def jinit_2_BasketInterface_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basketInterface : JV := (JR.arg jargs 0)
    let mut l_orderHistoryHashMap : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Order" this #[(<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")]), l_basketInterface, (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "OrderData" "ID")]), (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "ShippingMethodData" "NAME")]), (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "SPECIAL")]), (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "PaymentData" "METHOD")])]
    let _ <- jfields this
    JR.setField this "shippingAddress" (<- JR.new "StreetAddress" #[(<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "ShippingAddressData" "NAME")]), (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "ShippingAddressData" "STREET")]), (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "ShippingAddressData" "CITY")]), (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "ShippingAddressData" "STATE")]), (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "ShippingAddressData" "CODE")]), (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "ShippingAddressData" "COUNTRY")])])
    JR.setField this "billingAddress" (<- JR.new "StreetAddress" #[(<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "BillingAddressData" "NAME")]), (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "BillingAddressData" "STREET")]), (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "BillingAddressData" "CITY")]), (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "BillingAddressData" "STATE")]), (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "BillingAddressData" "CODE")]), (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "BillingAddressData" "COUNTRY")])])
    JR.setField this "payment" (<- JR.new "Payment" #[l_orderHistoryHashMap])
    JR.setField this "userName" (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "UserData" "USERNAME")])
    JR.setField this "orderDate" (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "OrderHistoryData" "ORDERDATE")])
    JR.setField this "shipDate" (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "OrderHistoryData" "SHIPPEDDATE")])
    JR.setField this "transDate" (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "OrderHistoryData" "TRANSDATE")])
    JR.setField this "cancelDate" (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "OrderHistoryData" "CANCELDATE")])
    JR.setField this "status" (<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "OrderHistoryData" "STATUS")])
    JR.setField this "subTotal" (<- JR.new "Money" #[(<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "OrderHistoryData" "SUBTOTAL")])])
    JR.setField this "total" (<- JR.new "Money" #[(<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "OrderHistoryData" "TOTAL")])])
    JR.setField this "shippingCost" (<- JR.new "Money" #[(<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "OrderHistoryData" "SHIPPINGCOST")])])
    JR.setField this "taxes" (<- JR.new "Money" #[(<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "OrderHistoryData" "TAX")])])
    let _ := (<- JR.callSuper "Order" this "setUserComments_1" #[(<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "OrderData" "CUSTOMERCOMMENT")])])
    let _ := (<- JR.callSuper "Order" this "setUserCancelComments_1" #[(<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "OrderData" "CUSTOMERCANCELCOMMENT")])])
    let _ := (<- JR.callSuper "Order" this "setStoreComments_1" #[(<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "OrderData" "STORECOMMENT")])])
    let _ := (<- JR.callSuper "Order" this "setStoreCancelComments_1" #[(<- JR.call l_orderHistoryHashMap "get_1" #[(<- JR.getStatic "OrderData" "STORECANCELCOMMENT")])])
    pure this

initialize JR.registerClass {
    name := "OrderHistory",
    javaName := "org.allbinary.business.user.commerce.inventory.order.OrderHistory",
    super := "Order",
    interfaces := #["OrderHistoryInterface"],
    isInterface := false,
    fields := #[("userName", JV.null), ("shippingAddress", JV.null), ("billingAddress", JV.null), ("payment", JV.null), ("shipDate", JV.null), ("orderDate", JV.null), ("transDate", JV.null), ("cancelDate", JV.null), ("status", JV.null), ("subTotal", JV.null), ("shippingCost", JV.null), ("taxes", JV.null), ("total", JV.null)],
    statics := #[],
    methods := #[
        ("setUserName_1", #["String"], false, m_setUserName_1), 
        ("setDefaultShippingAddress_1", #["StreetAddress"], false, m_setDefaultShippingAddress_1), 
        ("setBillingAddress_1", #["StreetAddress"], false, m_setBillingAddress_1), 
        ("setPaymentInfo_1", #["Payment"], false, m_setPaymentInfo_1), 
        ("setShipDate_1", #["String"], false, m_setShipDate_1), 
        ("setOrderDate_1", #["String"], false, m_setOrderDate_1), 
        ("setTransDate_1", #["String"], false, m_setTransDate_1), 
        ("setCancelDate_1", #["String"], false, m_setCancelDate_1), 
        ("setStatus_1", #["String"], false, m_setStatus_1), 
        ("setSubTotal_1", #["Money"], false, m_setSubTotal_1), 
        ("setShippingCost_1", #["Money"], false, m_setShippingCost_1), 
        ("setTaxes_1", #["Money"], false, m_setTaxes_1), 
        ("setTotal_1", #["Money"], false, m_setTotal_1), 
        ("getUserName_0", #[], false, m_getUserName_0), 
        ("getShippingAddress_0", #[], false, m_getShippingAddress_0), 
        ("getBillingAddress_0", #[], false, m_getBillingAddress_0), 
        ("getPaymentInfo_0", #[], false, m_getPaymentInfo_0), 
        ("getShipDate_0", #[], false, m_getShipDate_0), 
        ("getOrderDate_0", #[], false, m_getOrderDate_0), 
        ("getTransDate_0", #[], false, m_getTransDate_0), 
        ("getCancelDate_0", #[], false, m_getCancelDate_0), 
        ("getStatus_0", #[], false, m_getStatus_0), 
        ("getSubTotal_0", #[], false, m_getSubTotal_0), 
        ("getShippingCost_0", #[], false, m_getShippingCost_0), 
        ("getTaxes_0", #[], false, m_getTaxes_0), 
        ("getTotal_0", #[], false, m_getTotal_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("getPaymentMethod_0", #[], false, m_getPaymentMethod_0), 
        ("jinit_1", #["BasketInterface"], false, jinit_1), 
        ("jinit_2", #["BasketInterface", "OrderHistory"], false, jinit_2_BasketInterface_OrderHistory), 
        ("jinit_2", #["BasketInterface", "HashMap"], false, jinit_2_BasketInterface_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OrderHistory


