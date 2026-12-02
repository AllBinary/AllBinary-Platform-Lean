-- Generated Code Do Not Modify
-- package org.osgi.framework
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NullServiceReferenceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "NULL_SERVICE_REFERENCE" (<- JR.new "NullServiceReference" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NullServiceReferenceFactory" "instance" (<- JR.new "NullServiceReferenceFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "NullServiceReferenceFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NullServiceReferenceFactory",
    javaName := "org.osgi.framework.NullServiceReferenceFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NULL_SERVICE_REFERENCE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NullServiceReferenceFactory


