-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront.statistics.orders.history
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontOrdersHistoryStatistics

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getNumberOfOrders_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "numberOfOrdersLong")


def m_getSubTotal_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "subTotalMoney")


def m_getShippingCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "shippingCostMoney")


def m_getTaxes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "taxesMoney")


def m_getTotal_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "totalMoney")


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_storeFrontOrdersHistoryStatisticsData : JV := (<- JR.callStatic "StoreFrontOrdersHistoryStatisticsData" "getInstance_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_storeFrontOrdersHistoryStatisticsData "NUMBEROFORDERS"), (<- JR.call (<- JR.call this "getNumberOfOrders_0" #[]) "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_storeFrontOrdersHistoryStatisticsData "SUBTOTAL"), (<- JR.call (<- JR.call this "getSubTotal_0" #[]) "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_storeFrontOrdersHistoryStatisticsData "SHIPPINGCOST"), (<- JR.call (<- JR.call this "getShippingCost_0" #[]) "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_storeFrontOrdersHistoryStatisticsData "TAXES"), (<- JR.call (<- JR.call this "getTaxes_0" #[]) "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_storeFrontOrdersHistoryStatisticsData "TOTAL"), (<- JR.call (<- JR.call this "getTotal_0" #[]) "toString_0" #[])])
    return l_hashMap


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "subTotalMoney" (<- JR.new "Money" #[])
    JR.setField this "shippingCostMoney" (<- JR.new "Money" #[])
    JR.setField this "taxesMoney" (<- JR.new "Money" #[])
    JR.setField this "totalMoney" (<- JR.new "Money" #[])
    let mut l_orderHistoryEntityInterface : JV := (<- JR.callStatic "OrderHistoryEntityFactory" "getInstance_0" #[])
    let mut l_orderHistoryInterfaceVector : JV := (<- JR.call l_orderHistoryEntityInterface "getStoreOrders_1" #[l_storeFrontInterface])
    let mut l_numberOfOrders : JV := (JR.asJ (JV.long 0))
    let mut l_orderHistoryInterface : JV := JV.null
    let mut l_size : JV := (JR.asI (<- JR.call l_orderHistoryInterfaceVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_orderHistoryInterface := (<- JR.call l_orderHistoryInterfaceVector "get_1" #[l_index])
            l_numberOfOrders := (JR.asJ (<- JR.add l_numberOfOrders (JV.long 1)))
            let _ := (<- JR.call (<- JR.getField this "subTotalMoney") "add_1" #[(<- JR.call l_orderHistoryInterface "getSubTotal_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "shippingCostMoney") "add_1" #[(<- JR.call l_orderHistoryInterface "getShippingCost_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "taxesMoney") "add_1" #[(<- JR.call l_orderHistoryInterface "getTaxes_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "totalMoney") "add_1" #[(<- JR.call l_orderHistoryInterface "getTotal_0" #[])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.setField this "numberOfOrdersLong" (<- JR.new "Long" #[l_numberOfOrders])
    pure this

initialize JR.registerClass {
    name := "StoreFrontOrdersHistoryStatistics",
    javaName := "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatistics",
    super := "Object",
    interfaces := #["StoreFrontOrdersHistoryStatisticsInterface"],
    isInterface := false,
    fields := #[("numberOfOrdersLong", JV.null), ("subTotalMoney", JV.null), ("shippingCostMoney", JV.null), ("taxesMoney", JV.null), ("totalMoney", JV.null)],
    statics := #[],
    methods := #[
        ("getNumberOfOrders_0", #[], false, m_getNumberOfOrders_0), 
        ("getSubTotal_0", #[], false, m_getSubTotal_0), 
        ("getShippingCost_0", #[], false, m_getShippingCost_0), 
        ("getTaxes_0", #[], false, m_getTaxes_0), 
        ("getTotal_0", #[], false, m_getTotal_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("jinit_1", #["StoreFrontInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontOrdersHistoryStatistics


