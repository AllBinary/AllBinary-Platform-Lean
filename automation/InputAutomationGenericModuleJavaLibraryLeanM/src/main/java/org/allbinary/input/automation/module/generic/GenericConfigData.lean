-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericConfigData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GenericConfigData" "MODULE_RELATIVE_PATH" (<- JR.concat (<- JR.concat (<- JR.getStatic "GenericConfigData" "RELATIVE_PATH") (<- JR.getStatic "GenericConfigData" "CONFIG_PATH")) (JV.str "allbinary/input/automation/module/"))
    JR.setStatic "GenericConfigData" "GAME_MODULE_RELATIVE_PATH" (<- JR.concat (<- JR.getStatic "GenericConfigData" "MODULE_RELATIVE_PATH") (JV.str "game/"))
    JR.setStatic "GenericConfigData" "MMO_GAME_MODULE_RELATIVE_PATH" (<- JR.concat (<- JR.getStatic "GenericConfigData" "GAME_MODULE_RELATIVE_PATH") (JV.str "mmog/"))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericConfigData",
    javaName := "org.allbinary.input.automation.module.generic.GenericConfigData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("RELATIVE_PATH", (JV.str "./")), ("CONFIG_PATH", (JV.str "modules/configs/")), ("MODULE_RELATIVE_PATH", JV.null), ("GAME_MODULE_RELATIVE_PATH", JV.null), ("MMO_GAME_MODULE_RELATIVE_PATH", JV.null), ("FREE_MMO_GAME_MODULE_RELATIVE_PATH", (JV.str "free/"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericConfigData


