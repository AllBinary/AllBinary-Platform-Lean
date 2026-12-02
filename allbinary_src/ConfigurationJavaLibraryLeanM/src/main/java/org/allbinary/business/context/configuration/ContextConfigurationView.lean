-- Generated Code Do Not Modify
-- package org.allbinary.business.context.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ContextConfigurationView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getContextConfigurationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "contextConfigurationInterface")


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField (<- JR.callStatic "ContextConfigurationData" "getInstance_0" #[]) "NAME")])
    let mut l_emailServerConfigurationView : JV := (<- JR.new "EmailServerConfigurationView" #[(<- JR.call (<- JR.call this "getContextConfigurationInterface_0" #[]) "getEmailServerConfigurationInterface_0" #[])])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_emailServerConfigurationView "toXmlNode_1" #[l_document])])
    return l_node


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_childNodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    JR.setField this "contextConfigurationInterface" (<- JR.new "ContextConfiguration" #[])
    let mut l_emailConfigurationNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "EmailServerConfigurationData" "NAME"), l_childNodeList])
    let mut l_emailServerConfigurationView : JV := (<- JR.new "EmailServerConfigurationView" #[l_emailConfigurationNode])
    let _ := (<- JR.call (<- JR.getField this "contextConfigurationInterface") "setEmailServerConfigurationInterface_1" #[(<- JR.call l_emailServerConfigurationView "getEmailConfigurationInterface_0" #[])])
    pure this


def jinit_1_ContextConfigurationInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_contextConfigurationInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "contextConfigurationInterface" l_contextConfigurationInterface
    pure this

initialize JR.registerClass {
    name := "ContextConfigurationView",
    javaName := "org.allbinary.business.context.configuration.ContextConfigurationView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("contextConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getContextConfigurationInterface_0", #[], false, m_getContextConfigurationInterface_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["ContextConfigurationInterface"], false, jinit_1_ContextConfigurationInterface)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ContextConfigurationView


