-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront.statistics
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RealTimeStoreFrontStatisticsView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontStatisticsData" "getInstance_0" #[]) "NAME")])
    let mut l_storeFrontAdvertisementsStatisticsInterface : JV := (<- JR.call (<- JR.getField this "storeFrontStatisticsInterface") "getAdvertisements_0" #[])
    let mut l_storeFrontAdvertisementsStatisticsDomNodeInterface : JV := (<- JR.new "StoreFrontAdvertisementsStatisticsView" #[l_storeFrontAdvertisementsStatisticsInterface])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_storeFrontAdvertisementsStatisticsDomNodeInterface "toXmlNode_1" #[l_document])])
    let mut l_storeFrontInventoryStatisticsInterface : JV := (<- JR.call (<- JR.getField this "storeFrontStatisticsInterface") "getInventory_0" #[])
    let mut l_storeFrontInventoryStatisticsDomNodeInterface : JV := (<- JR.new "StoreFrontInventoryStatisticsView" #[l_storeFrontInventoryStatisticsInterface])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_storeFrontInventoryStatisticsDomNodeInterface "toXmlNode_1" #[l_document])])
    let mut l_storeFrontOrdersHistoryStatisticsInterface : JV := (<- JR.call (<- JR.getField this "storeFrontStatisticsInterface") "getOrders_0" #[])
    let mut l_storeFrontOrdersHistoryStatisticsDomNodeInterface : JV := (<- JR.new "StoreFrontOrdersHistoryStatisticsView" #[l_storeFrontOrdersHistoryStatisticsInterface])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_storeFrontOrdersHistoryStatisticsDomNodeInterface "toXmlNode_1" #[l_document])])
    if JR.truth (<- JR.eq (<- JR.getField this "userRole") (<- JR.getField (<- JR.callStatic "UserRoleFactory" "getInstance_0" #[]) "ADMINISTRATOR")) then
        let mut l_storeFrontUsersStatisticsInterface : JV := (<- JR.call (<- JR.getField this "storeFrontStatisticsInterface") "getUsers_0" #[])
        let mut l_storeFrontUsersStatisticsDomNodeInterface : JV := (<- JR.new "StoreFrontUsersStatisticsView" #[l_storeFrontUsersStatisticsInterface])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_storeFrontUsersStatisticsDomNodeInterface "toXmlNode_1" #[l_document])])
        pure ()
    return l_node


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontStatisticsInterface : JV := (JR.arg jargs 0)
    let mut l_userRole : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "storeFrontStatisticsInterface" l_storeFrontStatisticsInterface
    JR.setField this "userRole" l_userRole
    pure this

initialize JR.registerClass {
    name := "RealTimeStoreFrontStatisticsView",
    javaName := "org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatisticsView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("storeFrontStatisticsInterface", JV.null), ("userRole", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_2", #["StoreFrontStatisticsInterface", "UserRole"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RealTimeStoreFrontStatisticsView


