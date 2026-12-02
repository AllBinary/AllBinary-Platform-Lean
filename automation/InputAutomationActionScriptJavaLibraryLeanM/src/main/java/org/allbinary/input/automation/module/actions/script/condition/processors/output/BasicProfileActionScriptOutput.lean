-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.actions.script.condition.processors.output
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicProfileActionScriptOutput

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "GenericProfileActionScriptOutputData" "NAME")])
    return l_node


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_label : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "BasicProfileActionScriptProcessor" this #[l_label, l_node]
    let _ <- jfields this
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_label : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicProfileActionScriptProcessor" this #[l_label]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicProfileActionScriptOutput",
    javaName := "org.allbinary.input.automation.module.actions.script.condition.processors.output.BasicProfileActionScriptOutput",
    super := "BasicProfileActionScriptProcessor",
    interfaces := #["ProfileActionScriptOutputInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_2", #["String", "Node"], false, jinit_2), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicProfileActionScriptOutput


