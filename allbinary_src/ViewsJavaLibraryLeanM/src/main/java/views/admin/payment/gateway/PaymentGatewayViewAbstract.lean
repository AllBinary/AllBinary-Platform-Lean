-- Generated Code Do Not Modify
-- package views.admin.payment.gateway
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentGatewayViewAbstract

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let mut l_storeName : JV := (<- JR.call (<- JR.callInherited this "PaymentGatewayViewAbstract" "getWeblisketSession_0" #[]) "getStoreName_0" #[])
    let mut l_gatewayName : JV := (<- JR.call l_request "getParameter_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[])])
    let _ := (<- JR.call this "setPaymentGatewayPrimaryKey_1" #[(<- JR.new "PaymentGatewayPrimaryKey" #[l_storeName, l_gatewayName])])
    pure JV.null


def m_getPaymentGatewayPrimaryKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "paymentGatewayPrimaryKey")


def m_setPaymentGatewayPrimaryKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentGatewayPrimaryKey : JV := (JR.arg jargs 0)
    JR.setField this "paymentGatewayPrimaryKey" l_paymentGatewayPrimaryKey
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "TransformInfoHttpComposite" this #[l_transformInfoInterface]
    let _ <- jfields this
    let _ := (<- JR.call this "getFormData_1" #[(<- JR.call (<- JR.callInherited this "PaymentGatewayViewAbstract" "getPageContext_0" #[]) "getRequest_0" #[])])
    pure this

initialize JR.registerClass {
    name := "PaymentGatewayViewAbstract",
    javaName := "views.admin.payment.gateway.PaymentGatewayViewAbstract",
    super := "TransformInfoHttpComposite",
    interfaces := #[],
    isInterface := false,
    fields := #[("paymentGatewayPrimaryKey", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_1", #["HttpServletRequest"], false, m_getFormData_1), 
        ("getPaymentGatewayPrimaryKey_0", #[], false, m_getPaymentGatewayPrimaryKey_0), 
        ("setPaymentGatewayPrimaryKey_1", #["PaymentGatewayPrimaryKey"], false, m_setPaymentGatewayPrimaryKey_1), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentGatewayViewAbstract


