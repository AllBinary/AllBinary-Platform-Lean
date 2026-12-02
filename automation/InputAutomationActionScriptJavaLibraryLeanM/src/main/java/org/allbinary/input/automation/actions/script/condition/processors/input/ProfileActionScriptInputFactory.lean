-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition.processors.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ProfileActionScriptInputFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let mut l_profileActionScriptInputInterface : JV := JV.null
    if JR.truth (<- JR.ne (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[(<- JR.getStatic "KeyboardActionScriptInputData" "NAME"), (<- JR.call l_node "getChildNodes_0" #[])]) JV.null) then
        l_profileActionScriptInputInterface := (<- JR.new "KeyboardActionScriptInput" #[l_node])
        pure ()
    else
        if JR.truth (<- JR.ne (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[(<- JR.getStatic "MouseActionScriptInputData" "NAME"), (<- JR.call l_node "getChildNodes_0" #[])]) JV.null) then
            l_profileActionScriptInputInterface := (<- JR.new "MouseActionScriptInput" #[l_node])
            pure ()
        else
            throw (<- JR.new "Exception" #[(JV.str "No Such ActionScript Input")])
    return l_profileActionScriptInputInterface


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ProfileActionScriptInputFactory",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_1", #["Node"], true, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ProfileActionScriptInputFactory


