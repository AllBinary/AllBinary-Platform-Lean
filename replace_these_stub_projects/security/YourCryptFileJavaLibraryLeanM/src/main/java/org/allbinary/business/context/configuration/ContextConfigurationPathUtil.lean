-- Generated Code Do Not Modify
-- package org.allbinary.business.context.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ContextConfigurationPathUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getAbFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_contextName : JV := (JR.arg jargs 0)
    return JV.null


def m_getAbPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_contextName : JV := (JR.arg jargs 0)
    return JV.null


def m_getPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getFileName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_contextName : JV := (JR.arg jargs 0)
    return JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ContextConfigurationPathUtil",
    javaName := "org.allbinary.business.context.configuration.ContextConfigurationPathUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getAbFile_1", #["String"], true, m_getAbFile_1), 
        ("getAbPath_1", #["String"], true, m_getAbPath_1), 
        ("getPath_0", #[], true, m_getPath_0), 
        ("getFileName_1", #["String"], true, m_getFileName_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ContextConfigurationPathUtil


