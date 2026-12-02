-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentGatewayView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getPaymentGatewayInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "paymentGatewayInterface")


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "toXmlNode")])
            pure ()
        let mut l_hashMap : JV := (<- JR.call (<- JR.new "PaymentGatewayMapping" #[(<- JR.getField this "paymentGatewayInterface")]) "toHashMap_0" #[])
        let _ := (<- JR.call l_hashMap "putAll_1" #[(<- JR.call this "toHashMap_0" #[])])
        let mut l_paymentGatewayNode : JV := (<- JR.callStatic "ModDomHelper" "createNodeWithValueNodes_3" #[l_document, (<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[]), l_hashMap])
        return l_paymentGatewayNode
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XSLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentGatewayInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "paymentGatewayInterface" l_paymentGatewayInterface
    pure this

initialize JR.registerClass {
    name := "PaymentGatewayView",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("paymentGatewayInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getPaymentGatewayInterface_0", #[], false, m_getPaymentGatewayInterface_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["PaymentGatewayInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentGatewayView


