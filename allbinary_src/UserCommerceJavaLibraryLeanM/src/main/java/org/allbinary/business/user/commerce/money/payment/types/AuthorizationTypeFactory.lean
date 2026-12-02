-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.types
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AuthorizationTypeFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "NONE" (<- JR.new "AuthorizationType" #[(JV.str "None")])
    JR.setField this "VOICE" (<- JR.new "AuthorizationType" #[(JV.str "Voice")])
    JR.setField this "RETINAL" (<- JR.new "AuthorizationType" #[(JV.str "Retinal")])
    JR.setField this "IMAGE" (<- JR.new "AuthorizationType" #[(JV.str "Image")])
    JR.setField this "DNA" (<- JR.new "AuthorizationType" #[(JV.str "DNA")])
    JR.setField this "PRINT" (<- JR.new "AuthorizationType" #[(JV.str "Print")])
    JR.setField this "CHIP" (<- JR.new "AuthorizationType" #[(JV.str "Chip")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AuthorizationTypeFactory" "instance" (<- JR.new "AuthorizationTypeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AuthorizationTypeFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AuthorizationTypeFactory",
    javaName := "org.allbinary.business.user.commerce.money.payment.types.AuthorizationTypeFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NONE", JV.null), ("VOICE", JV.null), ("RETINAL", JV.null), ("IMAGE", JV.null), ("DNA", JV.null), ("PRINT", JV.null), ("CHIP", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AuthorizationTypeFactory


