-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.item
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Item

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_itemHashMap : JV := (JR.arg jargs 0)
    JR.setField this "group" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getStatic "ShippingMethodData" "GROUP")])
    JR.setField this "tax" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getStatic "OrderHistoryData" "TAX")])
    JR.setField this "shippingType" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getStatic "ShippingMethodData" "NAME")])
    JR.setField this "shippingCost" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getStatic "ShippingMethodData" "COST")])
    JR.setField this "shippedDate" (<- JR.call l_itemHashMap "get_1" #[(<- JR.getStatic "OrderHistoryData" "SHIPPEDDATE")])
    let _ := (<- JR.call l_itemHashMap "put_2" #[(<- JR.getStatic "StreetAddressData" "NAME"), (<- JR.call l_itemHashMap "get_1" #[(<- JR.getStatic "ShippingAddressData" "NAME")])])
    let _ := (<- JR.call l_itemHashMap "put_2" #[(<- JR.getStatic "StreetAddressData" "STREET"), (<- JR.call l_itemHashMap "get_1" #[(<- JR.getStatic "ShippingAddressData" "STREET")])])
    let _ := (<- JR.call l_itemHashMap "put_2" #[(<- JR.getStatic "StreetAddressData" "CITY"), (<- JR.call l_itemHashMap "get_1" #[(<- JR.getStatic "ShippingAddressData" "CITY")])])
    let _ := (<- JR.call l_itemHashMap "put_2" #[(<- JR.getStatic "StreetAddressData" "STATE"), (<- JR.call l_itemHashMap "get_1" #[(<- JR.getStatic "ShippingAddressData" "STATE")])])
    let _ := (<- JR.call l_itemHashMap "put_2" #[(<- JR.getStatic "StreetAddressData" "CODE"), (<- JR.call l_itemHashMap "get_1" #[(<- JR.getStatic "ShippingAddressData" "CODE")])])
    let _ := (<- JR.call l_itemHashMap "put_2" #[(<- JR.getStatic "StreetAddressData" "COUNTRY"), (<- JR.call l_itemHashMap "get_1" #[(<- JR.getStatic "ShippingAddressData" "COUNTRY")])])
    JR.setField this "shippingAddress" (<- JR.new "StreetAddress" #[l_itemHashMap])
    pure JV.null


def m_setGroup_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "group" l_value
    pure JV.null


def m_setTax_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "tax" l_value
    pure JV.null


def m_setShippingType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "shippingType" l_value
    pure JV.null


def m_setShippingCost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "shippingCost" l_value
    pure JV.null


def m_setShippingAddress_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "shippingAddress" l_value
    pure JV.null


def m_setSpecial_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "special" l_value
    pure JV.null


def m_getGroup_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "group")


def m_getTax_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "tax")


def m_getShippingType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "shippingType")


def m_getShippingCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "shippingCost")


def m_getShippingAddress_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "shippingAddress")


def m_getSpecial_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "special")


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.callSuper "BasicItem" this "toHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "ShippingMethodData" "GROUP"), (<- JR.getField this "group")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "TAX"), (<- JR.getField this "tax")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "ShippingMethodData" "NAME"), (<- JR.getField this "shippingType")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "ShippingMethodData" "COST"), (<- JR.getField this "shippingCost")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "OrderHistoryData" "SHIPPEDDATE"), (<- JR.getField this "shippedDate")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "SPECIAL"), (<- JR.getField this "special")])
    return l_hashMap


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_itemHashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicItem" this #[l_itemHashMap]
    let _ <- jfields this
    let _ := (<- JR.call this "setData_1" #[l_itemHashMap])
    pure this


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BasicItem" this #[]
    let _ <- jfields this
    let mut l_EMPTY : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "group" l_EMPTY
    JR.setField this "tax" l_EMPTY
    JR.setField this "shippingType" l_EMPTY
    JR.setField this "shippingCost" l_EMPTY
    JR.setField this "shippingAddress" (<- JR.new "StreetAddress" #[])
    pure this

initialize JR.registerClass {
    name := "Item",
    javaName := "org.allbinary.business.user.commerce.inventory.item.Item",
    super := "BasicItem",
    interfaces := #["OrderItemInterface"],
    isInterface := false,
    fields := #[("group", JV.null), ("tax", JV.null), ("shippingType", JV.null), ("shippingCost", JV.null), ("shippedDate", JV.null), ("shippingAddress", JV.null), ("special", JV.null)],
    statics := #[],
    methods := #[
        ("setData_1", #["HashMap"], false, m_setData_1), 
        ("setGroup_1", #["String"], false, m_setGroup_1), 
        ("setTax_1", #["String"], false, m_setTax_1), 
        ("setShippingType_1", #["String"], false, m_setShippingType_1), 
        ("setShippingCost_1", #["String"], false, m_setShippingCost_1), 
        ("setShippingAddress_1", #["StreetAddress"], false, m_setShippingAddress_1), 
        ("setSpecial_1", #["String"], false, m_setSpecial_1), 
        ("getGroup_0", #[], false, m_getGroup_0), 
        ("getTax_0", #[], false, m_getTax_0), 
        ("getShippingType_0", #[], false, m_getShippingType_0), 
        ("getShippingCost_0", #[], false, m_getShippingCost_0), 
        ("getShippingAddress_0", #[], false, m_getShippingAddress_0), 
        ("getSpecial_0", #[], false, m_getSpecial_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("jinit_1", #["HashMap"], false, jinit_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Item


