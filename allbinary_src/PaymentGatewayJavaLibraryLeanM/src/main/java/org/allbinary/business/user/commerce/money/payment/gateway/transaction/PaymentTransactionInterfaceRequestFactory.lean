-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway.transaction
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentTransactionInterfaceRequestFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PaymentTransactionInterfaceRequestFactory" "instance" (<- JR.new "PaymentTransactionInterfaceRequestFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PaymentTransactionInterfaceRequestFactory" "instance")


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    try
        let mut l_httpTransformInfoInterface : JV := l_transformInfoInterface
        let mut l_pageContext : JV := (<- JR.call l_httpTransformInfoInterface "getPageContext_0" #[])
        let mut l_httpServletRequest : JV := (<- JR.call l_pageContext "getRequest_0" #[])
        let mut l_command : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(<- JR.getStatic "GLOBALS2" "ADMINCOMMAND")])
        if JR.truth (<- JR.cand (<- JR.ne l_command JV.null) (do pure (<- JR.eq (<- JR.call l_command "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "AUTHORIZEFORMEVALBODYONERROR")]) (JV.int 0)))) then
            return (<- JR.call this "generateFromTestData_1" #[l_transformInfoInterface])
        else
            let mut l_propertiesHashMap : JV := (<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[])
            let mut l_weblisketSession : JV := (<- JR.new "WeblisketSession" #[l_propertiesHashMap, l_pageContext])
            let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call l_weblisketSession "getStoreName_0" #[])])
            let mut l_order : JV := (<- JR.call l_weblisketSession "getOrder_0" #[])
            let mut l_orderId : JV := (<- JR.call l_order "getId_0" #[])
            let mut l_orderHistoryEntityInterface : JV := (<- JR.callStatic "OrderHistoryEntityFactory" "getInstance_0" #[])
            let mut l_orderReview : JV := (<- JR.call l_orderHistoryEntityInterface "getOrder_1" #[l_orderId])
            let mut l_orderPaymentInfo : JV := (<- JR.call l_orderReview "getPaymentInfo_0" #[])
            let _ := (<- JR.call l_orderPaymentInfo "setTransactionType_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "TransactionTypeFactory" "getInstance_0" #[]) "SALE") "toString_0" #[])])
            let _ := (<- JR.call l_orderPaymentInfo "setTenderType_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "TenderTypeFactory" "getInstance_0" #[]) "CREDITCARD") "toString_0" #[])])
            let _ := (<- JR.call l_orderReview "setPaymentInfo_1" #[l_orderPaymentInfo])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PAYMENT")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_orderReview "getId_0" #[]), this, (JV.str "getPaymentTransactionInterface()")])
                pure ()
            let mut l_paymentTransactionInterface : JV := (<- JR.call (<- JR.callStatic "PaymentTransactionInterfaceFactory" "getInstance_0" #[]) "getInstance_1" #[l_orderReview])
            return l_paymentTransactionInterface
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PAYMENTERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getPaymentTransactionInterface()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_generateFromTestData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    try
        let mut l_httpTransformInfoInterface : JV := l_transformInfoInterface
        let mut l_propertiesHashMap : JV := (<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[])
        let mut l_pageContext : JV := (<- JR.call l_httpTransformInfoInterface "getPageContext_0" #[])
        let mut l_weblisketSession : JV := (<- JR.new "WeblisketSession" #[l_propertiesHashMap, l_pageContext])
        let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call l_weblisketSession "getStoreName_0" #[])])
        let mut l_httpServletRequest : JV := (<- JR.call l_pageContext "getRequest_0" #[])
        let mut l_gatewayName : JV := (<- JR.call l_weblisketSession "getPaymentMethod_0" #[])
        if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_gatewayName]) then
            l_gatewayName := (<- JR.call l_httpServletRequest "getParameter_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[])])
            pure ()
        let mut l_transactionType : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(<- JR.getStatic "PaymentData" "TRANSACTIONTYPE")])
        let mut l_tenderType : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(<- JR.getStatic "PaymentData" "TENDERTYPE")])
        let mut l_payment : JV := (<- JR.new "Payment" #[])
        let _ := (<- JR.call l_payment "setTransactionType_1" #[l_transactionType])
        let _ := (<- JR.call l_payment "setTenderType_1" #[l_tenderType])
        let mut l_orderReview : JV := (<- JR.new "OrderHistory" #[(<- JR.new "Basket" #[])])
        let _ := (<- JR.call l_orderReview "setStoreName_1" #[(<- JR.call l_storeFrontInterface "getName_0" #[])])
        let _ := (<- JR.call l_orderReview "setPaymentMethod_1" #[l_gatewayName])
        let _ := (<- JR.call l_orderReview "setUserName_1" #[(JV.str "testing")])
        let mut l_orderId : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(JV.str "orderNumber")])
        if JR.truth (<- JR.cor (<- JR.eq l_orderId JV.null) (do pure (<- JR.eq (<- JR.call l_orderId "compareTo_1" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]) (JV.int 0)))) then
            l_orderId := (<- JR.call (<- JR.new "OrderIdGenerator" #[]) "getNext_0" #[])
            let _ := (<- JR.call l_orderReview "setId_1" #[l_orderId])
            let mut l_account : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(JV.str "account")])
            let mut l_expirationDate : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(JV.str "expirationDate")])
            let mut l_checkNumber : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(JV.str "checkNumber")])
            let mut l_driversLicense : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(JV.str "driversLicense")])
            let mut l_magneticInkCheckReader : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(JV.str "magneticInkCheckReader")])
            let mut l_aba : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(JV.str "aba")])
            let mut l_accountType : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(JV.str "accountType")])
            let mut l_name : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(JV.str "name")])
            let _ := (<- JR.call l_payment "setName_1" #[l_name])
            let _ := (<- JR.call l_payment "setNumber_1" #[l_account])
            let _ := (<- JR.call l_payment "setExpiration_1" #[l_expirationDate])
            let _ := (<- JR.call l_payment "setCheckNumber_1" #[l_checkNumber])
            let _ := (<- JR.call l_payment "setDriversLicense_1" #[l_driversLicense])
            let _ := (<- JR.call l_payment "setMagneticInkCheckReader_1" #[l_magneticInkCheckReader])
            let _ := (<- JR.call l_payment "setAba_1" #[l_aba])
            let _ := (<- JR.call l_payment "setAccountType_1" #[l_accountType])
            let mut l_street : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(JV.str "street")])
            let mut l_city : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(JV.str "city")])
            let mut l_state : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(JV.str "state")])
            let mut l_zip : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(JV.str "zip")])
            let mut l_streetAddress : JV := (<- JR.new "StreetAddress" #[])
            let _ := (<- JR.call l_streetAddress "setName_1" #[l_name])
            let _ := (<- JR.call l_streetAddress "setStreet_1" #[l_street])
            let _ := (<- JR.call l_streetAddress "setCity_1" #[l_city])
            let _ := (<- JR.call l_streetAddress "setState_1" #[l_state])
            let _ := (<- JR.call l_streetAddress "setCode_1" #[l_zip])
            let mut l_email : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(JV.str "email")])
            let mut l_amount : JV := (<- JR.call l_httpServletRequest "getParameter_1" #[(JV.str "amount")])
            let _ := (<- JR.call l_orderReview "setTotal_1" #[(<- JR.new "Money" #[l_amount])])
            let _ := (<- JR.call l_orderReview "setBillingAddress_1" #[l_streetAddress])
            pure ()
        else
            let _ := (<- JR.call l_orderReview "setId_1" #[l_orderId])
            pure ()
        let _ := (<- JR.call l_orderReview "setPaymentInfo_1" #[l_payment])
        let mut l_paymentTransactionInterface : JV := (<- JR.call (<- JR.callStatic "PaymentTransactionInterfaceFactory" "getInstance_0" #[]) "getInstance_1" #[l_orderReview])
        return l_paymentTransactionInterface
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PAYMENTERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "generatePaymentTransactionInterfaceFromTestData()"), l_e])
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
    name := "PaymentTransactionInterfaceRequestFactory",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceRequestFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_1", #["TransformInfoInterface"], false, m_getInstance_1), 
        ("generateFromTestData_1", #["TransformInfoInterface"], false, m_generateFromTestData_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentTransactionInterfaceRequestFactory


