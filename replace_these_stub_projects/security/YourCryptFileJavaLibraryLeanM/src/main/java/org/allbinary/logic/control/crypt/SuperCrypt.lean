-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.crypt
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SuperCrypt

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_encrypt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return JV.null


def m_decrypt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.asI (JR.arg jargs 0))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SuperCrypt",
    javaName := "org.allbinary.logic.control.crypt.SuperCrypt",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("KEYMAX", (JR.asI (JV.int 0)))],
    methods := #[
        ("encrypt_1", #["String"], false, m_encrypt_1), 
        ("decrypt_1", #["String"], false, m_decrypt_1), 
        ("jinit_1", #["int"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SuperCrypt


