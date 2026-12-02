-- Generated Code Do Not Modify
-- package views.generic.shipping
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ShippingMethodsView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_ShippingMethodsView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_shippingMethodsNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "ShippingMethodsData" "SHIPPINGMETHODSORDERSUMMARIES")])
        let mut l_order : JV := (<- JR.call (<- JR.callInherited this "ShippingMethodsView" "getWeblisketSession_0" #[]) "getOrder_0" #[])
        let mut l_basket : JV := (<- JR.call (<- JR.call (<- JR.callInherited this "ShippingMethodsView" "getWeblisketSession_0" #[]) "getOrder_0" #[]) "getBasket_0" #[])
        let mut l_shippingAddressesEntityInterface : JV := (<- JR.call (<- JR.callStatic "ShippingAddressesEntityFactory" "getInstance_0" #[]) "getInstance_1" #[(<- JR.call (<- JR.callInherited this "ShippingMethodsView" "getWeblisketSession_0" #[]) "getUserName_0" #[])])
        let mut l_streetAddress : JV := (<- JR.call l_shippingAddressesEntityInterface "getDefault_0" #[])
        let mut l_shippingVector : JV := (<- JR.call (<- JR.getField this "shippingMethods") "get_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.call l_shippingVector "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_shippingMethodNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "ShippingMethodsData" "SHIPPINGMETHODORDERSUMMARY")])
                let mut l_shipping : JV := (<- JR.call l_shippingVector "get_1" #[l_index])
                let mut l_shippingView : JV := l_shipping
                let _ := (<- JR.call l_shippingMethodNode "appendChild_1" #[(<- JR.call l_shippingView "toXmlNode_1" #[l_document])])
                let mut l_shippingCost : JV := (<- JR.call l_shipping "getCost_1" #[l_order])
                let mut l_subTotal : JV := (<- JR.call l_basket "getSubTotal_0" #[])
                let mut l_taxRate : JV := (<- JR.call (<- JR.call (<- JR.callStatic "TaxFactory" "getInstance_0" #[]) "getInstance_2" #[(<- JR.getInherited this "ShippingMethodsView" "abeClientInformation"), (<- JR.getField this "storeFrontInterface")]) "getTaxRate_2" #[l_streetAddress, (<- JR.getField this "storeFrontInterface")])
                let mut l_tax : JV := (<- JR.new "Money" #[])
                let mut l_total : JV := (<- JR.new "Money" #[])
                let _ := (<- JR.call l_total "add_1" #[(<- JR.call l_shippingCost "toString_0" #[])])
                let _ := (<- JR.call l_total "add_1" #[(<- JR.call l_subTotal "toString_0" #[])])
                let _ := (<- JR.call l_tax "add_1" #[(<- JR.call l_total "toString_0" #[])])
                let _ := (<- JR.call l_tax "multiply_1" #[l_taxRate])
                let _ := (<- JR.call l_total "add_1" #[(<- JR.call l_tax "toString_0" #[])])
                let _ := (<- JR.call l_shippingMethodNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "ShippingMethodsData" "SHIPPINGCOST"), (<- JR.call l_shippingCost "toString_0" #[])])])
                let _ := (<- JR.call l_shippingMethodNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "ShippingMethodsData" "TAXRATE"), (<- JR.call l_taxRate "toString_0" #[])])])
                let _ := (<- JR.call l_shippingMethodNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "ShippingMethodsData" "SUBTOTAL"), (<- JR.call l_subTotal "toString_0" #[])])])
                let _ := (<- JR.call l_shippingMethodNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "ShippingMethodsData" "TAX"), (<- JR.call l_tax "toString_0" #[])])])
                let _ := (<- JR.call l_shippingMethodNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "ShippingMethodsData" "TOTAL"), (<- JR.call l_total "toString_0" #[])])])
                let _ := (<- JR.call l_shippingMethodNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "DEFAULT"), (<- JR.call (<- JR.call (<- JR.getField this "shippingMethods") "getDefault_0" #[]) "getName_0" #[])])])
                let _ := (<- JR.call l_shippingMethodsNode "appendChild_1" #[l_shippingMethodNode])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_shippingMethodsNode
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XSLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ShippingMethodsView") "put_4" #[(<- JR.getField (<- JR.getInherited this "ShippingMethodsView" "commonStrings") "FAILURE"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "ShippingMethodsView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to view ShippingMethods")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ShippingMethodsView") "put_4" #[(<- JR.getField (<- JR.getInherited this "ShippingMethodsView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "storeFrontInterface" (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call (<- JR.callInherited this "ShippingMethodsView" "getTransformInfoInterface_0" #[]) "getStoreName_0" #[])])
    JR.setField this "shippingMethods" (<- JR.new "ShippingMethods" #[(<- JR.getInherited this "ShippingMethodsView" "abeClientInformation"), (<- JR.getField this "storeFrontInterface")])
    pure this

initialize JR.registerClass {
    name := "ShippingMethodsView",
    javaName := "views.generic.shipping.ShippingMethodsView",
    super := "HttpStoreComponentView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_ShippingMethodsView", JV.null), ("shippingMethods", JV.null), ("storeFrontInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ShippingMethodsView


