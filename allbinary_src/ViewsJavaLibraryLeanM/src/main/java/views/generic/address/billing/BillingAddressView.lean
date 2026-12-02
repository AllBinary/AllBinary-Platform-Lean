-- Generated Code Do Not Modify
-- package views.generic.address.billing
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BillingAddressView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_BillingAddressView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getRequest_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "request")


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_formNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "StreetAddressData" "FORM")])
        let _ := (<- JR.call l_formNode "appendChild_1" #[(<- JR.call (<- JR.getField this "streetAddress") "toXmlNode_1" #[l_document])])
        return l_formNode
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XSLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_BillingAddressView") "put_4" #[(<- JR.getField (<- JR.getInherited this "BillingAddressView" "commonStrings") "FAILURE"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "BillingAddressView" "addDomNodeInterface_1" #[this])
    let _ := (<- JR.callInherited this "BillingAddressView" "addDomNodeInterface_1" #[(<- JR.new "StatesView" #[])])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_BillingAddressView") "put_4" #[(<- JR.getField (<- JR.getInherited this "BillingAddressView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "request" (<- JR.call (<- JR.callInherited this "BillingAddressView" "getPageContext_0" #[]) "getRequest_0" #[])
    pure this

initialize JR.registerClass {
    name := "BillingAddressView",
    javaName := "views.generic.address.billing.BillingAddressView",
    super := "HttpStoreComponentView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_BillingAddressView", JV.null), ("request", JV.null), ("streetAddress", JV.null)],
    statics := #[],
    methods := #[
        ("getRequest_0", #[], false, m_getRequest_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BillingAddressView


