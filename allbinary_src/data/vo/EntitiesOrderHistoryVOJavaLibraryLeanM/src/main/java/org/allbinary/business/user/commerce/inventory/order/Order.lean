-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.order
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Order

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isIdValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call this "getId_0" #[]) JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.call this "getId_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.call this "getId_0" #[]) "length_0" #[]) (<- JR.getStatic "OrderHistoryData" "MAXIDLEN")))) (do pure (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[(<- JR.call this "getId_0" #[])])))) then
        return (JV.bool false)
    return (JV.bool true)


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_getIdValidationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_EMPTY_STRING : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call this "getId_0" #[]) JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.call this "getId_0" #[]) "compareTo_1" #[l_EMPTY_STRING]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.call this "getId_0" #[]) "length_0" #[]) (<- JR.getStatic "OrderHistoryData" "MAXIDLEN")))) (do pure (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[(<- JR.call this "getId_0" #[])])))) then
        return (<- JR.concat (<- JR.concat (JV.str "Please enter a valid order Id < ") (<- JR.getStatic "OrderHistoryData" "MAXIDLEN")) (JV.str " digits in length.<br>"))
    return l_EMPTY_STRING


def m_setShippingMethod_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_shippingType : JV := (JR.arg jargs 0)
    JR.setField this "shippingType" l_shippingType
    pure JV.null


def m_setPaymentMethod_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "paymentMethod" l_value
    pure JV.null


def m_setSpecial_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_special : JV := (JR.arg jargs 0)
    JR.setField this "special" l_special
    pure JV.null


def m_setId_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "id" l_value
    pure JV.null


def m_setStoreName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "storeName" l_value
    pure JV.null


def m_setUserComments_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "userComment" l_value
    pure JV.null


def m_setUserCancelComments_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "userCancelComment" l_value
    pure JV.null


def m_setStoreComments_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "storeComment" l_value
    pure JV.null


def m_setStoreCancelComments_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "storeCancelComment" l_value
    pure JV.null


def m_getBasket_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "basket")


def m_getShippingMethod_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "shippingType")


def m_getPaymentMethod_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "paymentMethod")


def m_getSpecial_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "special")


def m_getId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "id")


def m_getStoreName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "storeName")


def m_getUserComments_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userComment")


def m_getUserCancelComments_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userCancelComment")


def m_getStoreComments_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "storeComment")


def m_getStoreCancelComments_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "storeCancelComment")


def m_reviewOrder_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentMethod : JV := (JR.arg jargs 0)
    return (JV.str "Create your own Order.reviewOrder")


def m_viewOrder_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentMethod : JV := (JR.arg jargs 0)
    return (JV.str "Create your own Order.viewOrder")


def m_emailOrder_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_paymentMethod : JV := (JR.arg jargs 1)
    let mut l_storeFrontInterface : JV := (JR.arg jargs 2)
    return (JV.str "Create your own Order.emailOrder")


def m_toHashMapOrder_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "PaymentData" "METHOD"), (<- JR.getField this "paymentMethod")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "ShippingMethodData" "NAME"), (<- JR.getField this "shippingType")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "storeName")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "SPECIAL"), (<- JR.getField this "special")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderData" "ID"), (<- JR.getField this "id")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderData" "CUSTOMERCOMMENT"), (<- JR.getField this "userComment")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderData" "CUSTOMERCANCELCOMMENT"), (<- JR.getField this "userCancelComment")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderData" "STORECOMMENT"), (<- JR.getField this "storeComment")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderData" "STORECANCELCOMMENT"), (<- JR.getField this "storeCancelComment")])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call this "toHashMapOrder_0" #[])
    let mut l_keySet : JV := (<- JR.call l_hashMap "keySet_0" #[])
    let mut l_keyArray : JV := (<- JR.call l_keySet "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "OrderData" "ORDER")])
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


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basket : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "basket" l_basket
    JR.setField this "id" JV.null
    JR.setField this "shippingType" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    pure this


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    let mut l_basket : JV := (JR.arg jargs 1)
    let mut l_id : JV := (JR.arg jargs 2)
    let mut l_shippingType : JV := (JR.arg jargs 3)
    let mut l_special : JV := (JR.arg jargs 4)
    let mut l_paymentMethod : JV := (JR.arg jargs 5)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "storeName" l_storeName
    JR.setField this "basket" l_basket
    JR.setField this "id" l_id
    JR.setField this "shippingType" l_shippingType
    JR.setField this "special" l_special
    JR.setField this "paymentMethod" l_paymentMethod
    pure this

initialize JR.registerClass {
    name := "Order",
    javaName := "org.allbinary.business.user.commerce.inventory.order.Order",
    super := "Object",
    interfaces := #["OrderInterface", "Serializable"],
    isInterface := false,
    fields := #[("basket", JV.null), ("paymentMethod", JV.null), ("shippingType", JV.null), ("storeName", JV.null), ("special", JV.null), ("id", JV.null), ("userComment", JV.null), ("userCancelComment", JV.null), ("storeComment", JV.null), ("storeCancelComment", JV.null)],
    statics := #[],
    methods := #[
        ("isIdValid_0", #[], false, m_isIdValid_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("getIdValidationInfo_0", #[], false, m_getIdValidationInfo_0), 
        ("setShippingMethod_1", #["String"], false, m_setShippingMethod_1), 
        ("setPaymentMethod_1", #["String"], false, m_setPaymentMethod_1), 
        ("setSpecial_1", #["String"], false, m_setSpecial_1), 
        ("setId_1", #["String"], false, m_setId_1), 
        ("setStoreName_1", #["String"], false, m_setStoreName_1), 
        ("setUserComments_1", #["String"], false, m_setUserComments_1), 
        ("setUserCancelComments_1", #["String"], false, m_setUserCancelComments_1), 
        ("setStoreComments_1", #["String"], false, m_setStoreComments_1), 
        ("setStoreCancelComments_1", #["String"], false, m_setStoreCancelComments_1), 
        ("getBasket_0", #[], false, m_getBasket_0), 
        ("getShippingMethod_0", #[], false, m_getShippingMethod_0), 
        ("getPaymentMethod_0", #[], false, m_getPaymentMethod_0), 
        ("getSpecial_0", #[], false, m_getSpecial_0), 
        ("getId_0", #[], false, m_getId_0), 
        ("getStoreName_0", #[], false, m_getStoreName_0), 
        ("getUserComments_0", #[], false, m_getUserComments_0), 
        ("getUserCancelComments_0", #[], false, m_getUserCancelComments_0), 
        ("getStoreComments_0", #[], false, m_getStoreComments_0), 
        ("getStoreCancelComments_0", #[], false, m_getStoreCancelComments_0), 
        ("reviewOrder_1", #["String"], false, m_reviewOrder_1), 
        ("viewOrder_1", #["String"], false, m_viewOrder_1), 
        ("emailOrder_3", #["String", "String", "StoreFrontInterface"], false, m_emailOrder_3), 
        ("toHashMapOrder_0", #[], false, m_toHashMapOrder_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["BasketInterface"], false, jinit_1), 
        ("jinit_6", #["String", "BasketInterface", "String", "String", "String", "String"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Order


