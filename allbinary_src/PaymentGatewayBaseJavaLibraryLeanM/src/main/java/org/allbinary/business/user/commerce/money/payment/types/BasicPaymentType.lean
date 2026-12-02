-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.types
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicPaymentType

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentMethod : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_UNDERSCORE : JV := (JV.str "_")
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE"), l_UNDERSCORE])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP"), l_UNDERSCORE])
    let _ := (<- JR.call l_hashMap "put_2" #[(JV.str "-"), l_UNDERSCORE])
    let mut l_replace : JV := (<- JR.new "Replace" #[l_hashMap])
    JR.setField this "name" (<- JR.call l_replace "all_1" #[l_paymentMethod])
    JR.setField this "value" l_paymentMethod
    let _ := (<- JR.call (<- JR.callStatic "BasicPaymentTypeUtil" "getInstance_0" #[]) "add_1" #[this])
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getValue_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "value")


def m_getPaymentGatewayInterfaceFactoryInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "paymentGatewayInterfaceFactoryInterface") JV.null) then
        throw (<- JR.new "Exception" #[(JV.str "PaymentGatewayInterfaceFactoryInterface is Null")])
    return (<- JR.getField this "paymentGatewayInterfaceFactoryInterface")


def m_getPaymentGatewayDomNodeFactoryInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "paymentGatewayDomNodeFactoryInterface") JV.null) then
        throw (<- JR.new "Exception" #[(JV.str "PaymentGatewayDomNodeFactoryInterface is Null")])
    return (<- JR.getField this "paymentGatewayDomNodeFactoryInterface")


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getName_0" #[])


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField this "name")])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField this "value")])
    return l_vector


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[]), (<- JR.getField this "name")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "VALUE") "toString_0" #[]), (<- JR.getField this "value")])
    return l_hashMap


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentMethod : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "init_1" #[l_paymentMethod])
    pure this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentMethod : JV := (JR.arg jargs 0)
    let mut l_paymentGatewayInterfaceFactoryInterface : JV := (JR.arg jargs 1)
    let mut l_paymentGatewayDomNodeFactoryInterface : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "init_1" #[l_paymentMethod])
    JR.setField this "paymentGatewayInterfaceFactoryInterface" l_paymentGatewayInterfaceFactoryInterface
    JR.setField this "paymentGatewayDomNodeFactoryInterface" l_paymentGatewayDomNodeFactoryInterface
    pure this

initialize JR.registerClass {
    name := "BasicPaymentType",
    javaName := "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("value", JV.null), ("paymentGatewayInterfaceFactoryInterface", JV.null), ("paymentGatewayDomNodeFactoryInterface", JV.null)],
    statics := #[],
    methods := #[
        ("init_1", #["String"], false, m_init_1), 
        ("getName_0", #[], false, m_getName_0), 
        ("getValue_0", #[], false, m_getValue_0), 
        ("getPaymentGatewayInterfaceFactoryInterface_0", #[], false, m_getPaymentGatewayInterfaceFactoryInterface_0), 
        ("getPaymentGatewayDomNodeFactoryInterface_0", #[], false, m_getPaymentGatewayDomNodeFactoryInterface_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["String"], false, jinit_1), 
        ("jinit_3", #["String", "PaymentGatewayInterfaceFactoryInterface", "PaymentGatewayDomNodeFactoryInterface"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicPaymentType


