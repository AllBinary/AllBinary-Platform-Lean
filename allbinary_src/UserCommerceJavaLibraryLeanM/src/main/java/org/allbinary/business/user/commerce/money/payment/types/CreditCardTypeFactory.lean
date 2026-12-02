-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.types
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CreditCardTypeFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "VISA" (<- JR.new "CreditCardType" #[(JV.str "Visa")])
    JR.setField this "MASTERCARD" (<- JR.new "CreditCardType" #[(JV.str "MasterCard")])
    JR.setField this "DISCOVER" (<- JR.new "CreditCardType" #[(JV.str "Discover")])
    JR.setField this "AMERICANEXPRESS" (<- JR.new "CreditCardType" #[(JV.str "AMX")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "CreditCardTypeFactory" "instance" (<- JR.new "CreditCardTypeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "CreditCardTypeFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CreditCardTypeFactory",
    javaName := "org.allbinary.business.user.commerce.money.payment.types.CreditCardTypeFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("VISA", JV.null), ("MASTERCARD", JV.null), ("DISCOVER", JV.null), ("AMERICANEXPRESS", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CreditCardTypeFactory


