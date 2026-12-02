-- Generated Code Do Not Modify
-- package org.platform
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLResources

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OpenGLResources" "instance" (<- JR.new "OpenGLResources" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OpenGLResources" "instance")


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_isExcluded_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_getIdentifier_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_defType : JV := (JR.arg jargs 1)
    let mut l_defPackage : JV := (JR.arg jargs 2)
    throw (<- JR.new "RuntimeException" #[])


def m_openRawResource_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    throw (<- JR.new "RuntimeException" #[])


def m_openRawResourceFromName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resourceName : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_getResourceAsStream_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resourceName : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_getPackageName_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OpenGLResources",
    javaName := "org.platform.OpenGLResources",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_0", #[], false, m_init_0), 
        ("isExcluded_1", #["String"], false, m_isExcluded_1), 
        ("getIdentifier_3", #["String", "String", "String"], false, m_getIdentifier_3), 
        ("openRawResource_1", #["int"], false, m_openRawResource_1), 
        ("openRawResourceFromName_1", #["String"], false, m_openRawResourceFromName_1), 
        ("getResourceAsStream_1", #["String"], false, m_getResourceAsStream_1), 
        ("getPackageName_0", #[], false, m_getPackageName_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLResources


