-- Generated Code Do Not Modify
-- package views.generic.address.shipping
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ShippingAddressesView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_ShippingAddressesView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getRequest_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "request")


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_billingAddressesNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "ShippingAddressData" "MULTIPLE")])
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "streetAddressList") "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_streetAddress : JV := (<- JR.call (<- JR.getField this "streetAddressList") "get_1" #[l_index])
                let _ := (<- JR.call l_billingAddressesNode "appendChild_1" #[(<- JR.call l_streetAddress "toXmlNode_1" #[l_document])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call l_billingAddressesNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "StreetAddressData" "NUMBEROFADDRESSES"), (<- JR.call (<- JR.new "Integer" #[(<- JR.call (<- JR.getField this "streetAddressList") "size_0" #[])]) "toString_0" #[])])])
        return l_billingAddressesNode
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XSLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ShippingAddressesView") "put_4" #[(<- JR.getField (<- JR.getInherited this "ShippingAddressesView" "commonStrings") "FAILURE"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "ShippingAddressesView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ShippingAddressesView") "put_4" #[(<- JR.getField (<- JR.getInherited this "ShippingAddressesView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    let mut l_httpTransformInfoInterface : JV := (<- JR.callInherited this "ShippingAddressesView" "getTransformInfoInterface_0" #[])
    JR.setField this "request" (<- JR.call (<- JR.call l_httpTransformInfoInterface "getPageContext_0" #[]) "getRequest_0" #[])
    pure this

initialize JR.registerClass {
    name := "ShippingAddressesView",
    javaName := "views.generic.address.shipping.ShippingAddressesView",
    super := "HttpStoreComponentView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_ShippingAddressesView", JV.null), ("request", JV.null), ("streetAddressList", JV.null)],
    statics := #[],
    methods := #[
        ("getRequest_0", #[], false, m_getRequest_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ShippingAddressesView


