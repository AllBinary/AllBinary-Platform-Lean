-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.log.config
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LogConfigsData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "LOG_CONFIGS_NAME")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LogConfigsData" "instance" (<- JR.new "LogConfigsData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "LogConfigsData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LogConfigsData",
    javaName := "org.allbinary.logic.communication.log.config.LogConfigsData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LogConfigsData


