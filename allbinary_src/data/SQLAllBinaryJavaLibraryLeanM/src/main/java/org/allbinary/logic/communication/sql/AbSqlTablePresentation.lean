-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbSqlTablePresentation

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_databaseConnectionInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AbSqlBasic" this #[l_databaseConnectionInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbSqlTablePresentation",
    javaName := "org.allbinary.logic.communication.sql.AbSqlTablePresentation",
    super := "AbSqlBasic",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_1", #["DbConnectionInfo"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbSqlTablePresentation


