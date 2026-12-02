-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.types
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentTypeUtil

def jstaticinit0 (this : JV) : JM JV := do
    pure JV.null

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "SHIPPINGMETHODSFILENAME" (JV.str "paymentGatewayTypes.xml")
    JR.setField this "defaultName" JV.null
    JR.setField this "paymentTypeVector" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PaymentTypeUtil" "instance" (<- JR.new "PaymentTypeUtil" #[])
    let _ <- jstaticinit0 JV.null
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PaymentTypeUtil" "instance")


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
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.call l_paymentType "getBasicPaymentType_0" #[]) "getName_0" #[]) "compareTo_1" #[l_paymentTypeString]) (JV.int 0)) then
                return l_paymentType
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Unknown PaymentType: ") l_paymentTypeString)])


def m_initDefault_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PAYMENT")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "initDefault Payment: ") (<- JR.getField this "defaultName")), this, (JV.str "initDefault")])
        pure ()
    if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "defaultName")]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_storeName])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "PAYMENTGATEWAYFILEPATHSTRING")])
        let mut l_abPath : JV := (<- JR.new "AbPath" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getField this "SHIPPINGMETHODSFILENAME")])
        let mut l_data : JV := (<- JR.call (<- JR.new "CryptFileReader" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"), (<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")]) "get_1" #[l_abPath])
        let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[l_data])
        let mut l_nodeList : JV := (<- JR.call l_document "getElementsByTagName_1" #[(<- JR.getStatic "PaymentGatewaysData" "NAME")])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
                let mut l_node : JV := (<- JR.call l_nodeList "item_1" #[l_index])
                let mut l_defaultPaymentGatewayNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "DEFAULT"), (<- JR.call l_node "getChildNodes_0" #[])])
                let mut l_defaultPaymentGatewayNodeValue : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_defaultPaymentGatewayNode])
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PAYMENT")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "DefaultPaymentGatewayNodeValue: ") l_defaultPaymentGatewayNodeValue), this, (JV.str "initDefault")])
                    pure ()
                if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_defaultPaymentGatewayNodeValue])) then
                    JR.setField this "defaultName" l_defaultPaymentGatewayNodeValue
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_getDefault_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PAYMENT")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "getDefault")])
        pure ()
    let _ := (<- JR.call this "initDefault_1" #[l_storeName])
    if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "defaultName")])) then
        return (<- JR.call this "get_1" #[(<- JR.getField this "defaultName")])
    throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "No Default: ") (<- JR.getField this "defaultName"))])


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
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_sep : JV := (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_sep])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "generic")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_sep])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "user")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_sep])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "commerce")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_sep])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "money")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_sep])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "payment")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_sep])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "gateway")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_sep])
    JR.setField this "PAYMENTGATEWAYFILEPATHSTRING" (<- JR.call l_stringBuffer "toString_0" #[])
    pure this

initialize JR.registerClass {
    name := "PaymentTypeUtil",
    javaName := "org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("PAYMENTGATEWAYFILEPATHSTRING", JV.null), ("SHIPPINGMETHODSFILENAME", JV.null), ("defaultName", JV.null), ("paymentTypeVector", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("add_1", #["PaymentType"], false, m_add_1), 
        ("get_1", #["String"], false, m_get_1), 
        ("initDefault_1", #["String"], false, m_initDefault_1), 
        ("getDefault_1", #["String"], false, m_getDefault_1), 
        ("isContain_1", #["PaymentType"], false, m_isContain_1), 
        ("difference_1", #["BasicArrayList"], false, m_difference_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentTypeUtil


