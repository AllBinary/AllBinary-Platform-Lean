-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AcceptableResponseFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "HTML" (<- JR.new "AcceptableResponse" #[(JV.str "text/html"), (JV.str "html"), (JV.int 0)])
    JR.setField this "WML" (<- JR.new "AcceptableResponse" #[(JV.str "text/wml"), (JV.str "wml"), (JV.int 1)])
    JR.setField this "VXML" (<- JR.new "AcceptableResponse" #[(JV.str "text/vxml"), (JV.str "vxml"), (JV.int 2)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AcceptableResponseFactory" "instance" (<- JR.new "AcceptableResponseFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AcceptableResponseFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AcceptableResponseFactory",
    javaName := "org.allbinary.logic.communication.http.AcceptableResponseFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("HTML", JV.null), ("WML", JV.null), ("VXML", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AcceptableResponseFactory


