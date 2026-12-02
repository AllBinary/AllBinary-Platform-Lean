-- Generated Code Do Not Modify
-- package views.admin.payment.gateway
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GatewayView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_GatewayView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "PaymentGatewayViewAbstract" this "getFormData_1" #[l_request])
    if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.call (<- JR.callInherited this "GatewayView" "getPaymentGatewayPrimaryKey_0" #[]) "getName_0" #[])]) then
        let _ := (<- JR.call (<- JR.callInherited this "GatewayView" "getPaymentGatewayPrimaryKey_0" #[]) "setName_1" #[(<- JR.call (<- JR.callInherited this "GatewayView" "getWeblisketSession_0" #[]) "getPaymentMethod_0" #[])])
        pure ()
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_paymentGatewayInterface : JV := (<- JR.call (<- JR.callStatic "PaymentGatewayEntityFactory" "getInstance_0" #[]) "getPaymentGatewayInterface_2" #[(<- JR.call (<- JR.callInherited this "GatewayView" "getPaymentGatewayPrimaryKey_0" #[]) "getStoreName_0" #[]), (<- JR.call (<- JR.callStatic "BasicPaymentTypeUtil" "getInstance_0" #[]) "get_1" #[(<- JR.call (<- JR.callInherited this "GatewayView" "getPaymentGatewayPrimaryKey_0" #[]) "getName_0" #[])])])
        return (<- JR.call (<- JR.new "PaymentGatewayComponent" #[(<- JR.callInherited this "GatewayView" "getTransformInfoInterface_0" #[]), l_paymentGatewayInterface]) "view_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_GatewayView") "put_4" #[(<- JR.getField (<- JR.getInherited this "GatewayView" "commonStrings") "EXCEPTION"), this, (JV.str "edit()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "PaymentGatewayViewAbstract" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GatewayView",
    javaName := "views.admin.payment.gateway.GatewayView",
    super := "PaymentGatewayViewAbstract",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_GatewayView", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_1", #["HttpServletRequest"], false, m_getFormData_1), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GatewayView


