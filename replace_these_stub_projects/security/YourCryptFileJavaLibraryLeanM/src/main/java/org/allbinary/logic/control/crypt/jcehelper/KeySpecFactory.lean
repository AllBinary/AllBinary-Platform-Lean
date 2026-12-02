-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.crypt.jcehelper
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_KeySpecFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_algorithm : JV := (JR.arg jargs 0)
    let mut l_keyData : JV := (JR.arg jargs 1)
    return JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "KeySpecFactory",
    javaName := "org.allbinary.logic.control.crypt.jcehelper.KeySpecFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("DES", (JV.str "DES")), ("DESEDE", (JV.str "DESede"))],
    methods := #[
        ("getInstance_2", #["String", "byteArr"], true, m_getInstance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_KeySpecFactory


