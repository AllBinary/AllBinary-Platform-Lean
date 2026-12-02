-- Generated Code Do Not Modify
-- package org.allbinary
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidResources

def jfields (this : JV) : JM JV := do
    JR.setField this "drawable" (<- JR.new "R_drawable" #[])
    JR.setField this "id" (<- JR.new "R_id" #[])
    JR.setField this "layout" (<- JR.new "R_layout" #[])
    JR.setField this "raw" (<- JR.new "R_raw" #[])
    JR.setField this "string" (<- JR.new "R_string" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AndroidResources" "instance" (<- JR.new "AndroidResources" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AndroidResources" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AndroidResources",
    javaName := "org.allbinary.AndroidResources",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("drawable", JV.null), ("id", JV.null), ("layout", JV.null), ("raw", JV.null), ("string", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidResources


