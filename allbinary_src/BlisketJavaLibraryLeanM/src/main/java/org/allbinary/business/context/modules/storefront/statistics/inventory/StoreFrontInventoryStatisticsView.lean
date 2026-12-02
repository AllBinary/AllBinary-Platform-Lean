-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront.statistics.inventory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontInventoryStatisticsView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call (<- JR.getField this "storeFrontInventoryStatisticsInterface") "toHashMap_0" #[])
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "StoreFrontInventoryStatisticsData" "getInstance_0" #[]) "NAME"), l_hashMap])
    return l_node


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontInventoryStatisticsInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "storeFrontInventoryStatisticsInterface" l_storeFrontInventoryStatisticsInterface
    pure this

initialize JR.registerClass {
    name := "StoreFrontInventoryStatisticsView",
    javaName := "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("storeFrontInventoryStatisticsInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["StoreFrontInventoryStatisticsInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontInventoryStatisticsView


