-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront.statistics.inventory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontInventoryStatisticsData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "STOREFRONT_INVENTORY_STATISTICS_NAME")
    JR.setField this "NUMBEROFITEMS" (JV.str "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS")
    JR.setField this "TOTALVALUE" (JV.str "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "StoreFrontInventoryStatisticsData" "instance" (<- JR.new "StoreFrontInventoryStatisticsData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "StoreFrontInventoryStatisticsData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StoreFrontInventoryStatisticsData",
    javaName := "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("NUMBEROFITEMS", JV.null), ("TOTALVALUE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontInventoryStatisticsData


