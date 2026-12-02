-- Generated Code Do Not Modify
-- package views.generic.order.history
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OrderHistoryView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_OrderHistoryView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "OrderData" "ORDERS")])
        let mut l_orderHistoryEntity : JV := (<- JR.new "OrderHistoryEntity" #[])
        let mut l_orderReviewVector : JV := (<- JR.call l_orderHistoryEntity "getOrders_1" #[(<- JR.call (<- JR.callInherited this "OrderHistoryView" "getWeblisketSession_0" #[]) "getUserName_0" #[])])
        let mut l_size : JV := (JR.asI (<- JR.call l_orderReviewVector "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_orderHistory : JV := (<- JR.call l_orderReviewVector "get_1" #[l_index])
                let mut l_orderHistoryNode : JV := (<- JR.call l_orderHistory "toXmlNode_1" #[l_document])
                let mut l_orderNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.call l_orderHistory "getPaymentMethod_0" #[])])
                let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_orderHistory "toXmlNode_1" #[l_document])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_OrderHistoryView") "putF_3" #[(JV.str "Attempt to View a users order history"), this, (JV.str "view")])
            pure ()
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "OrderHistoryData" "PREPROCESSINGNAME"), (<- JR.getStatic "OrderHistoryData" "PREPROCESSING")])])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "OrderHistoryData" "PROCESSINGNAME"), (<- JR.getStatic "OrderHistoryData" "PROCESSING")])])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "OrderHistoryData" "CANCELLEDNAME"), (<- JR.getStatic "OrderHistoryData" "CANCELLED")])])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "OrderHistoryData" "PARTIALLYSHIPPEDNAME"), (<- JR.getStatic "OrderHistoryData" "PARTIALLYSHIPPED")])])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "OrderHistoryData" "SHIPPEDNAME"), (<- JR.getStatic "OrderHistoryData" "SHIPPED")])])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "GLOBALS2" "VIEWNAME"), (<- JR.getStatic "GLOBALS2" "VIEW")])])
        return l_node
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XSLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_OrderHistoryView") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryView" "commonStrings") "FAILURE"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "OrderHistoryView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_OrderHistoryView") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "request" (<- JR.call (<- JR.callInherited this "OrderHistoryView" "getPageContext_0" #[]) "getRequest_0" #[])
    JR.setField this "preprocessing" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "PREPROCESSINGNAME")])
    JR.setField this "shipped" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "SHIPPEDNAME")])
    JR.setField this "partiallyShipped" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "PARTIALLYSHIPPEDNAME")])
    JR.setField this "processing" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "PROCESSINGNAME")])
    JR.setField this "cancelled" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "CANCELLEDNAME")])
    pure this

initialize JR.registerClass {
    name := "OrderHistoryView",
    javaName := "views.generic.order.history.OrderHistoryView",
    super := "HttpStoreComponentView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_OrderHistoryView", JV.null), ("request", JV.null), ("shipped", JV.null), ("partiallyShipped", JV.null), ("processing", JV.null), ("preprocessing", JV.null), ("cancelled", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OrderHistoryView


