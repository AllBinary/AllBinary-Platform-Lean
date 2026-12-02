-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StaticPagesRequestHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_StaticPagesRequestHelper" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "storeName" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    JR.setField this "searchParams" (<- JR.new "SearchParams" #[(<- JR.getField this "request")])
    pure JV.null


def m_email_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_StaticPagesRequestHelper") "putF_3" #[(JV.str "Generated Static Pages Notification Email"), this, (JV.str "email")])
            pure ()
        let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.getField this "storeName")])
        let mut l_adminEmailSubject : JV := (JV.str "Generated Static Pages Email Notification")
        let mut l_adminEmailTextBody : JV := (<- JR.concat (JV.str "Generated static pages for store: ") (<- JR.getField this "storeName"))
        let mut l_adminBasicEmailInfo : JV := (<- JR.new "AdminEmailInfo" #[l_adminEmailSubject, l_adminEmailTextBody])
        let mut l_storeAdminBasicEmailInfo : JV := (<- JR.new "StoreEmailInfo" #[l_storeFrontInterface, l_adminEmailSubject, l_adminEmailTextBody])
        let mut l_storeAdminEmailInfo : JV := (<- JR.new "EmailInfo" #[l_storeAdminBasicEmailInfo])
        let mut l_adminEmailInfo : JV := (<- JR.new "EmailInfo" #[l_adminBasicEmailInfo])
        let mut l_adminUserEmailEventHandler : JV := (<- JR.call (<- JR.callStatic "AdminUserEmailEventHandlerSingletons" "getInstance_0" #[]) "getInstance_2" #[(<- JR.getField this "abeClientInformation"), (<- JR.getStatic "UserEmailEventNameData" "STOREGENERATINGSTATICPAGES")])
        let mut l_storeAdminUserEmailEventHandler : JV := (<- JR.call (<- JR.callStatic "StoreAdminUserEmailEventHandlerSingletons" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getStatic "UserEmailEventNameData" "STOREGENERATINGSTATICPAGES"), (<- JR.getField this "abeClientInformation"), l_storeFrontInterface])
        let _ := (<- JR.call l_storeAdminUserEmailEventHandler "receiveEmailInfo_2" #[(<- JR.getStatic "UserEmailEventNameData" "STOREGENERATINGSTATICPAGES"), l_storeAdminEmailInfo])
        let _ := (<- JR.call l_adminUserEmailEventHandler "receiveEmailInfo_2" #[(<- JR.getStatic "UserEmailEventNameData" "STOREGENERATINGSTATICPAGES"), l_adminEmailInfo])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StaticPagesRequestHelper") "put_4" #[(<- JR.getField (<- JR.getInherited this "StaticPagesRequestHelper" "commonStrings") "FAILURE"), this, (JV.str "email"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_generateStaticPages_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_contentType : JV := (<- JR.call (<- JR.callStatic "AcceptableResponseGenerator" "getInstance_0" #[]) "get_1" #[(<- JR.getField this "request")])
        let mut l_searchRequest : JV := (<- JR.new "SearchRequest" #[JV.null, (<- JR.getField this "searchParams"), (<- JR.getField this "xslFile"), l_contentType, (<- JR.callInherited this "StaticPagesRequestHelper" "getPropertiesHashMap_0" #[]), (<- JR.callInherited this "StaticPagesRequestHelper" "getPageContext_0" #[])])
        let mut l_success : JV := (<- JR.call (<- JR.callStatic "ProductListingFactory" "getInstance_1" #[l_searchRequest]) "generateAll_1" #[(<- JR.getField this "storeName")])
        let _ := (<- JR.call this "email_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_StaticPagesRequestHelper") "putF_3" #[l_success, this, (JV.str "generateStaticPages()")])
            pure ()
        return l_success
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to generate staticpages table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StaticPagesRequestHelper") "put_4" #[(<- JR.getField (<- JR.getInherited this "StaticPagesRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "generateStaticPages()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_makePublic_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.getField this "storeName")])
        let mut l_fromAbPath : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.call l_storeFrontInterface "getTestHtmlPath_0" #[]) (<- JR.call l_storeFrontInterface "getStaticPath_0" #[])), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        let mut l_toAbPath : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[]) (<- JR.call l_storeFrontInterface "getName_0" #[])) (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")) (<- JR.call l_storeFrontInterface "getStaticPath_0" #[])), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        let _ := (<- JR.call (<- JR.callStatic "FileUtil" "getInstance_0" #[]) "copy_2" #[l_fromAbPath, l_toAbPath])
        let mut l_success : JV := (JV.str "Made Public")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_StaticPagesRequestHelper") "putF_3" #[l_success, this, (JV.str "makePublic()")])
            pure ()
        return l_success
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to makePublic")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StaticPagesRequestHelper") "put_4" #[(<- JR.getField (<- JR.getInherited this "StaticPagesRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "makePublic()"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_propertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "AbContext" this #[l_propertiesHashMap, l_pageContext]
    let _ <- jfields this
    JR.setField this "request" (<- JR.call l_pageContext "getRequest_0" #[])
    JR.setField this "xslFile" (<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "TEMPLATEFILENAME")])
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this

initialize JR.registerClass {
    name := "StaticPagesRequestHelper",
    javaName := "admin.taghelpers.StaticPagesRequestHelper",
    super := "AbContext",
    interfaces := #["TagHelperInterface"],
    isInterface := false,
    fields := #[("logUtil_StaticPagesRequestHelper", JV.null), ("abeClientInformation", JV.null), ("request", JV.null), ("storeName", JV.null), ("searchParams", JV.null), ("xslFile", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("email_0", #[], false, m_email_0), 
        ("generateStaticPages_0", #[], false, m_generateStaticPages_0), 
        ("makePublic_0", #[], false, m_makePublic_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StaticPagesRequestHelper


