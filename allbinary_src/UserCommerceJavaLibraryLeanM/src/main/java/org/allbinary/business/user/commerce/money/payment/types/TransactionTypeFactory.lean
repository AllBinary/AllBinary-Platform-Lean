-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.types
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransactionTypeFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "SALE" (<- JR.new "TransactionType" #[(JV.str "Sale")])
    JR.setField this "CREDIT" (<- JR.new "TransactionType" #[(JV.str "Credit")])
    JR.setField this "AUTHORIZATION" (<- JR.new "TransactionType" #[(JV.str "Authorization")])
    JR.setField this "DELAYEDCAPTURE" (<- JR.new "TransactionType" #[(JV.str "Delayed Capture")])
    JR.setField this "VOID" (<- JR.new "TransactionType" #[(JV.str "Void")])
    JR.setField this "INQUIRY" (<- JR.new "TransactionType" #[(JV.str "Inquiry")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TransactionTypeFactory" "instance" (<- JR.new "TransactionTypeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TransactionTypeFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransactionTypeFactory",
    javaName := "org.allbinary.business.user.commerce.money.payment.types.TransactionTypeFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("SALE", JV.null), ("CREDIT", JV.null), ("AUTHORIZATION", JV.null), ("DELAYEDCAPTURE", JV.null), ("VOID", JV.null), ("INQUIRY", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransactionTypeFactory


