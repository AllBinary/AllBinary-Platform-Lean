-- Generated Code Do Not Modify
-- package org.allbinary.business.forward
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ForwardData

def jfields (this : JV) : JM JV := do
    JR.setField this "PAGE" (JV.str "FORWARD_PAGE")
    JR.setField this "NAME" (JV.str "FORWARD_NAME")
    JR.setField this "VALUE" (JV.str "FORWARD_VALUE")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ForwardData" "instance" (<- JR.new "ForwardData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ForwardData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ForwardData",
    javaName := "org.allbinary.business.forward.ForwardData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("PAGE", JV.null), ("NAME", JV.null), ("VALUE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ForwardData


