-- Generated Code Do Not Modify
-- package views.generic.order
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OrderView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_OrderView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderData" "ID")])
    if JR.truth (<- JR.eq l_id JV.null) then
        l_id := (<- JR.call (<- JR.call (<- JR.callInherited this "OrderView" "getWeblisketSession_0" #[]) "getOrder_0" #[]) "getId_0" #[])
        pure ()
    JR.setField this "order" (<- JR.new "Order" #[(<- JR.new "Basket" #[])])
    let _ := (<- JR.call (<- JR.getField this "order") "setId_1" #[l_id])
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_orderHistoryNode : JV := (<- JR.call (<- JR.getField this "orderHistory") "toXmlNode_1" #[l_document])
        let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.call (<- JR.getField this "orderHistory") "getPaymentMethod_0" #[])])
        let _ := (<- JR.call l_orderHistoryNode "appendChild_1" #[(<- JR.call (<- JR.getField this "basketReview") "toXmlNode_1" #[l_document])])
        let _ := (<- JR.call l_node "appendChild_1" #[l_orderHistoryNode])
        return l_node
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XSLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_OrderView") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderView" "commonStrings") "FAILURE"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "OrderView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_OrderView") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "request" (<- JR.call (<- JR.callInherited this "OrderView" "getPageContext_0" #[]) "getRequest_0" #[])
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this

initialize JR.registerClass {
    name := "OrderView",
    javaName := "views.generic.order.OrderView",
    super := "HttpStoreComponentView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_OrderView", JV.null), ("request", JV.null), ("order", JV.null), ("orderHistory", JV.null), ("basketReview", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OrderView


