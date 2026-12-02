-- Generated Code Do Not Modify
-- package tags.generic.payment
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentTag

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.callInherited this "PaymentTag" "setName_1" #[(JV.str "Basic Payment View")])
        let _ := (<- JR.callInherited this "PaymentTag" "setObjectFile_1" #[(JV.str "views.generic.payment.ValidationView")])
        if JR.truth (<- JR.ne (<- JR.callInherited this "PaymentTag" "getCommand_0" #[]) JV.null) then
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.callInherited this "PaymentTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "PaymentData" "VIEW")]) (JV.int 0)) (do pure (<- JR.eq (<- JR.call (<- JR.callInherited this "PaymentTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "PaymentData" "CHANGE")]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call (<- JR.callInherited this "PaymentTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "PaymentData" "ADDNEW")]) (JV.int 0)))) then
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "PaymentTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "PaymentTag" "commonStrings") "INSERT")]) (JV.int 0)) then
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "PaymentTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "PaymentTag" "commonStrings") "DELETE")]) (JV.int 0)) then
                        return (JR.asI (<- JR.getInherited this "PaymentTag" "EVAL_BODY_INCLUDE"))
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "PaymentTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "PaymentData" "SELECT")]) (JV.int 0)) then
                            return (JR.asI (<- JR.getInherited this "PaymentTag" "EVAL_BODY_INCLUDE"))
                        else
                            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "No Such View Command: ") (<- JR.callInherited this "PaymentTag" "getCommand_0" #[]))])
            return (JR.asI (<- JR.callSuper "StoreValidationTransformTag" this "doStartTag_0" #[]))
        throw (<- JR.new "Exception" #[(JV.str "Command Null")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "PaymentTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "PaymentTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "PaymentTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "PaymentTag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "StoreValidationTransformTag" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PaymentTag",
    javaName := "tags.generic.payment.PaymentTag",
    super := "StoreValidationTransformTag",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentTag


