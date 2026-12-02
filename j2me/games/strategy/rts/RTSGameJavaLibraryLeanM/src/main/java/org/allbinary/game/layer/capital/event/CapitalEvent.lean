-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.capital.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CapitalEvent

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "CapitalEvent: Value: \n")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call this "getValue_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_getValue_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "value"))


def m_setValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "value" (JR.asI l_value)
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AllBinaryEventObject" this #[l_anyType]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CapitalEvent",
    javaName := "org.allbinary.game.layer.capital.event.CapitalEvent",
    super := "AllBinaryEventObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("value", (JV.int 0))],
    statics := #[],
    methods := #[
        ("toString_0", #[], false, m_toString_0), 
        ("getValue_0", #[], false, m_getValue_0), 
        ("setValue_1", #["int"], false, m_setValue_1), 
        ("jinit_1", #["Any"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CapitalEvent


