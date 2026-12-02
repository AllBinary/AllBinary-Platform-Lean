-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition.processors.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_KeyCharDefaultComboBoxModelFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_defaultComboBoxModel : JV := (<- JR.new "DefaultComboBoxModel" #[])
    let mut l_keyArray : JV := (<- JR.callStatic "KeySingletonFactory" "getArray_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_keyArray))) then break
            let mut l_nextKey : JV := (<- JR.aget l_keyArray l_index)
            let mut l_keyStroke : JV := (<- JR.callStatic "KeyStroke" "getKeyStroke_2" #[(<- JR.call l_nextKey "intValue_0" #[]), (JV.int 0)])
            let mut l_keyChar : JV := (JR.asC (<- JR.callStatic "KeyStrokeMap" "getChar_1" #[l_keyStroke]))
            let _ := (<- JR.call l_defaultComboBoxModel "addElement_1" #[(<- JR.callStatic "Character" "toString_1" #[l_keyChar])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_defaultComboBoxModel


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "KeyCharDefaultComboBoxModelFactory",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.KeyCharDefaultComboBoxModelFactory",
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

end jclass_KeyCharDefaultComboBoxModelFactory


