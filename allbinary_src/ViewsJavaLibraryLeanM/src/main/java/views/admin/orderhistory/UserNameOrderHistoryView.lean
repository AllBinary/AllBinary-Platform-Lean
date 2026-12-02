-- Generated Code Do Not Modify
-- package views.admin.orderhistory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserNameOrderHistoryView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_UserNameOrderHistoryView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "ON" (JV.str "on")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "UserNameOrderHistoryView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_UserNameOrderHistoryView") "put_4" #[(<- JR.getField (<- JR.getInherited this "UserNameOrderHistoryView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "OrderData" "ORDERS")])
        let mut l_orderHistoryEntity : JV := (<- JR.new "OrderHistoryEntity" #[])
        let mut l_orderReviewVector : JV := (<- JR.call l_orderHistoryEntity "getOrders_1" #[(<- JR.getField this "userName")])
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
            let _ := (<- JR.call (<- JR.getField this "logUtil_UserNameOrderHistoryView") "putF_3" #[(JV.str "Attempt to View a users order history"), this, (JV.str "view")])
            pure ()
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "OrderHistoryData" "PREPROCESSINGNAME"), (<- JR.getStatic "OrderHistoryData" "PREPROCESSING")])])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "OrderHistoryData" "PROCESSINGNAME"), (<- JR.getStatic "OrderHistoryData" "PROCESSING")])])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "OrderHistoryData" "CANCELLEDNAME"), (<- JR.getStatic "OrderHistoryData" "CANCELLED")])])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "OrderHistoryData" "PARTIALLYSHIPPEDNAME"), (<- JR.getStatic "OrderHistoryData" "PARTIALLYSHIPPED")])])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "OrderHistoryData" "SHIPPEDNAME"), (<- JR.getStatic "OrderHistoryData" "SHIPPED")])])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "GLOBALS2" "VIEWNAME"), (<- JR.getStatic "GLOBALS2" "VIEW")])])
        return l_node
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XSLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_UserNameOrderHistoryView") "put_4" #[(<- JR.getField (<- JR.getInherited this "UserNameOrderHistoryView" "commonStrings") "FAILURE"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            return JV.null
        else
            throw jex1
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_UserNameOrderHistoryView") "putF_3" #[(JV.str "Started"), this, (<- JR.getField (<- JR.getInherited this "UserNameOrderHistoryView" "commonStrings") "IS_VALID")])
        pure ()
    if JR.truth (<- JR.eq (<- JR.call (<- JR.callStatic "UserName" "getInstance_0" #[]) "isValid_1" #[(<- JR.getField this "userName")]) (JV.bool true)) then
        return (JV.bool true)
    return (JV.bool false)


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "userName") JV.null) then
        return (JV.str "No User Name Specified<br />")
    if JR.truth (<- JR.eq (<- JR.call (<- JR.callStatic "UserName" "getInstance_0" #[]) "isValid_1" #[(<- JR.getField this "userName")]) (JV.bool false)) then
        return (JV.str "Invalid User Name<br />")
    return (JV.str "Unknown Error<br />")


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "HttpStoreComponentView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "request" (<- JR.call (<- JR.callInherited this "UserNameOrderHistoryView" "getPageContext_0" #[]) "getRequest_0" #[])
    JR.setField this "userName" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "UserData" "USERNAME")])
    JR.setField this "preprocessing" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "PREPROCESSINGNAME")])
    JR.setField this "shipped" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "SHIPPEDNAME")])
    JR.setField this "partiallyShipped" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "PARTIALLYSHIPPEDNAME")])
    JR.setField this "processing" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "PROCESSINGNAME")])
    JR.setField this "cancelled" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "CANCELLEDNAME")])
    pure this

initialize JR.registerClass {
    name := "UserNameOrderHistoryView",
    javaName := "views.admin.orderhistory.UserNameOrderHistoryView",
    super := "HttpStoreComponentView",
    interfaces := #["ValidationComponentInterface", "DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_UserNameOrderHistoryView", JV.null), ("request", JV.null), ("userName", JV.null), ("shipped", JV.null), ("partiallyShipped", JV.null), ("processing", JV.null), ("preprocessing", JV.null), ("cancelled", JV.null), ("ON", JV.null)],
    statics := #[],
    methods := #[
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserNameOrderHistoryView


