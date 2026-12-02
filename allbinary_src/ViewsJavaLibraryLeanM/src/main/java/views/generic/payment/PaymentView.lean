-- Generated Code Do Not Modify
-- package views.generic.payment
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_PaymentView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_paymentNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "PaymentData" "PAYMENT")])
        let _ := (<- JR.call l_document "appendChild_1" #[l_paymentNode])
        let mut l_paymentVector : JV := (<- JR.call (<- JR.call (<- JR.callStatic "PaymentEntityFactory" "getInstance_0" #[]) "getPaymentEntityInstance_0" #[]) "get_1" #[(<- JR.call (<- JR.callInherited this "PaymentView" "getWeblisketSession_0" #[]) "getUserName_0" #[])])
        let mut l_size : JV := (JR.asI (<- JR.call l_paymentVector "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_payment : JV := (<- JR.call l_paymentVector "get_1" #[l_index])
                let _ := (<- JR.call l_paymentNode "appendChild_1" #[(<- JR.call l_payment "toXmlNode_1" #[l_document])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_paymentNode
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentView") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentView" "commonStrings") "FAILURE"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "PaymentView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to view Payment")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentView") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PaymentView",
    javaName := "views.generic.payment.PaymentView",
    super := "HttpStoreComponentView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_PaymentView", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentView


