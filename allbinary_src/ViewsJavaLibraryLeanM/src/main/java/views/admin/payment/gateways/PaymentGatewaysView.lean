-- Generated Code Do Not Modify
-- package views.admin.payment.gateways
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentGatewaysView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_PaymentGatewaysView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_storeName : JV := (<- JR.call (<- JR.callInherited this "PaymentGatewaysView" "getTransformInfoInterface_0" #[]) "getStoreName_0" #[])
        let mut l_paymentGatewaysNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "PaymentGatewaysData" "NAME")])
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "paymentGatewayVector") "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_paymentType : JV := (<- JR.call (<- JR.getField this "paymentGatewayVector") "get_1" #[l_index])
                let mut l_hashMap : JV := (<- JR.call l_paymentType "toHashMap_0" #[])
                let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "DEFAULT"), (<- JR.call (<- JR.call (<- JR.call (<- JR.callStatic "PaymentTypeUtil" "getInstance_0" #[]) "getDefault_1" #[l_storeName]) "getBasicPaymentType_0" #[]) "getName_0" #[])])
                let mut l_paymentGatewayNode : JV := (<- JR.callStatic "ModDomHelper" "createNodeWithValueNodes_3" #[l_document, (<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[]), l_hashMap])
                let _ := (<- JR.call l_paymentGatewaysNode "appendChild_1" #[l_paymentGatewayNode])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_paymentGatewaysNode
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XSLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentGatewaysView") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewaysView" "commonStrings") "FAILURE"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "PaymentGatewaysView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to view payment gateways")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentGatewaysView") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentGatewaysView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_gatewayVector : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "paymentGatewayVector" l_gatewayVector
    pure this

initialize JR.registerClass {
    name := "PaymentGatewaysView",
    javaName := "views.admin.payment.gateways.PaymentGatewaysView",
    super := "HttpStoreComponentView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_PaymentGatewaysView", JV.null), ("paymentGatewayVector", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_2", #["TransformInfoInterface", "BasicArrayList"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentGatewaysView


