-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.types
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TenderTypeFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "CREDITCARD" (<- JR.new "TenderType" #[(JV.str "Credit Card")])
    JR.setField this "CHECK" (<- JR.new "TenderType" #[(JV.str "Check")])
    JR.setField this "ACH" (<- JR.new "TenderType" #[(JV.str "Ach")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TenderTypeFactory" "instance" (<- JR.new "TenderTypeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TenderTypeFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TenderTypeFactory",
    javaName := "org.allbinary.business.user.commerce.money.payment.types.TenderTypeFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("CREDITCARD", JV.null), ("CHECK", JV.null), ("ACH", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TenderTypeFactory


