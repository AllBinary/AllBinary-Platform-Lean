-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.crypt.file
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CryptFileReader

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileAbPath : JV := (JR.arg jargs 0)
    return JV.null


def m_getInputStream_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileAbPath : JV := (JR.arg jargs 0)
    return JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_decryptedExtension : JV := (JR.arg jargs 0)
    let mut l_encryptedExtension : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CryptFileReader",
    javaName := "org.allbinary.logic.control.crypt.file.CryptFileReader",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("get_1", #["AbPath"], false, m_get_1), 
        ("getInputStream_1", #["AbPath"], false, m_getInputStream_1), 
        ("jinit_2", #["String", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CryptFileReader


