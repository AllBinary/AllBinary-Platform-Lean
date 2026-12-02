-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.crypt.file
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CryptFileWriter

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_write_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileAbPath : JV := (JR.arg jargs 0)
    let mut l_document : JV := (JR.arg jargs 1)
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_decryptedExtension : JV := (JR.arg jargs 0)
    let mut l_encryptedExtension : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CryptFileWriter",
    javaName := "org.allbinary.logic.control.crypt.file.CryptFileWriter",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("write_2", #["AbPath", "Document"], false, m_write_2), 
        ("jinit_2", #["String", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CryptFileWriter


