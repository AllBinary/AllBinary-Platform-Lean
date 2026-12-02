-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront.statistics
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RealTimeStoreFrontStatistics

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getAdvertisements_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "storeFrontAdvertisementsStatisticsInterface")


def m_getUsers_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "storeFrontUsersStatisticsInterface")


def m_getInventory_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "storeFrontInventoryStatisticsInterface")


def m_getOrders_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "storeFrontOrderHistoryStatisticsInterface")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "storeFrontAdvertisementsStatisticsInterface" (<- JR.new "StoreFrontAdvertisementsStatistics" #[l_storeFrontInterface])
    JR.setField this "storeFrontUsersStatisticsInterface" (<- JR.new "StoreFrontUsersStatistics" #[l_storeFrontInterface])
    JR.setField this "storeFrontInventoryStatisticsInterface" (<- JR.new "StoreFrontInventoryStatistics" #[l_storeFrontInterface])
    JR.setField this "storeFrontOrderHistoryStatisticsInterface" (<- JR.new "StoreFrontOrdersHistoryStatistics" #[l_storeFrontInterface])
    pure this

initialize JR.registerClass {
    name := "RealTimeStoreFrontStatistics",
    javaName := "org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatistics",
    super := "Object",
    interfaces := #["StoreFrontStatisticsInterface"],
    isInterface := false,
    fields := #[("storeFrontAdvertisementsStatisticsInterface", JV.null), ("storeFrontUsersStatisticsInterface", JV.null), ("storeFrontInventoryStatisticsInterface", JV.null), ("storeFrontOrderHistoryStatisticsInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getAdvertisements_0", #[], false, m_getAdvertisements_0), 
        ("getUsers_0", #[], false, m_getUsers_0), 
        ("getInventory_0", #[], false, m_getInventory_0), 
        ("getOrders_0", #[], false, m_getOrders_0), 
        ("jinit_1", #["StoreFrontInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RealTimeStoreFrontStatistics


