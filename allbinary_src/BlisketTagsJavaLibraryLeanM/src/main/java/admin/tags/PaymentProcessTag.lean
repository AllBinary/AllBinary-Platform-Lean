-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentProcessTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_PaymentProcessTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "PaymentProcessHelperFactory" #[]) "getInstance_2" #[(<- JR.callInherited this "PaymentProcessTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "PaymentProcessTag" "pageContext")])
        let mut l_helperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(<- JR.getField (<- JR.getInherited this "PaymentProcessTag" "commonStrings") "PROCESS"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LICENSINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentProcessTag") "put_4" #[(JV.str "LicensingException"), this, (<- JR.getField (<- JR.getInherited this "PaymentProcessTag" "commonStrings") "PROCESS"), l_e])
                pure ()
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PaymentProcessTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "PaymentProcessTag" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "PaymentProcessTag" "commonStrings") "PROCESS"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.callInherited this "PaymentProcessTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "AUTHORIZEORDEREVALBODYONERROR")]) (JV.int 0)) (do pure (<- JR.eq (<- JR.call (<- JR.callInherited this "PaymentProcessTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "AUTHORIZEORDERANDEVALBODY")]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call (<- JR.callInherited this "PaymentProcessTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "AUTHORIZEFORMEVALBODYONERROR")]) (JV.int 0)))) then
            let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "PaymentProcessTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat (<- JR.call this "process_0" #[]) (JV.str "<br />"))])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "PaymentProcessTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "AUTHORIZEORDEREVALBODYONERROR")]) (JV.int 0)) then
                return (JR.asI (<- JR.getInherited this "PaymentProcessTag" "SKIP_BODY"))
            else
                return (JR.asI (<- JR.getInherited this "PaymentProcessTag" "EVAL_BODY_INCLUDE"))
            pure ()
        else
            throw (<- JR.new "Exception" #[(JV.str "No Such Payment Processing Command")])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "PaymentProcessTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "PaymentProcessTag" "SKIP_BODY"))
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "StoreValidationTransformTag" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PaymentProcessTag",
    javaName := "admin.tags.PaymentProcessTag",
    super := "StoreValidationTransformTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_PaymentProcessTag", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentProcessTag


