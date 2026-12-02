-- Generated Code Do Not Modify
-- package taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InventoryHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "id" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")])
    pure JV.null


def m_viewSummary_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_inventoryViewSearchInterface : JV := (<- JR.callStatic "InventoryViewFactory" "getInstance_1" #[(<- JR.getField this "searchRequest")])
        let mut l_result : JV := (<- JR.call l_inventoryViewSearchInterface "getProduct_1" #[(<- JR.getField this "id")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Successfull Inventory View Summary"), this, (JV.str "viewSummary()")])
            pure ()
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to View Summary")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "InventoryHelper" "commonStrings") "EXCEPTION"), this, (JV.str "viewSummary()"), l_e])
                pure ()
            return (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat l_error (JV.str "<br>")) (JV.str "Exception: ")) l_e) (JV.str "<br>"))
        else
            throw jex0
    pure JV.null


def m_search_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
        let mut l_keywords : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.getField this "searchRequest") "getParams_0" #[]) "get_0" #[]) "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "KEYWORDS")])
        if JR.truth (<- JR.cor (<- JR.eq l_keywords JV.null) (do pure (<- JR.eq (<- JR.call l_keywords "compareTo_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")]) (JV.int 0)))) then
            return (JV.str "Please enter a keyword in the search field above the Search button.")
        let mut l_inventoryViewSearchInterface : JV := (<- JR.callStatic "InventoryViewFactory" "getInstance_1" #[(<- JR.getField this "searchRequest")])
        let mut l_result : JV := (<- JR.call l_inventoryViewSearchInterface "searchSingleDynamicPage_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Successful Inventory Dynamic Search"), this, (JV.str "searchSingleDynamicPage()")])
            pure ()
        return l_result
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to search Inventory by keyword")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "InventoryHelper" "commonStrings") "EXCEPTION"), this, (JV.str "searchSingleDynamicPage()"), l_e])
                pure ()
            return (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat l_error (JV.str "<br>")) (JV.str "Exception: ")) l_e) (JV.str "<br>"))
        else
            throw jex1
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_propertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TagHelper" this #[]
    let _ <- jfields this
    JR.setField this "response" (<- JR.call l_pageContext "getResponse_0" #[])
    JR.setField this "request" (<- JR.call l_pageContext "getRequest_0" #[])
    let mut l_storeName : JV := (<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    let mut l_xslFile : JV := (<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "TEMPLATEFILENAME")])
    if JR.truth (<- JR.ne l_storeName JV.null) then
        let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[l_storeName])
        let mut l_contentType : JV := (<- JR.call (<- JR.callStatic "AcceptableResponseGenerator" "getInstance_0" #[]) "get_1" #[(<- JR.getField this "request")])
        let mut l_searchParams : JV := (<- JR.new "SearchParams" #[(<- JR.getField this "request")])
        JR.setField this "searchRequest" (<- JR.new "SearchRequest" #[l_storeFrontInterface, l_searchParams, l_xslFile, l_contentType, l_propertiesHashMap, l_pageContext])
        pure ()
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this

initialize JR.registerClass {
    name := "InventoryHelper",
    javaName := "taghelpers.InventoryHelper",
    super := "TagHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("basicItemData", JV.null), ("weblisketSession", JV.null), ("response", JV.null), ("request", JV.null), ("streetAddress", JV.null), ("id", JV.null), ("searchRequest", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("viewSummary_0", #[], false, m_viewSummary_0), 
        ("search_0", #[], false, m_search_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InventoryHelper


