-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.order.status
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OrderStatusEmail

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "notifyStoreAdmin_0" #[])
    let _ := (<- JR.call this "notifyUser_0" #[])
    pure JV.null


def m_notifyStoreAdmin_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Order Email"), this, (JV.str "emailStoreAdmin")])
            pure ()
        let mut l_adminEmailSubject : JV := (<- JR.concat (<- JR.concat (JV.str "Order ") (<- JR.call (<- JR.getField this "orderHistory") "getStatus_0" #[])) (JV.str " Attempt"))
        let mut l_adminEmailTextBody : JV := (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Order attempt: ") (<- JR.call (<- JR.getField this "orderHistory") "getId_0" #[])) (JV.str " Preprocessing by: ")) (<- JR.call (<- JR.getField this "user") "getUserName_0" #[]))
        let mut l_adminBasicEmailInfo : JV := (<- JR.new "AdminEmailInfo" #[l_adminEmailSubject, l_adminEmailTextBody])
        let mut l_storeAdminBasicEmailInfo : JV := (<- JR.new "StoreEmailInfo" #[(<- JR.getField this "storeFrontInterface"), l_adminEmailSubject, l_adminEmailTextBody])
        let mut l_storeAdminEmailInfo : JV := (<- JR.new "EmailInfo" #[l_storeAdminBasicEmailInfo])
        let mut l_adminEmailInfo : JV := (<- JR.new "EmailInfo" #[l_adminBasicEmailInfo])
        let mut l_userEmailEventNameData : JV := (<- JR.callStatic "UserEmailEventNameData" "getInstance_1" #[(<- JR.call (<- JR.getField this "orderHistory") "getStatus_0" #[])])
        let mut l_adminUserEmailEventHandler : JV := (<- JR.call (<- JR.callStatic "AdminUserEmailEventHandlerSingletons" "getInstance_0" #[]) "getInstance_2" #[(<- JR.getField this "abeClientInformation"), l_userEmailEventNameData])
        let mut l_storeAdminUserEmailEventHandler : JV := (<- JR.call (<- JR.callStatic "StoreAdminUserEmailEventHandlerSingletons" "getInstance_0" #[]) "getInstance_3" #[l_userEmailEventNameData, (<- JR.getField this "abeClientInformation"), (<- JR.getField this "storeFrontInterface")])
        let _ := (<- JR.call l_storeAdminUserEmailEventHandler "receiveEmailInfo_2" #[l_userEmailEventNameData, l_storeAdminEmailInfo])
        let _ := (<- JR.call l_adminUserEmailEventHandler "receiveEmailInfo_2" #[l_userEmailEventNameData, l_adminEmailInfo])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "emailAdmin"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_notifyUser_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Email User"), this, (JV.str "notifyUser()")])
            pure ()
        let mut l_subject : JV := (<- JR.concat (<- JR.concat (JV.str "Order ") (<- JR.call (<- JR.getField this "orderHistory") "getStatus_0" #[])) (JV.str " Attempt"))
        let mut l_textBody : JV := (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Order attempt: ") (<- JR.call (<- JR.getField this "orderHistory") "getId_0" #[])) (JV.str " Preprocessing by: ")) (<- JR.call (<- JR.getField this "user") "getUserName_0" #[]))
        let mut l_basicEmailInfo : JV := (<- JR.new "StoreEmailInfo" #[(<- JR.getField this "storeFrontInterface"), l_subject, l_textBody])
        let mut l_emailInfo : JV := (<- JR.new "EmailInfo" #[l_basicEmailInfo])
        let mut l_userEmailEventNameData : JV := (<- JR.callStatic "UserEmailEventNameData" "getInstance_1" #[(<- JR.call (<- JR.getField this "orderHistory") "getStatus_0" #[])])
        let mut l_userEmailEventHandler : JV := (<- JR.call (<- JR.callStatic "UserEmailEventHandlerSingletons" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getField this "abeClientInformation"), l_userEmailEventNameData, (<- JR.getField this "user")])
        let _ := (<- JR.call l_userEmailEventHandler "receiveEmailInfo_2" #[l_userEmailEventNameData, l_emailInfo])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "notifyUser"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_orderHistory : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "abeClientInformation" l_abeClientInformation
    JR.setField this "orderHistory" l_orderHistory
    let mut l_storeName : JV := (<- JR.call l_orderHistory "getStoreName_0" #[])
    JR.setField this "storeFrontInterface" (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[l_storeName])
    JR.setField this "user" (<- JR.call (<- JR.callStatic "UserEntityFactory" "getInstance_0" #[]) "getUser_1" #[(<- JR.call l_orderHistory "getUserName_0" #[])])
    pure this

initialize JR.registerClass {
    name := "OrderStatusEmail",
    javaName := "org.allbinary.business.user.commerce.inventory.order.status.OrderStatusEmail",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("abeClientInformation", JV.null), ("orderHistory", JV.null), ("storeFrontInterface", JV.null), ("user", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("notifyStoreAdmin_0", #[], false, m_notifyStoreAdmin_0), 
        ("notifyUser_0", #[], false, m_notifyUser_0), 
        ("jinit_2", #["AbeClientInformationInterface", "OrderHistory"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OrderStatusEmail


