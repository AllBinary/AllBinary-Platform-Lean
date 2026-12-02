-- Generated Code Do Not Modify
-- package views.admin.payment.gateway
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentGatewayComponent

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_PaymentGatewayComponent" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentType : JV := (<- JR.call (<- JR.callStatic "BasicPaymentTypeUtil" "getInstance_0" #[]) "get_1" #[(<- JR.call (<- JR.getField this "paymentGatewayInterface") "getName_0" #[])])
    let mut l_paymentGatewayDomNodeFactoryInterface : JV := (<- JR.call l_paymentType "getPaymentGatewayDomNodeFactoryInterface_0" #[])
    let mut l_domNodeInterface : JV := (<- JR.call l_paymentGatewayDomNodeFactoryInterface "getInstance_1" #[(<- JR.getField this "paymentGatewayInterface")])
    let _ := (<- JR.callInherited this "PaymentGatewayComponent" "addDomNodeInterface_1" #[l_domNodeInterface])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to view payment gateway")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentGatewayComponent") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewayComponent" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_paymentGatewayInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "paymentGatewayInterface" l_paymentGatewayInterface
    pure this

initialize JR.registerClass {
    name := "PaymentGatewayComponent",
    javaName := "views.admin.payment.gateway.PaymentGatewayComponent",
    super := "HttpStoreComponentView",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_PaymentGatewayComponent", JV.null), ("paymentGatewayInterface", JV.null)],
    statics := #[],
    methods := #[
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_2", #["TransformInfoInterface", "PaymentGatewayInterface"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentGatewayComponent


