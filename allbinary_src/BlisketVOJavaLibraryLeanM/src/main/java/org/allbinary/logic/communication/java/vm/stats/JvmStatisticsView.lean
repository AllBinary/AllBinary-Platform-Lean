-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.java.vm.stats
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_JvmStatisticsView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.callInherited this "JvmStatisticsView" "toHashMap_0" #[])
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "JvmStatisticsData" "NAME"), l_hashMap])
    return l_node


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JvmStatisticsMapping" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "JvmStatisticsView",
    javaName := "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsView",
    super := "JvmStatisticsMapping",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_JvmStatisticsView


