-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ProfileActionScriptConditionFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let mut l_profileActionScriptConditionInterface : JV := JV.null
    if JR.truth (<- JR.ne (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "NAME"), (<- JR.call l_node "getChildNodes_0" #[])]) JV.null) then
        l_profileActionScriptConditionInterface := (<- JR.new "ColorAtActionScriptCondition" #[l_node])
        pure ()
    else
        if JR.truth (<- JR.ne (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[(<- JR.getStatic "TimeIntervalActionScriptConditionData" "NAME"), (<- JR.call l_node "getChildNodes_0" #[])]) JV.null) then
            l_profileActionScriptConditionInterface := (<- JR.new "TimeIntervalActionScriptCondition" #[l_node])
            pure ()
        else
            if JR.truth (<- JR.ne (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[(<- JR.getStatic "AlwaysActionScriptConditionData" "NAME"), (<- JR.call l_node "getChildNodes_0" #[])]) JV.null) then
                l_profileActionScriptConditionInterface := (<- JR.new "AlwaysActionScriptCondition" #[l_node])
                pure ()
    return l_profileActionScriptConditionInterface


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ProfileActionScriptConditionFactory",
    javaName := "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory",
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

end jclass_ProfileActionScriptConditionFactory


