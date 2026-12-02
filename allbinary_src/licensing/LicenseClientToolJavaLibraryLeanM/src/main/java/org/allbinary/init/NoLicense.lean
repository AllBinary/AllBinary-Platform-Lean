-- Generated Code Do Not Modify
-- package org.allbinary.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NoLicense

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_classLoader : JV := (JR.arg jargs 0)
    let mut l_pathString : JV := (JR.arg jargs 1)
    let _ := (<- JR.callStatic "Globals" "init_2" #[l_classLoader, l_pathString])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NoLicense",
    javaName := "org.allbinary.init.NoLicense",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("init_2", #["ClassLoader", "String"], true, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NoLicense


