-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentGatewayInterfaceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1_HttpServletRequest (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_httpServletRequest : JV := (JR.arg jargs 0)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PAYMENT")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Getting"), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
            pure ()
        return (<- JR.call this "getInstance_1" #[(<- JR.call (<- JR.new "RequestParams" #[l_httpServletRequest]) "toHashMap_0" #[])])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PAYMENTERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "getInstance(HttpServletRequest)"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_getInstance_1_BasicPaymentType (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentType : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[]), (<- JR.call l_paymentType "getName_0" #[])])
    return (<- JR.call this "getInstance_1" #[l_hashMap])


def m_getInstance_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    try
        let mut l_gatewayName : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[])])
        let mut l_paymentType : JV := (<- JR.call (<- JR.callStatic "BasicPaymentTypeUtil" "getInstance_0" #[]) "get_1" #[l_gatewayName])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PAYMENT")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Getting PaymentGatewayInterface for PaymentType: ") (<- JR.call l_paymentType "getName_0" #[])) (JV.str " with: ")) l_hashMap), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
            pure ()
        let mut l_paymentGatewayInterfaceFactoryInterface : JV := (<- JR.call l_paymentType "getPaymentGatewayInterfaceFactoryInterface_0" #[])
        return (<- JR.call l_paymentGatewayInterfaceFactoryInterface "getInstance_1" #[l_hashMap])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PAYMENTERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "GET_INSTANCE"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PaymentGatewayInterfaceFactory",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory",
    super := "Object",
    interfaces := #["PaymentGatewayInterfaceFactoryInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("getInstance_1", #["HttpServletRequest"], false, m_getInstance_1_HttpServletRequest), 
        ("getInstance_1", #["BasicPaymentType"], false, m_getInstance_1_BasicPaymentType), 
        ("getInstance_1", #["HashMap"], false, m_getInstance_1_HashMap), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentGatewayInterfaceFactory


