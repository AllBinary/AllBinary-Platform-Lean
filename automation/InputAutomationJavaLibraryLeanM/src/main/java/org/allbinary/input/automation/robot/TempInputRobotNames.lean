-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.robot
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TempInputRobotNames

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TempInputRobotNames",
    javaName := "org.allbinary.input.automation.robot.TempInputRobotNames",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("LOW_NAME", (JV.str "Low Level")), ("SYS_NAME", (JV.str "System Drivers")), ("DX_NAME", (JV.str "DirectX"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TempInputRobotNames


