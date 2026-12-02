-- Generated Code Do Not Modify
-- package org.allbinary.business.init.db
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LogDbInitInfo

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "DbInitInfo" this #[(<- JR.getStatic "LogDbInitInfo" "INITFILE"), (JV.bool true)]
    let _ <- jfields this
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_read : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "DbInitInfo" this #[(<- JR.getStatic "LogDbInitInfo" "INITFILE"), l_read]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LogDbInitInfo",
    javaName := "org.allbinary.business.init.db.LogDbInitInfo",
    super := "DbInitInfo",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("INITFILE", (JV.str "logdbinitdata.dat"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["boolean"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LogDbInitInfo


