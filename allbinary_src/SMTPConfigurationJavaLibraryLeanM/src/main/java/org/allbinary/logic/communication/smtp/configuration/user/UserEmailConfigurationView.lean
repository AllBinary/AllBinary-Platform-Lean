-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.configuration.user
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserEmailConfigurationView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getEmailConfigurationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userEmailConfigurationInterface")


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_emailConfigurationMapping : JV := (<- JR.new "UserEmailConfigurationMapping" #[(<- JR.getField this "userEmailConfigurationInterface")])
    let mut l_hashMap : JV := (<- JR.call l_emailConfigurationMapping "toHashMap_0" #[])
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "UserEmailConfigurationData" "NAME"), l_hashMap])
    let mut l_userEmailConfigurationInterface : JV := (<- JR.call this "getEmailConfigurationInterface_0" #[])
    let mut l_userEmailEventsConfigurationInterface : JV := (<- JR.call l_userEmailConfigurationInterface "getUserEmailEventsConfigurationInterface_0" #[])
    let mut l_userEmailEventsConfigurationView : JV := (<- JR.new "UserEmailEventsConfigurationView" #[l_userEmailEventsConfigurationInterface])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_userEmailEventsConfigurationView "toXmlNode_1" #[l_document])])
    return l_node


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    JR.setField this "userEmailConfigurationInterface" (<- JR.new "UserEmailConfiguration" #[])
    let mut l_childNodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    let mut l_userEmailEventsConfigurationNode : JV := (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[(<- JR.getStatic "UserEmailEventsConfigurationData" "NAME"), l_childNodeList])
    let mut l_userEmailEventsConfigurationView : JV := (<- JR.new "UserEmailEventsConfigurationView" #[l_userEmailEventsConfigurationNode])
    let _ := (<- JR.call (<- JR.getField this "userEmailConfigurationInterface") "setUserEmailEventsConfigurationInterface_1" #[(<- JR.call l_userEmailEventsConfigurationView "getUserEmailEventsConfigurationInterface_0" #[])])
    pure this


def jinit_1_UserEmailConfigurationInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userEmailConfigurationInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "userEmailConfigurationInterface" l_userEmailConfigurationInterface
    pure this

initialize JR.registerClass {
    name := "UserEmailConfigurationView",
    javaName := "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("userEmailConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getEmailConfigurationInterface_0", #[], false, m_getEmailConfigurationInterface_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["UserEmailConfigurationInterface"], false, jinit_1_UserEmailConfigurationInterface)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserEmailConfigurationView


