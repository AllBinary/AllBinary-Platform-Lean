-- Generated Code Do Not Modify
-- package org.allbinary.business.time.modified
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TimeLastModified

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_time : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Time" this #[(<- JR.callStatic "Long" "parseLong_1" #[l_time])]
    let _ <- jfields this
    pure this


def jinit_1_long (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_time : JV := (JR.asJ (JR.arg jargs 0))
    let _ <- JR.superInit "Time" this #[l_time]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TimeLastModified",
    javaName := "org.allbinary.business.time.modified.TimeLastModified",
    super := "Time",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_1", #["String"], false, jinit_1_String), 
        ("jinit_1", #["long"], false, jinit_1_long)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TimeLastModified


