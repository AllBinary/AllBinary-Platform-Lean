-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.configuration.server
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EmailServerConfigurationView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getEmailConfigurationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "emailServerConfigurationInterface")


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_emailConfigurationMapping : JV := (<- JR.new "EmailServerConfigurationMapping" #[(<- JR.getField this "emailServerConfigurationInterface")])
    let mut l_hashMap : JV := (<- JR.call l_emailConfigurationMapping "toHashMap_0" #[])
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNodeWithValueNodes_3" #[l_document, (<- JR.getStatic "EmailServerConfigurationData" "NAME"), l_hashMap])
    return l_node


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_childNodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    let mut l_server : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_2" #[(<- JR.getStatic "EmailServerConfigurationData" "SERVER"), l_childNodeList])
    let mut l_accountName : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_2" #[(<- JR.getStatic "EmailServerConfigurationData" "ACCOUNT"), l_childNodeList])
    let mut l_password : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_2" #[(<- JR.getStatic "EmailServerConfigurationData" "PASSWORD"), l_childNodeList])
    JR.setField this "emailServerConfigurationInterface" (<- JR.new "EmailServerConfiguration" #[l_accountName, l_password, l_server])
    pure this


def jinit_1_EmailServerConfigurationInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_emailServerConfigurationInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "emailServerConfigurationInterface" l_emailServerConfigurationInterface
    pure this

initialize JR.registerClass {
    name := "EmailServerConfigurationView",
    javaName := "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("emailServerConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getEmailConfigurationInterface_0", #[], false, m_getEmailConfigurationInterface_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["EmailServerConfigurationInterface"], false, jinit_1_EmailServerConfigurationInterface)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_EmailServerConfigurationView


