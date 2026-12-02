-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_PaymentTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setStoreName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "storeName" l_value
    pure JV.null


def m_select_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "PaymentHelperFactory" #[]) "getInstance_2" #[(<- JR.callInherited this "PaymentTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "PaymentTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "select"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to select Payment")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentTag" "commonStrings") "EXCEPTION"), this, (JV.str "selectPayment()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.callInherited this "PaymentTag" "isEnabled_0" #[]) then
            JR.setField this "propertiesHashMap_PaymentTag" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
            let _ := (<- JR.call (<- JR.getField this "propertiesHashMap_PaymentTag") "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "storeName")])
            if JR.truth (<- JR.ne (<- JR.callInherited this "PaymentTag" "getCommand_0" #[]) JV.null) then
                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "PaymentTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "PaymentData" "SELECT")]) (JV.int 0)) then
                    let mut l_output : JV := (<- JR.call this "select_0" #[])
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGEXTRAOUTPUT")]) then
                        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "PaymentTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat l_output (JV.str "<br />"))])
                        pure ()
                    return (JR.asI (<- JR.getInherited this "PaymentTag" "EVAL_BODY_INCLUDE"))
                else
                    return (JR.asI (<- JR.callSuper "TableTag" this "doStartTag_0" #[]))
                pure ()
            pure ()
        return (JR.asI (<- JR.getInherited this "PaymentTag" "SKIP_BODY"))
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["LicensingException"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "PaymentTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "PaymentTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "PaymentTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "PaymentTag" "SKIP_BODY"))
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TableTag" this #[]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "PaymentTag" "setTagHelperFactory_1" #[(<- JR.new "PaymentHelperFactory" #[])])
    let _ := (<- JR.callInherited this "PaymentTag" "setTagRequestHelperFactory_1" #[(<- JR.new "PaymentHelperFactory" #[])])
    pure this

initialize JR.registerClass {
    name := "PaymentTag",
    javaName := "admin.tags.PaymentTag",
    super := "TableTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_PaymentTag", JV.null), ("storeName", JV.null), ("propertiesHashMap_PaymentTag", JV.null)],
    statics := #[],
    methods := #[
        ("setStoreName_1", #["String"], false, m_setStoreName_1), 
        ("select_0", #[], false, m_select_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentTag


