-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.game
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HitPointGameObjectInterface

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null

initialize JR.registerClass {
    name := "HitPointGameObjectInterface",
    javaName := "org.allbinary.input.automation.module.game.HitPointGameObjectInterface",
    super := "Object",
    interfaces := #["MeteredGameObjectInterface"],
    isInterface := true,
    fields := #[],
    statics := #[],
    methods := #[],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HitPointGameObjectInterface


