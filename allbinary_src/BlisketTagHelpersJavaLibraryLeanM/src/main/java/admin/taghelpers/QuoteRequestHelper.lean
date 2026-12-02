-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_QuoteRequestHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "quoteRequest") "isValid_0" #[])


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "quoteRequest") "validationInfo_0" #[])


def m_insert_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_values : JV := (<- JR.call (<- JR.getField this "quoteRequest") "toVector_0" #[])
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "QuoteRequestEntityFactory" "getInstance_0" #[]) "getQuoteRequestEntityInstance_0" #[]) "insert_1" #[l_values])
        let mut l_success : JV := (JV.str "New QuoteRequest Successfully added to the QuoteRequest Table")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "add()")])
            pure ()
        return l_success
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to add QuoteRequest")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "add()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_values : JV := (<- JR.call (<- JR.getField this "quoteRequest") "toHashMap_0" #[])
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "QuoteRequestEntityFactory" "getInstance_0" #[]) "getQuoteRequestEntityInstance_0" #[]) "update_2" #[(<- JR.call (<- JR.getField this "quoteRequest") "getUserName_0" #[]), l_values])
        let mut l_success : JV := (JV.str "New QuoteRequest Successfully updated")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "update()")])
            pure ()
        return l_success
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to update QuoteRequest")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "update()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_delete_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getInherited this "QuoteRequestHelper" "commonStrings") "NOT_IMPLEMENTED")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "ModifyTable" this #[]
    let _ <- jfields this
    let mut l_request : JV := (<- JR.call l_pageContext "getRequest_0" #[])
    JR.setField this "weblisketSession" (<- JR.new "WeblisketSession" #[l_hashMap, l_pageContext])
    JR.setField this "quoteRequest" (<- JR.new "QuoteRequest" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[]), l_request])
    let mut l_storeName : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    if JR.truth (<- JR.ne l_storeName JV.null) then
        JR.setField this "storeFrontInterface" (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[l_storeName])
        pure ()
    pure this

initialize JR.registerClass {
    name := "QuoteRequestHelper",
    javaName := "admin.taghelpers.QuoteRequestHelper",
    super := "ModifyTable",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("weblisketSession", JV.null), ("storeFrontInterface", JV.null), ("quoteRequest", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("insert_0", #[], false, m_insert_0), 
        ("update_0", #[], false, m_update_0), 
        ("delete_0", #[], false, m_delete_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_QuoteRequestHelper


