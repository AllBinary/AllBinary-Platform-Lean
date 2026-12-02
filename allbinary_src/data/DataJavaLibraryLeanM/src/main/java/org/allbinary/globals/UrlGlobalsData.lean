-- Generated Code Do Not Modify
-- package org.allbinary.globals
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UrlGlobalsData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UrlGlobalsData",
    javaName := "org.allbinary.globals.UrlGlobalsData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NAME", (JV.str "URLGLOBALS_NAME")), ("WEBAPPPATH", (JV.str "URLGLOBALS_WEBAPPPATH")), ("TESTINGMODE", (JV.str "URLGLOBALS_TESTINGMODE")), ("TESTINGHTMLPATH", (JV.str "URLGLOBALS_TESTINGHTMLPATH")), ("MAINPATH", (JV.str "URLGLOBALS_MAINPATH"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UrlGlobalsData


