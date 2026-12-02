-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.types
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicPaymentTypeUtil

def jstaticinit0 (this : JV) : JM JV := do
    pure JV.null

def jfields (this : JV) : JM JV := do
    JR.setField this "paymentTypeVector" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BasicPaymentTypeUtil" "instance" (<- JR.new "BasicPaymentTypeUtil" #[])
    let _ <- jstaticinit0 JV.null
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "BasicPaymentTypeUtil" "instance")


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentType : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "paymentTypeVector") "add_1" #[l_paymentType])
    pure JV.null


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentTypeString : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "paymentTypeVector") "size_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_paymentType : JV := (<- JR.call (<- JR.getField this "paymentTypeVector") "get_1" #[l_i])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_paymentType "getName_0" #[]) "compareTo_1" #[l_paymentTypeString]) (JV.int 0)) then
                return l_paymentType
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Unknown PaymentType: ") l_paymentTypeString)])


def m_isContain_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentType : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "paymentTypeVector") "contains_1" #[l_paymentType])


def m_difference_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_a_PaymentTypeVector : JV := (JR.arg jargs 0)
    let mut l_diff : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "paymentTypeVector") "size_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_paymentType : JV := (<- JR.call (<- JR.getField this "paymentTypeVector") "get_1" #[l_i])
            if JR.truth (JR.not (<- JR.call l_a_PaymentTypeVector "contains_1" #[l_paymentType])) then
                let _ := (<- JR.call l_diff "add_1" #[l_paymentType])
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_diff


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicPaymentTypeUtil",
    javaName := "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("paymentTypeVector", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("add_1", #["BasicPaymentType"], false, m_add_1), 
        ("get_1", #["String"], false, m_get_1), 
        ("isContain_1", #["BasicPaymentType"], false, m_isContain_1), 
        ("difference_1", #["BasicArrayList"], false, m_difference_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicPaymentTypeUtil


