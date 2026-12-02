-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericProfileActionScript

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addCondition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_profileActionScriptNodeInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "addCondition")])
    let _ := (<- JR.call (<- JR.call this "getProfileActionConditionInterfaceVector_0" #[]) "add_1" #[l_profileActionScriptNodeInterface])
    let _ := (<- JR.callInherited this "GenericProfileActionScript" "add_1" #[l_profileActionScriptNodeInterface])
    pure JV.null


def m_removeCondition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_profileActionScriptNodeInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "removeCondition")])
    let _ := (<- JR.call (<- JR.call this "getProfileActionConditionInterfaceVector_0" #[]) "remove_1" #[l_profileActionScriptNodeInterface])
    let _ := (<- JR.callInherited this "GenericProfileActionScript" "remove_1" #[l_profileActionScriptNodeInterface])
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "HashMap: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "toHashMap()")])
    return l_hashMap


def m_getProfileActionConditionInterfaceVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "profileActionConditionInterfaceVector")


def m_setProfileActionConditionInterfaceVector_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_profileActionConditionInterfaceVector : JV := (JR.arg jargs 0)
    JR.setField this "profileActionConditionInterfaceVector" l_profileActionConditionInterfaceVector
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "GenericProfileActionData" "SCRIPT")])
    let mut l_vector : JV := (<- JR.call this "getProfileActionConditionInterfaceVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_profileActionConditionInterface : JV := (<- JR.call l_vector "get_1" #[l_index])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_profileActionConditionInterface "toXmlNode_1" #[l_document])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_node


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActionJPanel : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "DefaultMutableTreeNode" this #[(<- JR.getStatic "GenericProfileActionScript" "NAME")]
    let _ <- jfields this
    JR.setField this "genericProfileActionJPanel" l_genericProfileActionJPanel
    let _ := (<- JR.call this "setProfileActionConditionInterfaceVector_1" #[(<- JR.new "BasicArrayListD" #[])])
    let mut l_actionScriptNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "GenericProfileActionData" "SCRIPT"), (<- JR.call l_node "getChildNodes_0" #[])])
    if JR.truth (<- JR.ne l_actionScriptNode JV.null) then
        let mut l_nodeList : JV := (<- JR.call l_actionScriptNode "getChildNodes_0" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
                let mut l_actionConditionNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
                if JR.truth (<- JR.eq (<- JR.call l_actionConditionNode "getNodeType_0" #[]) (<- JR.getStatic "Node" "ELEMENT_NODE")) then
                    let _ := (<- JR.call this "addCondition_1" #[(<- JR.callStatic "ProfileActionScriptConditionFactory" "getInstance_1" #[l_actionConditionNode])])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    else
        throw (<- JR.new "Exception" #[(JV.str "Profile Action Script Node Null")])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActionJPanel : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "DefaultMutableTreeNode" this #[]
    let _ <- jfields this
    JR.setField this "genericProfileActionJPanel" l_genericProfileActionJPanel
    let _ := (<- JR.call this "setProfileActionConditionInterfaceVector_1" #[(<- JR.new "BasicArrayListD" #[])])
    pure this

initialize JR.registerClass {
    name := "GenericProfileActionScript",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript",
    super := "DefaultMutableTreeNode",
    interfaces := #["ProfileActionScriptNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("genericProfileActionJPanel", JV.null), ("profileActionConditionInterfaceVector", JV.null)],
    statics := #[("NAME", (JV.str "Root"))],
    methods := #[
        ("addCondition_1", #["ProfileActionScriptNodeInterface"], false, m_addCondition_1), 
        ("removeCondition_1", #["ProfileActionScriptNodeInterface"], false, m_removeCondition_1), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("getProfileActionConditionInterfaceVector_0", #[], false, m_getProfileActionConditionInterfaceVector_0), 
        ("setProfileActionConditionInterfaceVector_1", #["BasicArrayList"], false, m_setProfileActionConditionInterfaceVector_1), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_2", #["GenericProfileActionJPanel", "Node"], false, jinit_2), 
        ("jinit_1", #["GenericProfileActionJPanel"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericProfileActionScript


