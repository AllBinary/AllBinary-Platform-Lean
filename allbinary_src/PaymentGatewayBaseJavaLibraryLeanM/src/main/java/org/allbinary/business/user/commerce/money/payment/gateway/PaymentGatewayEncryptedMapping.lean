-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentGatewayEncryptedMapping

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "paymentGatewayInterface") "toHashMap_1" #[(JV.bool true)])


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "paymentGatewayInterface") "toVector_1" #[(JV.bool true)])


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "paymentGatewayInterface") "getKey_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentGatewayInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "paymentGatewayInterface" l_paymentGatewayInterface
    pure this

initialize JR.registerClass {
    name := "PaymentGatewayEncryptedMapping",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayEncryptedMapping",
    super := "Object",
    interfaces := #["TableMappingInterface"],
    isInterface := false,
    fields := #[("paymentGatewayInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("jinit_1", #["PaymentGatewayInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentGatewayEncryptedMapping


