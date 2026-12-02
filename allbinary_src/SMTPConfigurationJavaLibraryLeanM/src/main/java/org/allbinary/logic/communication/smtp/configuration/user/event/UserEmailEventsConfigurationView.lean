-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.configuration.user.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserEmailEventsConfigurationView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getUserEmailEventsConfigurationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userEmailEventsConfigurationInterface")


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_userEmailConfigurationMapping : JV := (<- JR.new "UserEmailEventsConfigurationMapping" #[(<- JR.getField this "userEmailEventsConfigurationInterface")])
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "UserEmailEventsConfigurationData" "NAME")])
    let mut l_emailEventHashMap : JV := (<- JR.call (<- JR.call this "getUserEmailEventsConfigurationInterface_0" #[]) "getEventConfigurationHashMap_0" #[])
    let mut l_set : JV := (<- JR.call l_emailEventHashMap "keySet_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Number Of Email Events Specified in file: ") (<- JR.call l_set "size_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    let mut l_eventNameArray : JV := (<- JR.call l_set "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_eventNameArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_eventName : JV := (<- JR.aget l_eventNameArray l_index)
            let mut l_userEmailEventsConfigurationInterface : JV := (<- JR.call l_emailEventHashMap "get_1" #[l_eventName])
            let mut l_userEmailEventConfigurationView : JV := (<- JR.new "UserEmailEventConfigurationView" #[l_userEmailEventsConfigurationInterface])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_userEmailEventConfigurationView "toXmlNode_1" #[l_document])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_node


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "userEmailEventsConfigurationInterface" (<- JR.new "UserEmailEventsConfiguration" #[])
    let mut l_childNodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    let mut l_emailEventConfigurationNodeVector : JV := (<- JR.callStatic "DomSearchHelper" "getAllNodesNoThrow_2" #[(<- JR.getStatic "UserEmailEventConfigurationData" "NAME"), l_childNodeList])
    let mut l_size : JV := (JR.asI (<- JR.call l_emailEventConfigurationNodeVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_userEmailConfigurationNode : JV := (<- JR.call l_emailEventConfigurationNodeVector "get_1" #[l_index])
            let mut l_userEmailEventConfigurationView : JV := (<- JR.new "UserEmailEventConfigurationView" #[l_userEmailConfigurationNode])
            let _ := (<- JR.call (<- JR.getField this "userEmailEventsConfigurationInterface") "addUserEmailEventConfiguration_1" #[(<- JR.call l_userEmailEventConfigurationView "getUserEmailEventConfigurationInterface_0" #[])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this


def jinit_1_UserEmailEventsConfigurationInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userEmailEventsConfigurationInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "userEmailEventsConfigurationInterface" l_userEmailEventsConfigurationInterface
    pure this

initialize JR.registerClass {
    name := "UserEmailEventsConfigurationView",
    javaName := "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("userEmailEventsConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getUserEmailEventsConfigurationInterface_0", #[], false, m_getUserEmailEventsConfigurationInterface_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["UserEmailEventsConfigurationInterface"], false, jinit_1_UserEmailEventsConfigurationInterface)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserEmailEventsConfigurationView


