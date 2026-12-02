-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.configuration.user.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserEmailEventConfigurationView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_userEmailEventConfigurationMapping : JV := (<- JR.new "UserEmailEventConfigurationMapping" #[(<- JR.call this "getUserEmailEventConfigurationInterface_0" #[])])
    let mut l_hashMap : JV := (<- JR.call l_userEmailEventConfigurationMapping "toHashMap_0" #[])
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "UserEmailEventConfigurationData" "NAME"), l_hashMap])
    return l_node


def m_getUserEmailEventConfigurationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userEmailEventConfigurationInterface")


def m_setUserEmailEventConfigurationInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userEmailEventConfigurationInterface : JV := (JR.arg jargs 0)
    JR.setField this "userEmailEventConfigurationInterface" l_userEmailEventConfigurationInterface
    pure JV.null


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_childNodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_name : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_2" #[(<- JR.getStatic "UserEmailEventConfigurationData" "NAME"), l_childNodeList])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "UserEmailEventConfigurationData" "NAME"), l_name])
    let mut l_eventListenerClassPath : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_2" #[(<- JR.getStatic "UserEmailEventConfigurationData" "LISTENER_CLASSPATH"), l_childNodeList])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "UserEmailEventConfigurationData" "LISTENER_CLASSPATH"), l_eventListenerClassPath])
    let _ := (<- JR.call this "setUserEmailEventConfigurationInterface_1" #[(<- JR.new "UserEmailEventConfiguration" #[l_hashMap])])
    pure this


def jinit_1_UserEmailEventConfigurationInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userEmailEventConfigurationInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setUserEmailEventConfigurationInterface_1" #[l_userEmailEventConfigurationInterface])
    pure this

initialize JR.registerClass {
    name := "UserEmailEventConfigurationView",
    javaName := "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("userEmailEventConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("getUserEmailEventConfigurationInterface_0", #[], false, m_getUserEmailEventConfigurationInterface_0), 
        ("setUserEmailEventConfigurationInterface_1", #["UserEmailEventConfigurationInterface"], false, m_setUserEmailEventConfigurationInterface_1), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["UserEmailEventConfigurationInterface"], false, jinit_1_UserEmailEventConfigurationInterface)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserEmailEventConfigurationView


