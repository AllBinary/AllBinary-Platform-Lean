-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_QuoteHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_emailUser_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_quoteRequest : JV := (JR.arg jargs 0)
    let mut l_user : JV := (<- JR.call (<- JR.callStatic "UserEntityFactory" "getInstance_0" #[]) "getUser_1" #[(<- JR.call l_quoteRequest "getUserName_0" #[])])
    let mut l_userEmailSubject : JV := (JV.str "Quote Request Receipt")
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "This is just a verification email. ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "We usually respond to quote request within 24 hours.")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\n\nThank You For Your Business.")])
    let mut l_userEmailTextBody : JV := (<- JR.call l_stringBuffer "toString_0" #[])
    let mut l_basicEmailInfo : JV := (<- JR.new "StoreEmailInfo" #[(<- JR.getField this "storeFrontInterface"), l_userEmailSubject, l_userEmailTextBody])
    let mut l_emailInfo : JV := (<- JR.new "EmailInfo" #[l_basicEmailInfo])
    let mut l_userEmailEventHandler : JV := (<- JR.call (<- JR.callStatic "UserEmailEventHandlerSingletons" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getField this "abeClientInformation"), (<- JR.getStatic "UserEmailEventNameData" "QUOTEREQUEST"), l_user])
    let _ := (<- JR.call l_userEmailEventHandler "receiveEmailInfo_2" #[(<- JR.getStatic "UserEmailEventNameData" "QUOTEREQUEST"), l_emailInfo])
    pure JV.null


def m_emailAdmins_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_quoteRequest : JV := (JR.arg jargs 0)
    let mut l_adminEmailSubject : JV := (JV.str "Quote Request")
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nUserName: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_quoteRequest "getUserName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nProject Info: \n")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_quoteRequest "getProjectInfo_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nUser Comments: \n")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_quoteRequest "getUserComments_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nBudget: \n")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_quoteRequest "getBudget_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nTime Frame: \n")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_quoteRequest "getTimeFrame_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nComments: \n")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_quoteRequest "getComments_0" #[])])
    let mut l_adminEmailTextBody : JV := (<- JR.call l_stringBuffer "toString_0" #[])
    let mut l_basicEmailInfo : JV := (<- JR.new "StoreEmailInfo" #[(<- JR.getField this "storeFrontInterface"), l_adminEmailSubject, l_adminEmailTextBody])
    let mut l_emailInfo : JV := (<- JR.new "EmailInfo" #[l_basicEmailInfo])
    let mut l_storeAdminUserEmailEventHandler : JV := (<- JR.call (<- JR.callStatic "AdminUserEmailEventHandlerSingletons" "getInstance_0" #[]) "getInstance_2" #[(<- JR.getField this "abeClientInformation"), (<- JR.getStatic "UserEmailEventNameData" "QUOTEREQUEST")])
    let mut l_adminUserEmailEventHandler : JV := (<- JR.call (<- JR.callStatic "StoreAdminUserEmailEventHandlerSingletons" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getStatic "UserEmailEventNameData" "QUOTEREQUEST"), (<- JR.getField this "abeClientInformation"), (<- JR.getField this "storeFrontInterface")])
    let _ := (<- JR.call l_storeAdminUserEmailEventHandler "receiveEmailInfo_2" #[(<- JR.getStatic "UserEmailEventNameData" "QUOTEREQUEST"), l_emailInfo])
    let _ := (<- JR.call l_adminUserEmailEventHandler "receiveEmailInfo_2" #[(<- JR.getStatic "UserEmailEventNameData" "QUOTEREQUEST"), l_emailInfo])
    pure JV.null


def m_email_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_quoteRequestEntity : JV := (<- JR.call (<- JR.callStatic "QuoteRequestEntityFactory" "getInstance_0" #[]) "getQuoteRequestEntityInstance_0" #[])
        let mut l_userName : JV := (<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[])
        let mut l_vector : JV := (<- JR.call l_quoteRequestEntity "getIds_1" #[l_userName])
        let mut l_id : JV := (JR.asI (JV.int 0))
        let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_nextId : JV := (JR.asI (<- JR.call ((<- JR.call l_vector "get_1" #[l_index])) "intValue_0" #[]))
                if JR.truth (<- JR.lt l_id l_nextId) then
                    l_id := (JR.asI l_nextId)
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let mut l_quoteRequest : JV := (<- JR.call l_quoteRequestEntity "get_2" #[l_userName, l_id])
        if JR.truth (<- JR.ne l_quoteRequest JV.null) then
            let _ := (<- JR.call this "emailUser_1" #[l_quoteRequest])
            let _ := (<- JR.call this "emailAdmins_1" #[l_quoteRequest])
            return (JV.str "Thank You For Your Business.<p/>")
        else
            throw (<- JR.new "Exception" #[(JV.str "No Quote Request")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "QuoteHelper" "commonStrings") "FAILURE"), this, (JV.str "email"), l_e])
                pure ()
            return (JV.str "Thank You For Your Business.<p>")
        else
            throw jex0
    pure JV.null


def m_drop_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (<- JR.call (<- JR.call (<- JR.callStatic "QuoteRequestEntityFactory" "getInstance_0" #[]) "getQuoteRequestEntityInstance_0" #[]) "dropTable_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (<- JR.getField (<- JR.getInherited this "QuoteHelper" "commonStrings") "DROP")])
            pure ()
        return l_success
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to drop QuoteRequest table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "QuoteHelper" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "QuoteHelper" "commonStrings") "DROP"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_create_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (<- JR.call (<- JR.call (<- JR.callStatic "QuoteRequestEntityFactory" "getInstance_0" #[]) "getQuoteRequestEntityInstance_0" #[]) "createTable_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "create()")])
            pure ()
        return l_success
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to create new QuoteRequest table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "QuoteHelper" "commonStrings") "EXCEPTION"), this, (JV.str "create()"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def m_restore_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Restore Successful")
        let mut l_result : JV := (<- JR.call (<- JR.callStatic "AbSqlTableUtil" "getInstance_0" #[]) "restoreTable_2" #[(<- JR.call (<- JR.callStatic "QuoteRequestEntityFactory" "getInstance_0" #[]) "getQuoteRequestEntityInstance_0" #[]), (<- JR.getField this "portion")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "restore()")])
            pure ()
        return l_result
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let mut l_error : JV := (JV.str "Failed to restore backup")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "QuoteHelper" "commonStrings") "EXCEPTION"), this, (JV.str "restore()"), l_e])
                pure ()
            return l_error
        else
            throw jex3
    pure JV.null


def m_backup_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Restore Successful")
        let mut l_result : JV := (<- JR.call (<- JR.callStatic "AbSqlTableUtil" "getInstance_0" #[]) "backupTable_1" #[(<- JR.call (<- JR.callStatic "QuoteRequestEntityFactory" "getInstance_0" #[]) "getQuoteRequestEntityInstance_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "backup()")])
            pure ()
        return l_result
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let mut l_error : JV := (JV.str "Failed to make backup")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "QuoteHelper" "commonStrings") "EXCEPTION"), this, (JV.str "backup()"), l_e])
                pure ()
            return l_error
        else
            throw jex4
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "BasicTable" this #[]
    let _ <- jfields this
    let mut l_storeName : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    if JR.truth (<- JR.ne l_storeName JV.null) then
        JR.setField this "storeFrontInterface" (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[l_storeName])
        pure ()
    else
        JR.setField this "storeFrontInterface" (<- JR.new "StoreFront" #[])
        pure ()
    JR.setField this "weblisketSession" (<- JR.new "WeblisketSession" #[l_hashMap, l_pageContext])
    JR.setField this "portion" (<- JR.new "Portion" #[l_hashMap])
    pure this

initialize JR.registerClass {
    name := "QuoteHelper",
    javaName := "admin.taghelpers.QuoteHelper",
    super := "BasicTable",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("abeClientInformation", JV.null), ("weblisketSession", JV.null), ("storeFrontInterface", JV.null), ("portion", JV.null)],
    statics := #[],
    methods := #[
        ("emailUser_1", #["QuoteRequest"], false, m_emailUser_1), 
        ("emailAdmins_1", #["QuoteRequest"], false, m_emailAdmins_1), 
        ("email_0", #[], false, m_email_0), 
        ("drop_0", #[], false, m_drop_0), 
        ("create_0", #[], false, m_create_0), 
        ("restore_0", #[], false, m_restore_0), 
        ("backup_0", #[], false, m_backup_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_QuoteHelper


