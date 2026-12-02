-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront.statistics.orders.history
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontOrdersHistoryStatisticsData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME")
    JR.setField this "NUMBEROFORDERS" (JV.str "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS")
    JR.setField this "SUBTOTAL" (JV.str "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL")
    JR.setField this "SHIPPINGCOST" (JV.str "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST")
    JR.setField this "TAXES" (JV.str "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES")
    JR.setField this "TOTAL" (JV.str "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "StoreFrontOrdersHistoryStatisticsData" "instance" (<- JR.new "StoreFrontOrdersHistoryStatisticsData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "StoreFrontOrdersHistoryStatisticsData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StoreFrontOrdersHistoryStatisticsData",
    javaName := "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("NUMBEROFORDERS", JV.null), ("SUBTOTAL", JV.null), ("SHIPPINGCOST", JV.null), ("TAXES", JV.null), ("TOTAL", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontOrdersHistoryStatisticsData


