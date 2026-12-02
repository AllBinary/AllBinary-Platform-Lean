-- Generated Code Do Not Modify
-- package org.platform
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ThreedObjResources

def jfields (this : JV) : JM JV := do
    JR.setField this "hashtable" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ThreedObjResources" "instance" (<- JR.new "ThreedObjResources" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ThreedObjResources" "instance")


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resourceName : JV := (JR.arg jargs 0)
    let mut l_resourceName2 : JV := (<- JR.call (<- JR.getField this "hashtable") "get_1" #[l_resourceName])
    if JR.truth (<- JR.ne l_resourceName2 JV.null) then
        return l_resourceName2
    return l_resourceName


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ThreedObjResources",
    javaName := "org.platform.ThreedObjResources",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("hashtable", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("get_1", #["String"], false, m_get_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ThreedObjResources


