-- Generated Code Do Not Modify
-- package org.allbinary.business.user.modules.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserConfigurationView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getUserConfigurationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userConfigurationInterface")


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "UserConfigurationData" "NAME")])
    let mut l_userEmailConfigurationView : JV := (<- JR.new "UserEmailConfigurationView" #[(<- JR.call (<- JR.getField this "userConfigurationInterface") "getUserEmailConfigurationInterface_0" #[])])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_userEmailConfigurationView "toXmlNode_1" #[l_document])])
    let mut l_timeCreatedView : JV := (<- JR.new "TimeCreatedView" #[(<- JR.call (<- JR.getField this "userConfigurationInterface") "getTimeCreated_0" #[])])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_timeCreatedView "toXmlNode_1" #[l_document])])
    let mut l_timeLastModifiedView : JV := (<- JR.new "TimeLastModifiedView" #[(<- JR.call (<- JR.getField this "userConfigurationInterface") "getTimeLastModified_0" #[])])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_timeLastModifiedView "toXmlNode_1" #[l_document])])
    return l_node


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "userConfigurationInterface" (<- JR.new "UserConfiguration" #[])
    let mut l_childNodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    let mut l_emailConfigurationNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "UserEmailConfigurationData" "NAME"), l_childNodeList])
    let mut l_userEmailConfigurationView : JV := (<- JR.new "UserEmailConfigurationView" #[l_emailConfigurationNode])
    let mut l_userEmailConfigurationInterface : JV := (<- JR.call l_userEmailConfigurationView "getEmailConfigurationInterface_0" #[])
    let _ := (<- JR.call (<- JR.getField this "userConfigurationInterface") "setUserEmailConfigurationInterface_1" #[l_userEmailConfigurationInterface])
    let mut l_timeCreatedNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED"), l_childNodeList])
    let mut l_timeCreatedView : JV := (<- JR.new "TimeCreatedView" #[l_timeCreatedNode])
    let _ := (<- JR.call (<- JR.getField this "userConfigurationInterface") "setTimeCreated_1" #[(<- JR.call l_timeCreatedView "getTimeCreated_0" #[])])
    let mut l_timeLastModifiedNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED"), l_childNodeList])
    let mut l_timeLastModifiedView : JV := (<- JR.new "TimeLastModifiedView" #[l_timeLastModifiedNode])
    let _ := (<- JR.call (<- JR.getField this "userConfigurationInterface") "setTimeLastModified_1" #[(<- JR.call l_timeLastModifiedView "getTimeLastModified_0" #[])])
    pure this


def jinit_1_UserConfigurationInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userConfigurationInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "userConfigurationInterface" l_userConfigurationInterface
    pure this

initialize JR.registerClass {
    name := "UserConfigurationView",
    javaName := "org.allbinary.business.user.modules.configuration.UserConfigurationView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("userConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getUserConfigurationInterface_0", #[], false, m_getUserConfigurationInterface_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["UserConfigurationInterface"], false, jinit_1_UserConfigurationInterface)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserConfigurationView


