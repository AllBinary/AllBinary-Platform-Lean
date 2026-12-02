-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontsRequestHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "storeName" (<- JR.call (<- JR.getField this "weblisketSession") "getStoreName_0" #[])
    JR.setField this "modifyingStoreFrontInterface" (<- JR.new "StoreFront" #[(<- JR.getField this "request")])
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Updated Successfully")
        let mut l_hashMapData : JV := (<- JR.call (<- JR.getField this "modifyingStoreFrontInterface") "toHashMap_0" #[])
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "StoreFrontsEntityFactory" "getInstance_0" #[]) "getStoreFrontsEntityInstance_0" #[]) "update_1" #[l_hashMapData])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "update()")])
            pure ()
        return l_success
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to update storefronts table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreFrontsRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "update()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_sendStoreCreatedEmails_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeManagerEmailSubject : JV := (<- JR.concat (JV.str "Store Manager Nofification For Store: ") (<- JR.call (<- JR.getField this "modifyingStoreFrontInterface") "getName_0" #[]))
    let mut l_adminEmailSubject : JV := (<- JR.concat (JV.str "Admin Notification For Store: ") (<- JR.call (<- JR.getField this "modifyingStoreFrontInterface") "getName_0" #[]))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Store Created: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "modifyingStoreFrontInterface") "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\n\n")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Click here for the Admin Interface:\n")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "modifyingStoreFrontInterface") "getCurrentHomeHostName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "/admin/login.jsp\n\n")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Goto Your Store:\n")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "modifyingStoreFrontInterface") "getCurrentHomeHostName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "modifyingStoreFrontInterface") "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "/index.jsp")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\n\n")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "UserName: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[])])
    let mut l_adminEmailTextBody : JV := (<- JR.call l_stringBuffer "toString_0" #[])
    let mut l_adminBasicEmailInfo : JV := (<- JR.new "AdminEmailInfo" #[l_adminEmailSubject, l_adminEmailTextBody])
    let mut l_storeAdminBasicEmailInfo : JV := (<- JR.new "StoreEmailInfo" #[(<- JR.getField this "modifyingStoreFrontInterface"), l_storeManagerEmailSubject, l_adminEmailTextBody])
    let mut l_storeAdminEmailInfo : JV := (<- JR.new "EmailInfo" #[l_storeAdminBasicEmailInfo])
    let mut l_adminEmailInfo : JV := (<- JR.new "EmailInfo" #[l_adminBasicEmailInfo])
    let mut l_adminUserEmailEventHandler : JV := (<- JR.call (<- JR.callStatic "AdminUserEmailEventHandlerSingletons" "getInstance_0" #[]) "getInstance_2" #[(<- JR.getField this "abeClientInformation"), (<- JR.getStatic "UserEmailEventNameData" "STORECREATED")])
    let mut l_storeAdminUserEmailEventHandler : JV := (<- JR.call (<- JR.callStatic "StoreAdminUserEmailEventHandlerSingletons" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getStatic "UserEmailEventNameData" "STORECREATED"), (<- JR.getField this "abeClientInformation"), (<- JR.getField this "modifyingStoreFrontInterface")])
    let _ := (<- JR.call l_storeAdminUserEmailEventHandler "receiveEmailInfo_2" #[(<- JR.getStatic "UserEmailEventNameData" "STORECREATED"), l_storeAdminEmailInfo])
    let _ := (<- JR.call l_adminUserEmailEventHandler "receiveEmailInfo_2" #[(<- JR.getStatic "UserEmailEventNameData" "STORECREATED"), l_adminEmailInfo])
    pure JV.null


def m_install_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Intall StoreFront Successfully: ")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call (<- JR.call (<- JR.getField this "portion") "getCurrent_0" #[]) "intValue_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " of ")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call (<- JR.call (<- JR.getField this "portion") "getTotal_0" #[]) "intValue_0" #[])])
        let mut l_success : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        let _ := (<- JR.call (<- JR.getField this "modifyingStoreFrontInterface") "install_2" #[(<- JR.call (<- JR.call (<- JR.getField this "portion") "getCurrent_0" #[]) "intValue_0" #[]), (<- JR.call (<- JR.call (<- JR.getField this "portion") "getTotal_0" #[]) "intValue_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "install()")])
            pure ()
        return l_success
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to Install storefront")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreFrontsRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "install()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_insert_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Added Successfully")
        let mut l_values : JV := (<- JR.call (<- JR.getField this "modifyingStoreFrontInterface") "toVector_0" #[])
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "StoreFrontsEntityFactory" "getInstance_0" #[]) "getStoreFrontsEntityInstance_0" #[]) "insert_1" #[l_values])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "insert()")])
            pure ()
        return l_success
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to add storefront")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreFrontsRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "insert()"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def m_delete_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Delete Successfully")
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "StoreFrontsEntityFactory" "getInstance_0" #[]) "getStoreFrontsEntityInstance_0" #[]) "delete_1" #[(<- JR.getField this "storeName")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "delete()")])
            pure ()
        return l_success
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let mut l_error : JV := (JV.str "Failed to delete storefronts table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreFrontsRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "delete()"), l_e])
                pure ()
            return l_error
        else
            throw jex3
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "ModifyTable" this #[]
    let _ <- jfields this
    JR.setField this "pageContext" l_pageContext
    JR.setField this "request" (<- JR.call l_pageContext "getRequest_0" #[])
    JR.setField this "weblisketSession" (<- JR.new "WeblisketSession" #[l_hashMap, l_pageContext])
    JR.setField this "portion" (<- JR.new "Portion" #[l_hashMap])
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this

initialize JR.registerClass {
    name := "StoreFrontsRequestHelper",
    javaName := "admin.taghelpers.StoreFrontsRequestHelper",
    super := "ModifyTable",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("abeClientInformation", JV.null), ("pageContext", JV.null), ("request", JV.null), ("weblisketSession", JV.null), ("storeName", JV.null), ("modifyingStoreFrontInterface", JV.null), ("portion", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("update_0", #[], false, m_update_0), 
        ("sendStoreCreatedEmails_0", #[], false, m_sendStoreCreatedEmails_0), 
        ("install_0", #[], false, m_install_0), 
        ("insert_0", #[], false, m_insert_0), 
        ("delete_0", #[], false, m_delete_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontsRequestHelper


