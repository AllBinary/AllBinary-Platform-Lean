-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway.transaction
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentTransactionInterfaceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PaymentTransactionInterfaceFactory" "instance" (<- JR.new "PaymentTransactionInterfaceFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PaymentTransactionInterfaceFactory" "instance")


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_orderReview : JV := (JR.arg jargs 0)
    try
        let mut l_gatewayName : JV := (<- JR.call l_orderReview "getPaymentMethod_0" #[])
        if JR.truth (<- JR.ne l_gatewayName JV.null) then
            let mut l_paymentType : JV := (<- JR.call (<- JR.callStatic "PaymentTypeUtil" "getInstance_0" #[]) "get_1" #[l_gatewayName])
            let mut l_paymentTransactionInterfaceFactoryInterface : JV := (<- JR.call l_paymentType "getPaymentTransactionInterfaceFactoryInterface_0" #[])
            let mut l_paymentTransactionInterface : JV := (<- JR.call l_paymentTransactionInterfaceFactoryInterface "getInstance_1" #[l_orderReview])
            return l_paymentTransactionInterface
        throw (<- JR.new "Exception" #[(<- JR.concat (<- JR.concat (JV.str "Failed to create PaymentTransactionInterface: ") (JV.str "GatewayName is: ")) l_gatewayName)])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PAYMENTERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to generate test data"), this, (<- JR.getField l_commonStrings "GET_INSTANCE"), l_e])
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
    name := "PaymentTransactionInterfaceFactory",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_1", #["OrderHistory"], false, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentTransactionInterfaceFactory


