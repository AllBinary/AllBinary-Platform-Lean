-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.log
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LogData

def jfields (this : JV) : JM JV := do
    JR.setField this "MAX" (JR.asJ (JV.long 5000000))
    JR.setField this "extension" (JV.str "log")
    JR.setField this "backupFileExt" (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP") (JV.str "bak")) (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")) (JV.str "txt"))
    JR.setField this "ALLBINARY" (JV.str "allbinary")
    JR.setField this "NAME" (JV.str "LOG_NAME")
    JR.setField this "DESCRIPTION" (JV.str "LOG_DESCRIPTION")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LogData",
    javaName := "org.allbinary.logic.communication.log.LogData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("MAX", (JV.long 0)), ("extension", JV.null), ("backupFileExt", JV.null), ("ALLBINARY", JV.null), ("NAME", JV.null), ("DESCRIPTION", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LogData


