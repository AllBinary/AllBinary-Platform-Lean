-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition.processors
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicProfileActionScriptProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_actionEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "ProfileActionScriptItem" this "actionPerformed_1" #[l_actionEvent])
    if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_actionEvent "getActionCommand_0" #[]) "compareTo_1" #[(<- JR.getInherited this "BasicProfileActionScriptProcessor" "DELETE")]) (JV.int 0)) then
        if JR.truth (<- JR.instanceOf (<- JR.callInherited this "BasicProfileActionScriptProcessor" "getParent_0" #[]) "ProfileActionScriptConditionInterface") then
            let mut l_profileActionScriptConditionInterface : JV := (<- JR.callInherited this "BasicProfileActionScriptProcessor" "getParent_0" #[])
            let _ := (<- JR.call l_profileActionScriptConditionInterface "removeProcessor_1" #[this])
            let _ := (<- JR.call (<- JR.call (<- JR.callStatic "JTreeInterfaceFactory" "getInstance_0" #[]) "getJTreeInterface_0" #[]) "updateJTree_0" #[])
            pure ()
        pure ()
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "GenericProfileActionScriptProcessorData" "NAME")])
    return l_node


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_label : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "ProfileActionScriptItem" this #[l_label, l_node]
    let _ <- jfields this
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_label : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "ProfileActionScriptItem" this #[l_label]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicProfileActionScriptProcessor",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessor",
    super := "ProfileActionScriptItem",
    interfaces := #["ProfileActionScriptProcessorInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("actionPerformed_1", #["ActionEvent"], false, m_actionPerformed_1), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_2", #["String", "Node"], false, jinit_2), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicProfileActionScriptProcessor


