-- Generated Code Do Not Modify
-- package views.admin.payment.gateways
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SelectExistingView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_SelectExistingView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_paymentGatewayEntityInterface : JV := (<- JR.callStatic "PaymentGatewayEntityFactory" "getInstance_0" #[])
        let mut l_existingGateways : JV := (<- JR.call l_paymentGatewayEntityInterface "findPaymentTypeVectorByStore_1" #[(<- JR.call (<- JR.callInherited this "SelectExistingView" "getPaymentGatewayPrimaryKey_0" #[]) "getStoreName_0" #[])])
        return (<- JR.call (<- JR.new "PaymentGatewaysView" #[(<- JR.callInherited this "SelectExistingView" "getTransformInfoInterface_0" #[]), l_existingGateways]) "view_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_SelectExistingView") "put_4" #[(<- JR.getField (<- JR.getInherited this "SelectExistingView" "commonStrings") "EXCEPTION"), this, (JV.str "view"), l_e])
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
    name := "SelectExistingView",
    javaName := "views.admin.payment.gateways.SelectExistingView",
    super := "PaymentGatewayViewAbstract",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_SelectExistingView", JV.null)],
    statics := #[],
    methods := #[
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SelectExistingView


