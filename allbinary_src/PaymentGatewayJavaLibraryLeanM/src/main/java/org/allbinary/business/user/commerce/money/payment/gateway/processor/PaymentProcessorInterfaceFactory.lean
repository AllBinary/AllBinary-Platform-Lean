-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway.processor
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentProcessorInterfaceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PaymentProcessorInterfaceFactory" "instance" (<- JR.new "PaymentProcessorInterfaceFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PaymentProcessorInterfaceFactory" "instance")


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    try
        let mut l_paymentTransactionInterface : JV := (<- JR.call (<- JR.callStatic "PaymentTransactionInterfaceRequestFactory" "getInstance_0" #[]) "getInstance_1" #[l_transformInfoInterface])
        let mut l_gatewayName : JV := (<- JR.call (<- JR.call l_paymentTransactionInterface "getOrderHistory_0" #[]) "getPaymentMethod_0" #[])
        if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_gatewayName])) then
            let mut l_paymentType : JV := (<- JR.call (<- JR.callStatic "PaymentTypeUtil" "getInstance_0" #[]) "get_1" #[l_gatewayName])
            let mut l_paymentProcessorInterfaceFactoryInterface : JV := (<- JR.call l_paymentType "getPaymentProcessorInterfaceFactoryInterface_0" #[])
            return (<- JR.call l_paymentProcessorInterfaceFactoryInterface "getInstance_2" #[l_transformInfoInterface, l_paymentTransactionInterface])
        throw (<- JR.new "Exception" #[(JV.str "Error Getting PaymentProcessorInterface")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PAYMENTERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "GET_INSTANCE"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PaymentProcessorInterfaceFactory",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterfaceFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_1", #["TransformInfoInterface"], false, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentProcessorInterfaceFactory


