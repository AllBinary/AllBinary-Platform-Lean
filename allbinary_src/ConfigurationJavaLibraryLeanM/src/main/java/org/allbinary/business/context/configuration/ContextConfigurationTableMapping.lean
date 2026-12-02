-- Generated Code Do Not Modify
-- package org.allbinary.business.context.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ContextConfigurationTableMapping

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    return l_hashMap


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.callStatic "ContextConfigurationData" "getInstance_0" #[]) "NAME")


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    return l_vector


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_contextConfigurationInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "contextConfigurationInterface" l_contextConfigurationInterface
    pure this

initialize JR.registerClass {
    name := "ContextConfigurationTableMapping",
    javaName := "org.allbinary.business.context.configuration.ContextConfigurationTableMapping",
    super := "Object",
    interfaces := #["TableMappingInterface"],
    isInterface := false,
    fields := #[("contextConfigurationInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("jinit_1", #["ContextConfigurationInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ContextConfigurationTableMapping


