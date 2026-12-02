-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_QuoteRequestTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_QuoteRequestTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setStoreName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (JR.arg jargs 0)
    JR.setField this "storeName" l_storeName
    pure JV.null


def m_email_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "QuoteHelperFactory" #[]) "getInstance_2" #[(<- JR.callInherited this "QuoteRequestTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "QuoteRequestTag" "pageContext")])
        let mut l_helperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "email"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to send QuoteRequest emails")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_QuoteRequestTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "QuoteRequestTag" "commonStrings") "EXCEPTION"), this, (JV.str "sendEmail()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.ne (<- JR.callInherited this "QuoteRequestTag" "getCommand_0" #[]) JV.null) then
            let _ := (<- JR.call (<- JR.callInherited this "QuoteRequestTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "storeName")])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "QuoteRequestTag" "getCommand_0" #[]) "compareTo_1" #[(JV.str "EMAIL")]) (JV.int 0)) then
                let _ := (<- JR.call this "email_0" #[])
                return (JR.asI (<- JR.getInherited this "QuoteRequestTag" "EVAL_BODY_INCLUDE"))
            else
                return (JR.asI (<- JR.callSuper "TableTag" this "doStartTag_0" #[]))
            pure ()
        return (JR.asI (<- JR.getInherited this "QuoteRequestTag" "SKIP_BODY"))
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["LicensingException"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "QuoteRequestTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "QuoteRequestTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "QuoteRequestTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "QuoteRequestTag" "SKIP_BODY"))
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TableTag" this #[]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "QuoteRequestTag" "setTagHelperFactory_1" #[(<- JR.new "QuoteHelperFactory" #[])])
    let _ := (<- JR.callInherited this "QuoteRequestTag" "setTagRequestHelperFactory_1" #[(<- JR.new "QuoteRequestHelperFactory" #[])])
    pure this

initialize JR.registerClass {
    name := "QuoteRequestTag",
    javaName := "admin.tags.QuoteRequestTag",
    super := "TableTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_QuoteRequestTag", JV.null), ("storeName", JV.null)],
    statics := #[],
    methods := #[
        ("setStoreName_1", #["String"], false, m_setStoreName_1), 
        ("email_0", #[], false, m_email_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_QuoteRequestTag


