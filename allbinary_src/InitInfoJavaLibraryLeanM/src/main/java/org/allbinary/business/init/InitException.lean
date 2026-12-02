-- Generated Code Do Not Modify
-- package org.allbinary.business.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InitException

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Exception" this #[]
    let _ <- jfields this
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_msg : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Exception" this #[l_msg]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InitException",
    javaName := "org.allbinary.business.init.InitException",
    super := "Exception",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InitException


