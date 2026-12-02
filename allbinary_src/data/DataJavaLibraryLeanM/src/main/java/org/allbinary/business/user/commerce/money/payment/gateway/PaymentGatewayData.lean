-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentGatewayData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PaymentGatewayData" "ID" (<- JR.new "PaymentGatewayData" #[(JV.str "PAYMENTGATEWAY_ID")])
    JR.setStatic "PaymentGatewayData" "NAME" (<- JR.new "PaymentGatewayData" #[(JV.str "PAYMENTGATEWAY_NAME")])
    JR.setStatic "PaymentGatewayData" "VALUE" (<- JR.new "PaymentGatewayData" #[(JV.str "PAYMENTGATEWAY_VALUE")])
    JR.setStatic "PaymentGatewayData" "PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE" (<- JR.new "PaymentGatewayData" #[(JV.str "PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE")])
    JR.setStatic "PaymentGatewayData" "PAYMENTPROCESSORINTERFACEFACTORYINTERFACE" (<- JR.new "PaymentGatewayData" #[(JV.str "PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE")])
    JR.setStatic "PaymentGatewayData" "MODE" (<- JR.new "PaymentGatewayData" #[(JV.str "MODE")])
    JR.setStatic "PaymentGatewayData" "SERVERPROTOCOL" (<- JR.new "PaymentGatewayData" #[(JV.str "SERVERPROTOCOL")])
    JR.setStatic "PaymentGatewayData" "SERVER" (<- JR.new "PaymentGatewayData" #[(JV.str "SERVER")])
    JR.setStatic "PaymentGatewayData" "SERVERPORT" (<- JR.new "PaymentGatewayData" #[(JV.str "SERVERPORT")])
    JR.setStatic "PaymentGatewayData" "SERVERPATH" (<- JR.new "PaymentGatewayData" #[(JV.str "SERVERPATH")])
    JR.setStatic "PaymentGatewayData" "TESTPROTOCOL" (<- JR.new "PaymentGatewayData" #[(JV.str "TESTSERVERPROTOCOL")])
    JR.setStatic "PaymentGatewayData" "TESTSERVER" (<- JR.new "PaymentGatewayData" #[(JV.str "TESTSERVER")])
    JR.setStatic "PaymentGatewayData" "TESTPORT" (<- JR.new "PaymentGatewayData" #[(JV.str "TESTPORT")])
    JR.setStatic "PaymentGatewayData" "TESTPATH" (<- JR.new "PaymentGatewayData" #[(JV.str "TESTSERVERPATH")])
    JR.setStatic "PaymentGatewayData" "TIMEOUT" (<- JR.new "PaymentGatewayData" #[(JV.str "TIMEOUT")])
    JR.setStatic "PaymentGatewayData" "PROXYPROTOCOL" (<- JR.new "PaymentGatewayData" #[(JV.str "PROXYPROTOCOL")])
    JR.setStatic "PaymentGatewayData" "PROXYSERVER" (<- JR.new "PaymentGatewayData" #[(JV.str "PROXYSERVER")])
    JR.setStatic "PaymentGatewayData" "PROXYPATH" (<- JR.new "PaymentGatewayData" #[(JV.str "PROXYPATH")])
    JR.setStatic "PaymentGatewayData" "PROXYUSERNAME" (<- JR.new "PaymentGatewayData" #[(JV.str "PROXYUSERNAME")])
    JR.setStatic "PaymentGatewayData" "PROXYPASSWORD" (<- JR.new "PaymentGatewayData" #[(JV.str "PROXYPASSWORD")])
    JR.setStatic "PaymentGatewayData" "PROXYPORT" (<- JR.new "PaymentGatewayData" #[(JV.str "PROXYPORT")])
    JR.setStatic "PaymentGatewayData" "PROXYTIMEOUT" (<- JR.new "PaymentGatewayData" #[(JV.str "PROXYTIMEOUT")])
    JR.setStatic "PaymentGatewayData" "SPECIAL1" (<- JR.new "PaymentGatewayData" #[(JV.str "SPECIAL1")])
    JR.setStatic "PaymentGatewayData" "SPECIAL2" (<- JR.new "PaymentGatewayData" #[(JV.str "SPECIAL2")])
    JR.setStatic "PaymentGatewayData" "SPECIAL3" (<- JR.new "PaymentGatewayData" #[(JV.str "SPECIAL3")])
    JR.setStatic "PaymentGatewayData" "SPECIAL4" (<- JR.new "PaymentGatewayData" #[(JV.str "SPECIAL4")])
    JR.setStatic "PaymentGatewayData" "SPECIAL5" (<- JR.new "PaymentGatewayData" #[(JV.str "SPECIAL5")])
    JR.setStatic "PaymentGatewayData" "SPECIAL6" (<- JR.new "PaymentGatewayData" #[(JV.str "SPECIAL6")])
    JR.setStatic "PaymentGatewayData" "SPECIAL7" (<- JR.new "PaymentGatewayData" #[(JV.str "SPECIAL7")])
    JR.setStatic "PaymentGatewayData" "SPECIAL8" (<- JR.new "PaymentGatewayData" #[(JV.str "SPECIAL8")])
    JR.setStatic "PaymentGatewayData" "SPECIAL9" (<- JR.new "PaymentGatewayData" #[(JV.str "SPECIAL9")])
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "key")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "key" l_value
    pure this

initialize JR.registerClass {
    name := "PaymentGatewayData",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("key", JV.null)],
    statics := #[("CRYPTNUM", (JR.asI (JV.int 5))), ("ID", JV.null), ("NAME", JV.null), ("VALUE", JV.null), ("PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE", JV.null), ("PAYMENTPROCESSORINTERFACEFACTORYINTERFACE", JV.null), ("MODE", JV.null), ("SERVERPROTOCOL", JV.null), ("SERVER", JV.null), ("SERVERPORT", JV.null), ("SERVERPATH", JV.null), ("TESTPROTOCOL", JV.null), ("TESTSERVER", JV.null), ("TESTPORT", JV.null), ("TESTPATH", JV.null), ("TIMEOUT", JV.null), ("PROXYPROTOCOL", JV.null), ("PROXYSERVER", JV.null), ("PROXYPATH", JV.null), ("PROXYUSERNAME", JV.null), ("PROXYPASSWORD", JV.null), ("PROXYPORT", JV.null), ("PROXYTIMEOUT", JV.null), ("SPECIAL1", JV.null), ("SPECIAL2", JV.null), ("SPECIAL3", JV.null), ("SPECIAL4", JV.null), ("SPECIAL5", JV.null), ("SPECIAL6", JV.null), ("SPECIAL7", JV.null), ("SPECIAL8", JV.null), ("SPECIAL9", JV.null)],
    methods := #[
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentGatewayData


