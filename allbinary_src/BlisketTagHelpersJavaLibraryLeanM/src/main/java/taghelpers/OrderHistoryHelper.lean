-- Generated Code Do Not Modify
-- package taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OrderHistoryHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "id" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderData" "ID")])
    JR.setField this "groupId" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "ShippingMethodData" "GROUP")])
    if JR.truth (<- JR.eq (<- JR.getField this "newStatus") JV.null) then
        JR.setField this "newStatus" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "STATUS")])
        pure ()
    pure JV.null


def m_setOrderStatus_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (<- JR.concat (JV.str "Status successfully set to: ") (<- JR.getField this "status"))
        let mut l_orderReviewInterface : JV := (<- JR.callStatic "OrderHistoryFactory" "getInstance_1" #[(<- JR.getField this "id")])
        let mut l_status : JV := (<- JR.call l_orderReviewInterface "getStatus_0" #[])
        if JR.truth (<- JR.eq (<- JR.call l_status "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "CANCELLED")]) (JV.int 0)) then
            return (<- JR.concat (<- JR.concat (JV.str "Order ") (<- JR.getField this "id")) (JV.str " Already Cancelled<br/>"))
        else
            if JR.truth (<- JR.eq (<- JR.call l_status "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "SHIPPED")]) (JV.int 0)) then
                return (<- JR.concat (<- JR.concat (JV.str "Order ") (<- JR.getField this "id")) (JV.str " Already Shipped. You can't cancel a shipped order.<br/>"))
            else
                if JR.truth (<- JR.eq (<- JR.call l_status "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "PREPROCESSING")]) (JV.int 0)) then
                    return (<- JR.concat (<- JR.concat (JV.str "Order ") (<- JR.getField this "id")) (JV.str " has been cancelled.<br/>"))
                else
                    if JR.truth (<- JR.eq (<- JR.call l_status "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "PARTIALLYSHIPPED")]) (JV.int 0)) then
                        return (<- JR.concat (<- JR.concat (JV.str "Order ") (<- JR.getField this "id")) (JV.str " Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>"))
                    else
                        if JR.truth (<- JR.eq (<- JR.call l_status "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "PROCESSING")]) (JV.int 0)) then
                            let mut l_orderHistoryEntityInterface : JV := (<- JR.callStatic "OrderHistoryEntityFactory" "getInstance_0" #[])
                            let _ := (<- JR.call l_orderHistoryEntityInterface "setStatus_2" #[(<- JR.getField this "id"), (<- JR.getField this "newStatus")])
                            return (<- JR.concat (<- JR.concat (JV.str "Order ") (<- JR.getField this "id")) (JV.str " has been cancelled.<br/>"))
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "setOrderStatus()")])
            pure ()
        return (JV.str "Error Setting Order Status")
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to set order status")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryHelper" "commonStrings") "EXCEPTION"), this, (JV.str "setOrderStatus()"), l_e])
                pure ()
            return (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat l_error (JV.str "<br/>")) (JV.str "Exception: ")) l_e) (JV.str "<br/>"))
        else
            throw jex0
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_propertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TagHelper" this #[]
    let _ <- jfields this
    JR.setField this "propertiesHashMap" l_propertiesHashMap
    JR.setField this "pageContext" l_pageContext
    JR.setField this "request" (<- JR.call l_pageContext "getRequest_0" #[])
    let mut l_storeName : JV := (<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    JR.setField this "newStatus" (<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getStatic "OrderHistoryData" "STATUS")])
    if JR.truth (<- JR.ne l_storeName JV.null) then
        JR.setField this "storeFrontInterface" (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[l_storeName])
        pure ()
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this

initialize JR.registerClass {
    name := "OrderHistoryHelper",
    javaName := "taghelpers.OrderHistoryHelper",
    super := "TagHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("weblisketSession", JV.null), ("storeFrontInterface", JV.null), ("propertiesHashMap", JV.null), ("pageContext", JV.null), ("request", JV.null), ("streetAddress", JV.null), ("id", JV.null), ("groupId", JV.null), ("status", JV.null), ("newStatus", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("setOrderStatus_0", #[], false, m_setOrderStatus_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OrderHistoryHelper


