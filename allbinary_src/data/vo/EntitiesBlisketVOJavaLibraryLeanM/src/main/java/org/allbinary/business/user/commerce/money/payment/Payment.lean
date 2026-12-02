-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Payment

def jfields (this : JV) : JM JV := do
    JR.setField this "isDefault" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_aFalse : JV := (JV.bool false)
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "name") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "name") "compareTo_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")]) (JV.int 0)))) then
        return l_aFalse
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "type") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "type") "compareTo_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")]) (JV.int 0)))) then
        return l_aFalse
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "expiration") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "expiration") "compareTo_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")]) (JV.int 0)))) then
        return l_aFalse
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "number") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "number") "compareTo_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")]) (JV.int 0)))) then
        return l_aFalse
    if JR.truth (<- JR.gt (<- JR.call (<- JR.getField this "number") "length_0" #[]) (<- JR.getStatic "CreditCardType" "MAXLEN")) then
        return l_aFalse
    return (JV.bool true)


def m_setTenderType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "tenderType" l_value
    pure JV.null


def m_setTransactionType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "transactionType" l_value
    pure JV.null


def m_setAuthorizationCode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "authorizationCode" l_value
    pure JV.null


def m_setCheckType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "checkType" l_value
    pure JV.null


def m_setCheckNumber_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "checkNumber" l_value
    pure JV.null


def m_setDriversLicense_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "driversLicense" l_value
    pure JV.null


def m_setMagneticInkCheckReader_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "magneticInkCheckReader" l_value
    pure JV.null


def m_setAba_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "aba" l_value
    pure JV.null


def m_setAccountType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "accountType" l_value
    pure JV.null


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "name" l_value
    pure JV.null


def m_setType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "type" l_value
    pure JV.null


def m_setExpiration_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "expiration" l_value
    pure JV.null


def m_setNumber_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "number" l_value
    pure JV.null


def m_getId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "id")


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "type")


def m_getExpiration_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "expiration")


def m_getEncryption_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "encryption")


def m_getNumber_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "number")


def m_getTenderType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "tenderType")


def m_getTransactionType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "transactionType")


def m_getAba_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "aba")


def m_getAccount_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "account")


def m_getAccountType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "accountType")


def m_getAuthorizationCode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "authorizationCode")


def m_getCheckNumber_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "checkNumber")


def m_getCheckType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "checkType")


def m_getDriversLicense_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "driversLicense")


def m_getMagneticInkCheckReader_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "magneticInkCheckReader")


def m_getLastFour_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.call (<- JR.getField this "number") "length_0" #[]) (<- JR.getStatic "PaymentData" "MIN")) (do pure (<- JR.le (<- JR.call (<- JR.getField this "number") "length_0" #[]) (<- JR.getStatic "PaymentData" "MAX")))) then
        return (<- JR.call (<- JR.getField this "number") "substring_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "number") "length_0" #[]) (JV.int 4))])
    else
        return (JV.str "Invalid #")
    pure JV.null


def m_isDefault_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "isDefault")


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "PaymentData" "NAME"), (<- JR.getField this "name")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "PaymentData" "TYPE"), (<- JR.getField this "type")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "PaymentData" "EXPIRATION"), (<- JR.getField this "expiration")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "PaymentData" "NUMBER"), (<- JR.call this "getLastFour_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "PaymentData" "TENDERTYPE"), (<- JR.getField this "tenderType")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "PaymentData" "TRANSACTIONTYPE"), (<- JR.getField this "transactionType")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "PaymentData" "ABA"), (<- JR.getField this "aba")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "PaymentData" "ACCOUNT"), (<- JR.getField this "account")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "PaymentData" "ACCOUNTTYPE"), (<- JR.getField this "accountType")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "PaymentData" "AUTHORIZATIONCODE"), (<- JR.getField this "authorizationCode")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "PaymentData" "CHECKNUMBER"), (<- JR.getField this "checkNumber")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "PaymentData" "DRIVERSLICENSE"), (<- JR.getField this "driversLicense")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "PaymentData" "MAGNETICINKCHECKREADER"), (<- JR.getField this "magneticInkCheckReader")])
    if JR.truth (<- JR.getField this "isDefault") then
        let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "DEFAULT"), (<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "DEFAULT")])
        pure ()
    else
        let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "DEFAULT"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        pure ()
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call this "toHashMap_0" #[])
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "PaymentData" "PAYMENT"), l_hashMap])
    return l_node


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_payment : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" (<- JR.call l_payment "get_1" #[(<- JR.getStatic "PaymentData" "NAME")])
    JR.setField this "type" (<- JR.call l_payment "get_1" #[(<- JR.getStatic "PaymentData" "TYPE")])
    JR.setField this "expiration" (<- JR.call l_payment "get_1" #[(<- JR.getStatic "PaymentData" "EXPIRATION")])
    JR.setField this "encryption" (<- JR.call l_payment "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENCRYPTION")])
    JR.setField this "number" (<- JR.call (<- JR.new "SuperCrypt" #[(<- JR.call (<- JR.new "Integer" #[(<- JR.getField this "encryption")]) "intValue_0" #[])]) "decrypt_1" #[(<- JR.call l_payment "get_1" #[(<- JR.getStatic "PaymentData" "NUMBER")])])
    JR.setField this "id" (<- JR.call l_payment "get_1" #[(<- JR.getStatic "PaymentData" "ID")])
    let mut l_def : JV := (<- JR.call l_payment "get_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "DEFAULT")])
    if JR.truth (<- JR.cand (<- JR.ne l_def JV.null) (do pure (<- JR.eq (<- JR.call l_def "compareTo_1" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "DEFAULT")]) (JV.int 0)))) then
        JR.setField this "isDefault" (JV.bool true)
        pure ()
    else
        JR.setField this "isDefault" (JV.bool false)
        pure ()
    JR.setField this "tenderType" (<- JR.call l_payment "get_1" #[(<- JR.getStatic "PaymentData" "TENDERTYPE")])
    JR.setField this "transactionType" (<- JR.call l_payment "get_1" #[(<- JR.getStatic "PaymentData" "TRANSACTIONTYPE")])
    JR.setField this "aba" (<- JR.call l_payment "get_1" #[(<- JR.getStatic "PaymentData" "ABA")])
    JR.setField this "account" (<- JR.call l_payment "get_1" #[(<- JR.getStatic "PaymentData" "ACCOUNT")])
    JR.setField this "accountType" (<- JR.call l_payment "get_1" #[(<- JR.getStatic "PaymentData" "ACCOUNTTYPE")])
    JR.setField this "authorizationCode" (<- JR.call l_payment "get_1" #[(<- JR.getStatic "PaymentData" "AUTHORIZATIONCODE")])
    JR.setField this "checkNumber" (<- JR.call l_payment "get_1" #[(<- JR.getStatic "PaymentData" "CHECKNUMBER")])
    JR.setField this "checkType" (<- JR.call l_payment "get_1" #[(<- JR.getStatic "PaymentData" "CHECKTYPE")])
    JR.setField this "driversLicense" (<- JR.call l_payment "get_1" #[(<- JR.getStatic "PaymentData" "DRIVERSLICENSE")])
    JR.setField this "magneticInkCheckReader" (<- JR.call l_payment "get_1" #[(<- JR.getStatic "PaymentData" "MAGNETICINKCHECKREADER")])
    pure this


def jinit_1_ServletRequest (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" (<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "PaymentData" "NAME")])
    JR.setField this "type" (<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "PaymentData" "TYPE")])
    JR.setField this "expiration" (<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "PaymentData" "EXPIRATION")])
    JR.setField this "number" (<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "PaymentData" "NUMBER")])
    JR.setField this "tenderType" (<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "PaymentData" "TENDERTYPE")])
    JR.setField this "transactionType" (<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "PaymentData" "TRANSACTIONTYPE")])
    JR.setField this "aba" (<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "PaymentData" "ABA")])
    JR.setField this "account" (<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "PaymentData" "ACCOUNT")])
    JR.setField this "accountType" (<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "PaymentData" "ACCOUNTTYPE")])
    JR.setField this "authorizationCode" (<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "PaymentData" "AUTHORIZATIONCODE")])
    JR.setField this "checkNumber" (<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "PaymentData" "CHECKNUMBER")])
    JR.setField this "checkType" (<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "PaymentData" "CHECKTYPE")])
    JR.setField this "driversLicense" (<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "PaymentData" "DRIVERSLICENSE")])
    JR.setField this "magneticInkCheckReader" (<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "PaymentData" "MAGNETICINKCHECKREADER")])
    pure this


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "Payment",
    javaName := "org.allbinary.business.user.commerce.money.payment.Payment",
    super := "Object",
    interfaces := #["PaymentInterface", "DomNodeInterface"],
    isInterface := false,
    fields := #[("name", JV.null), ("expiration", JV.null), ("encryption", JV.null), ("number", JV.null), ("id", JV.null), ("type", JV.null), ("tenderType", JV.null), ("transactionType", JV.null), ("aba", JV.null), ("account", JV.null), ("accountType", JV.null), ("authorizationCode", JV.null), ("checkNumber", JV.null), ("checkType", JV.null), ("driversLicense", JV.null), ("magneticInkCheckReader", JV.null), ("isDefault", (JV.bool false))],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("setTenderType_1", #["String"], false, m_setTenderType_1), 
        ("setTransactionType_1", #["String"], false, m_setTransactionType_1), 
        ("setAuthorizationCode_1", #["String"], false, m_setAuthorizationCode_1), 
        ("setCheckType_1", #["String"], false, m_setCheckType_1), 
        ("setCheckNumber_1", #["String"], false, m_setCheckNumber_1), 
        ("setDriversLicense_1", #["String"], false, m_setDriversLicense_1), 
        ("setMagneticInkCheckReader_1", #["String"], false, m_setMagneticInkCheckReader_1), 
        ("setAba_1", #["String"], false, m_setAba_1), 
        ("setAccountType_1", #["String"], false, m_setAccountType_1), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("setType_1", #["String"], false, m_setType_1), 
        ("setExpiration_1", #["String"], false, m_setExpiration_1), 
        ("setNumber_1", #["String"], false, m_setNumber_1), 
        ("getId_0", #[], false, m_getId_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("getType_0", #[], false, m_getType_0), 
        ("getExpiration_0", #[], false, m_getExpiration_0), 
        ("getEncryption_0", #[], false, m_getEncryption_0), 
        ("getNumber_0", #[], false, m_getNumber_0), 
        ("getTenderType_0", #[], false, m_getTenderType_0), 
        ("getTransactionType_0", #[], false, m_getTransactionType_0), 
        ("getAba_0", #[], false, m_getAba_0), 
        ("getAccount_0", #[], false, m_getAccount_0), 
        ("getAccountType_0", #[], false, m_getAccountType_0), 
        ("getAuthorizationCode_0", #[], false, m_getAuthorizationCode_0), 
        ("getCheckNumber_0", #[], false, m_getCheckNumber_0), 
        ("getCheckType_0", #[], false, m_getCheckType_0), 
        ("getDriversLicense_0", #[], false, m_getDriversLicense_0), 
        ("getMagneticInkCheckReader_0", #[], false, m_getMagneticInkCheckReader_0), 
        ("getLastFour_0", #[], false, m_getLastFour_0), 
        ("isDefault_0", #[], false, m_isDefault_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("view_0", #[], false, m_view_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("jinit_1", #["HashMap"], false, jinit_1_HashMap), 
        ("jinit_1", #["ServletRequest"], false, jinit_1_ServletRequest), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Payment


