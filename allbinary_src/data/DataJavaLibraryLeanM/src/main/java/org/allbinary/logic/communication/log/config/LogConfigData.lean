-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.log.config
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LogConfigData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "LOG_CONFIG_NAME")
    JR.setField this "DESCRIPTION" (JV.str "LOG_CONFIG_DESCRIPTION")
    JR.setField this "FILE" (JV.str "LOG_CONFIG_FILE")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LogConfigData" "instance" (<- JR.new "LogConfigData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "LogConfigData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LogConfigData",
    javaName := "org.allbinary.logic.communication.log.config.LogConfigData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("DESCRIPTION", JV.null), ("FILE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LogConfigData


