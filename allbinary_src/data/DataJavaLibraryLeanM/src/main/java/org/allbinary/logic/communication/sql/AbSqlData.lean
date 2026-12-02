-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbSqlData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbSqlData",
    javaName := "org.allbinary.logic.communication.sql.AbSqlData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("ANYSINGLECHARACTERMATCH", (JV.str "_")), ("ANYMULTICHARACTERMATCH", (JV.str "%")), ("MAXNUM", (JR.asI (JV.int 19))), ("MINSTRING", (JR.asI (JV.int 1))), ("MAXSTRING", (JR.asI (JV.int 255))), ("MAXBLOB", (JR.asI (JV.int 32000)))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbSqlData


