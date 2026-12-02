-- Generated Code Do Not Modify
-- package org.allbinary.business.context.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ContextConfigurationData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "CONTEXT_CONFIGURATION_NAME")
    JR.setField this "UNCRYPTED_EXTENSION" (<- JR.getField (<- JR.callStatic "CommonDataFileStrings" "getInstance_0" #[]) "UNCRYPTED_EXTENSION")
    JR.setField this "ENCRYPTED_EXTENSION" (<- JR.getField (<- JR.callStatic "CommonDataFileStrings" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ContextConfigurationData" "instance" (<- JR.new "ContextConfigurationData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ContextConfigurationData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ContextConfigurationData",
    javaName := "org.allbinary.business.context.configuration.ContextConfigurationData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("UNCRYPTED_EXTENSION", JV.null), ("ENCRYPTED_EXTENSION", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ContextConfigurationData


