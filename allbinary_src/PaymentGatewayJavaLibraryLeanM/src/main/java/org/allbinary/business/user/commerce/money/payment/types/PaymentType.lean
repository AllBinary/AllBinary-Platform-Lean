-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.types
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentType

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getPaymentTransactionInterfaceFactoryInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "paymentTransactionInterfaceFactoryInterface") JV.null) then
        throw (<- JR.new "Exception" #[(JV.str "PaymentTransactionInterfaceFactoryInterface is Null")])
    return (<- JR.getField this "paymentTransactionInterfaceFactoryInterface")


def m_getPaymentProcessorInterfaceFactoryInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "paymentProcessorInterfaceFactoryInterface") JV.null) then
        throw (<- JR.new "Exception" #[(JV.str "PaymentProcessorInterfaceFactoryInterface is Null")])
    return (<- JR.getField this "paymentProcessorInterfaceFactoryInterface")


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_vector "addAllList_1" #[(<- JR.call (<- JR.call this "getBasicPaymentType_0" #[]) "toVector_0" #[])])
    if JR.truth (<- JR.ne (<- JR.getField this "paymentTransactionInterfaceFactoryInterface") JV.null) then
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.call (<- JR.getField this "paymentTransactionInterfaceFactoryInterface") "getClass_0" #[]) "getName_0" #[])])
        pure ()
    if JR.truth (<- JR.ne (<- JR.getField this "paymentProcessorInterfaceFactoryInterface") JV.null) then
        let _ := (<- JR.call l_vector "add_1" #[(<- JR.call (<- JR.call (<- JR.getField this "paymentProcessorInterfaceFactoryInterface") "getClass_0" #[]) "getName_0" #[])])
        pure ()
    return l_vector


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "putAll_1" #[(<- JR.call (<- JR.call this "getBasicPaymentType_0" #[]) "toHashMap_0" #[])])
    if JR.truth (<- JR.ne (<- JR.getField this "paymentTransactionInterfaceFactoryInterface") JV.null) then
        let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE") "toString_0" #[]), (<- JR.call (<- JR.call (<- JR.getField this "paymentTransactionInterfaceFactoryInterface") "getClass_0" #[]) "getName_0" #[])])
        pure ()
    if JR.truth (<- JR.ne (<- JR.getField this "paymentProcessorInterfaceFactoryInterface") JV.null) then
        let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PAYMENTPROCESSORINTERFACEFACTORYINTERFACE") "toString_0" #[]), (<- JR.call (<- JR.call (<- JR.getField this "paymentProcessorInterfaceFactoryInterface") "getClass_0" #[]) "getName_0" #[])])
        pure ()
    return l_hashMap


def m_getBasicPaymentType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "basicPaymentType")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicPaymentType : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "basicPaymentType" l_basicPaymentType
    JR.setField this "paymentTransactionInterfaceFactoryInterface" JV.null
    JR.setField this "paymentProcessorInterfaceFactoryInterface" JV.null
    let _ := (<- JR.call (<- JR.callStatic "PaymentTypeUtil" "getInstance_0" #[]) "add_1" #[this])
    pure this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicPaymentType : JV := (JR.arg jargs 0)
    let mut l_paymentTransactionInterfaceFactoryInterface : JV := (JR.arg jargs 1)
    let mut l_paymentProcessorInterfaceFactoryInterface : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "basicPaymentType" l_basicPaymentType
    JR.setField this "paymentTransactionInterfaceFactoryInterface" l_paymentTransactionInterfaceFactoryInterface
    JR.setField this "paymentProcessorInterfaceFactoryInterface" l_paymentProcessorInterfaceFactoryInterface
    let _ := (<- JR.call (<- JR.callStatic "PaymentTypeUtil" "getInstance_0" #[]) "add_1" #[this])
    pure this

initialize JR.registerClass {
    name := "PaymentType",
    javaName := "org.allbinary.business.user.commerce.money.payment.types.PaymentType",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("basicPaymentType", JV.null), ("paymentTransactionInterfaceFactoryInterface", JV.null), ("paymentProcessorInterfaceFactoryInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getPaymentTransactionInterfaceFactoryInterface_0", #[], false, m_getPaymentTransactionInterfaceFactoryInterface_0), 
        ("getPaymentProcessorInterfaceFactoryInterface_0", #[], false, m_getPaymentProcessorInterfaceFactoryInterface_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("getBasicPaymentType_0", #[], false, m_getBasicPaymentType_0), 
        ("jinit_1", #["BasicPaymentType"], false, jinit_1), 
        ("jinit_3", #["BasicPaymentType", "PaymentTransactionInterfaceFactoryInterface", "PaymentProcessorInterfaceFactoryInterface"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentType


