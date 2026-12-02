-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UpdateOrderHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "entryId" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ID")])
    JR.setField this "orderId" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderData" "ID")])
    JR.setField this "userName" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "UserData" "USERNAME")])
    JR.setField this "storeName" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    JR.setField this "shipDate" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "SHIPPEDDATE")])
    JR.setField this "orderDate" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "ORDERDATE")])
    JR.setField this "transDate" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "TRANSDATE")])
    JR.setField this "cancelDate" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "CANCELDATE")])
    JR.setField this "status" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "STATUS")])
    JR.setField this "paymentMethod" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "PaymentData" "METHOD")])
    JR.setField this "name" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "PaymentData" "NAME")])
    JR.setField this "type" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "PaymentData" "TYPE")])
    JR.setField this "expiration" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "PaymentData" "EXPIRATION")])
    JR.setField this "number" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "PaymentData" "NUMBER")])
    JR.setField this "encryption" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENCRYPTION")])
    JR.setField this "billingName" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BillingAddressData" "NAME")])
    JR.setField this "billingStreet" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BillingAddressData" "STREET")])
    JR.setField this "billingCity" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BillingAddressData" "CITY")])
    JR.setField this "billingState" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BillingAddressData" "STATE")])
    JR.setField this "billingCode" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BillingAddressData" "CODE")])
    JR.setField this "billingCountry" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BillingAddressData" "COUNTRY")])
    JR.setField this "shippingName" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "ShippingAddressData" "NAME")])
    JR.setField this "shippingStreet" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "ShippingAddressData" "STREET")])
    JR.setField this "shippingCity" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "ShippingAddressData" "CITY")])
    JR.setField this "shippingState" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "ShippingAddressData" "STATE")])
    JR.setField this "shippingCode" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "ShippingAddressData" "CODE")])
    JR.setField this "shippingCountry" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "ShippingAddressData" "COUNTRY")])
    JR.setField this "shippingMethodName" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "ShippingMethodData" "NAME")])
    JR.setField this "subTotal" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "SUBTOTAL")])
    JR.setField this "shippingCost" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "SHIPPINGCOST")])
    JR.setField this "tax" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "TAX")])
    JR.setField this "total" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "TOTAL")])
    JR.setField this "special" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "SPECIAL")])
    JR.setField this "userComment" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderData" "CUSTOMERCOMMENT")])
    JR.setField this "userCancelComment" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderData" "CUSTOMERCANCELCOMMENT")])
    JR.setField this "storeComment" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderData" "STORECOMMENT")])
    JR.setField this "storeCancelComment" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderData" "STORECANCELCOMMENT")])
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Successful update")
        let mut l_orderHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let mut l_whereHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ID"), (<- JR.getField this "entryId")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "OrderData" "ID"), (<- JR.getField this "orderId")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), (<- JR.getField this "userName")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "storeName")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "SHIPPEDDATE"), (<- JR.getField this "shipDate")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "ORDERDATE"), (<- JR.getField this "orderDate")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "TRANSDATE"), (<- JR.getField this "transDate")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "CANCELDATE"), (<- JR.getField this "cancelDate")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "STATUS"), (<- JR.getField this "status")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "PaymentData" "METHOD"), (<- JR.getField this "paymentMethod")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "PaymentData" "NAME"), (<- JR.getField this "name")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "PaymentData" "TYPE"), (<- JR.getField this "type")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "PaymentData" "EXPIRATION"), (<- JR.getField this "expiration")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "BillingAddressData" "NAME"), (<- JR.getField this "billingName")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "BillingAddressData" "STREET"), (<- JR.getField this "billingStreet")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "BillingAddressData" "CITY"), (<- JR.getField this "billingCity")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "BillingAddressData" "STATE"), (<- JR.getField this "billingState")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "BillingAddressData" "CODE"), (<- JR.getField this "billingCode")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "BillingAddressData" "COUNTRY"), (<- JR.getField this "billingCountry")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "ShippingAddressData" "NAME"), (<- JR.getField this "shippingName")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "ShippingAddressData" "STREET"), (<- JR.getField this "shippingStreet")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "ShippingAddressData" "CITY"), (<- JR.getField this "shippingCity")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "ShippingAddressData" "STATE"), (<- JR.getField this "shippingState")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "ShippingAddressData" "CODE"), (<- JR.getField this "shippingCode")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "ShippingAddressData" "COUNTRY"), (<- JR.getField this "shippingCountry")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "ShippingMethodData" "NAME"), (<- JR.getField this "shippingMethodName")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "SUBTOTAL"), (<- JR.getField this "subTotal")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "SHIPPINGCOST"), (<- JR.getField this "shippingCost")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "TAX"), (<- JR.getField this "tax")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "TOTAL"), (<- JR.getField this "total")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "SPECIAL"), (<- JR.getField this "special")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "OrderData" "CUSTOMERCOMMENT"), (<- JR.getField this "userComment")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "OrderData" "CUSTOMERCANCELCOMMENT"), (<- JR.getField this "userCancelComment")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "OrderData" "STORECOMMENT"), (<- JR.getField this "storeComment")])
        let _ := (<- JR.call l_orderHashMap "put_2" #[(<- JR.getStatic "OrderData" "STORECANCELCOMMENT"), (<- JR.getField this "storeCancelComment")])
        let _ := (<- JR.call l_whereHashMap "put_2" #[(<- JR.getStatic "OrderData" "ID"), (<- JR.getField this "orderId")])
        let _ := (<- JR.call (<- JR.callStatic "OrderHistoryEntityFactory" "getInstance_0" #[]) "update_2" #[l_whereHashMap, l_orderHashMap])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "update()")])
            pure ()
        return l_success
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to update order table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "UpdateOrderHelper" "commonStrings") "EXCEPTION"), this, (JV.str "update()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TagHelper" this #[]
    let _ <- jfields this
    JR.setField this "request" (<- JR.call l_pageContext "getRequest_0" #[])
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this

initialize JR.registerClass {
    name := "UpdateOrderHelper",
    javaName := "admin.taghelpers.UpdateOrderHelper",
    super := "TagHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("request", JV.null), ("entryId", JV.null), ("orderId", JV.null), ("userName", JV.null), ("storeName", JV.null), ("shipDate", JV.null), ("orderDate", JV.null), ("transDate", JV.null), ("cancelDate", JV.null), ("status", JV.null), ("paymentMethod", JV.null), ("name", JV.null), ("type", JV.null), ("expiration", JV.null), ("number", JV.null), ("encryption", JV.null), ("billingName", JV.null), ("billingStreet", JV.null), ("billingCity", JV.null), ("billingState", JV.null), ("billingCode", JV.null), ("billingCountry", JV.null), ("shippingName", JV.null), ("shippingStreet", JV.null), ("shippingCity", JV.null), ("shippingState", JV.null), ("shippingCode", JV.null), ("shippingCountry", JV.null), ("shippingMethodName", JV.null), ("subTotal", JV.null), ("shippingCost", JV.null), ("tax", JV.null), ("total", JV.null), ("special", JV.null), ("userComment", JV.null), ("userCancelComment", JV.null), ("storeComment", JV.null), ("storeCancelComment", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("update_0", #[], false, m_update_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UpdateOrderHelper


