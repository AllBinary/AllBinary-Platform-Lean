-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OrderHistoryRequestHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "id" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderData" "ID")])
    JR.setField this "groupId" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "ShippingMethodData" "GROUP")])
    JR.setField this "status" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "STATUS")])
    pure JV.null


def m_setOrderStatus_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.ne (<- JR.call (<- JR.getField this "groupId") "compareTo_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")]) (JV.int 0)) then
            if JR.truth (<- JR.call (<- JR.callStatic "OrderItemsEntityFactory" "getInstance_0" #[]) "isEverythingShipped_1" #[(<- JR.getField this "id")]) then
                JR.setField this "status" (<- JR.getStatic "OrderHistoryData" "SHIPPED")
                pure ()
            else
                JR.setField this "status" (<- JR.getStatic "OrderHistoryData" "PARTIALLYSHIPPED")
                pure ()
            pure ()
        let mut l_success : JV := (<- JR.concat (JV.str "Status successfully set to: ") (<- JR.getField this "status"))
        let _ := (<- JR.call (<- JR.callStatic "OrderHistoryEntityFactory" "getInstance_0" #[]) "setStatus_2" #[(<- JR.getField this "id"), (<- JR.getField this "status")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Success"), this, (JV.str "setOrderStatus()")])
            pure ()
        return l_success
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to set order status")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "setOrderStatus()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_setOrderStatus_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_newStatus : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.eq l_newStatus JV.null) then
            l_newStatus := (<- JR.getField this "status")
            pure ()
        let mut l_success : JV := (<- JR.concat (JV.str "Status successfully set to: ") l_newStatus)
        let _ := (<- JR.call (<- JR.callStatic "OrderHistoryEntityFactory" "getInstance_0" #[]) "setStatus_2" #[(<- JR.getField this "id"), l_newStatus])
        let mut l_orderHistory : JV := (<- JR.call (<- JR.callStatic "OrderHistoryEntityFactory" "getInstance_0" #[]) "getOrder_1" #[(<- JR.getField this "id")])
        let _ := (<- JR.call (<- JR.new "OrderStatusEmail" #[(<- JR.getField this "abeClientInformation"), l_orderHistory]) "process_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Success"), this, (JV.str "setOrderStatus()")])
            pure ()
        return l_success
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to view order table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "setOrderStatus(newStatus)"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TagHelper" this #[]
    let _ <- jfields this
    JR.setField this "request" (<- JR.call l_pageContext "getRequest_0" #[])
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this

initialize JR.registerClass {
    name := "OrderHistoryRequestHelper",
    javaName := "admin.taghelpers.OrderHistoryRequestHelper",
    super := "TagHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("abeClientInformation", JV.null), ("request", JV.null), ("id", JV.null), ("groupId", JV.null), ("status", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("setOrderStatus_0", #[], false, m_setOrderStatus_0), 
        ("setOrderStatus_1", #["String"], false, m_setOrderStatus_1), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OrderHistoryRequestHelper


