-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront.statistics.users
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontUsersStatisticsView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call (<- JR.getField this "storeFrontUsersStatisticsInterface") "toHashMap_0" #[])
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "StoreFrontUsersStatisticsData" "getInstance_0" #[]) "NAME"), l_hashMap])
    return l_node


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontUsersStatisticsInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "storeFrontUsersStatisticsInterface" l_storeFrontUsersStatisticsInterface
    pure this

initialize JR.registerClass {
    name := "StoreFrontUsersStatisticsView",
    javaName := "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("storeFrontUsersStatisticsInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["StoreFrontUsersStatisticsInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontUsersStatisticsView


