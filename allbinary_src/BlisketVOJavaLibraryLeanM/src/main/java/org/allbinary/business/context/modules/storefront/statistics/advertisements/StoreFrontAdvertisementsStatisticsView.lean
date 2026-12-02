-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront.statistics.advertisements
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontAdvertisementsStatisticsView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call (<- JR.getField this "storeFrontAdvertisementsStatisticsInterface") "toHashMap_0" #[])
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "StoreFrontAdvertisementsStatisticsData" "getInstance_0" #[]) "NAME"), l_hashMap])
    return l_node


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontAdvertisementsStatisticsInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "storeFrontAdvertisementsStatisticsInterface" l_storeFrontAdvertisementsStatisticsInterface
    pure this

initialize JR.registerClass {
    name := "StoreFrontAdvertisementsStatisticsView",
    javaName := "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("storeFrontAdvertisementsStatisticsInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["StoreFrontAdvertisementsStatisticsInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontAdvertisementsStatisticsView


