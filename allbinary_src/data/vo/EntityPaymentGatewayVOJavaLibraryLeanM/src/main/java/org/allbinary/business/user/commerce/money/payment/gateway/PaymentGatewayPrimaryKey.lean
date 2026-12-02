-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentGatewayPrimaryKey

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getStoreName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "storeName")


def m_setStoreName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    JR.setField this "storeName" l_storeName
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    JR.setField this "name" l_name
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.classOf "PaymentGatewayPrimaryKey") "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.classOf "StoreFront") "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " =")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getStoreName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.classOf "PaymentGateway") "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "=")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getName_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    let mut l_gatewayName : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setStoreName_1" #[l_storeName])
    let _ := (<- JR.call this "setName_1" #[l_gatewayName])
    pure this

initialize JR.registerClass {
    name := "PaymentGatewayPrimaryKey",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey",
    super := "Object",
    interfaces := #["Serializable"],
    isInterface := false,
    fields := #[("storeName", JV.null), ("name", JV.null)],
    statics := #[],
    methods := #[
        ("getStoreName_0", #[], false, m_getStoreName_0), 
        ("setStoreName_1", #["String"], false, m_setStoreName_1), 
        ("getName_0", #[], false, m_getName_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_2", #["String", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentGatewayPrimaryKey


