-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.crypt.jcehelper
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbCrypt

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_encrypt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    return JV.null


def m_decrypt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    return JV.null


def m_mutilate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    return JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_algorithm : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbCrypt",
    javaName := "org.allbinary.logic.control.crypt.jcehelper.AbCrypt",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("encrypt_1", #["byteArr"], false, m_encrypt_1), 
        ("decrypt_1", #["byteArr"], false, m_decrypt_1), 
        ("mutilate_1", #["byteArr"], false, m_mutilate_1), 
        ("jinit_2", #["String", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbCrypt


