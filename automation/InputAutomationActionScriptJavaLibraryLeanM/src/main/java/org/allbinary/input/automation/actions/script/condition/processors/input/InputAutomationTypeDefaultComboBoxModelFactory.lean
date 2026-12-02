-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition.processors.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationTypeDefaultComboBoxModelFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_defaultComboBoxModel : JV := (<- JR.new "DefaultComboBoxModel" #[])
    let mut l_set : JV := (<- JR.call (<- JR.call (<- JR.callStatic "InputRobotFactory" "getInstance_0" #[]) "get_0" #[]) "keySet_0" #[])
    let mut l_nameArray : JV := (<- JR.call l_set "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_nameArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call l_defaultComboBoxModel "addElement_1" #[(<- JR.aget l_nameArray l_index)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_defaultComboBoxModel


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationTypeDefaultComboBoxModelFactory",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.InputAutomationTypeDefaultComboBoxModelFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationTypeDefaultComboBoxModelFactory


