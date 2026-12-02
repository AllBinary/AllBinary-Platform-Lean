-- Generated Code Do Not Modify
-- package tags.admin.payment.gateway
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ViewTag

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.ne (<- JR.callInherited this "ViewTag" "getCommand_0" #[]) JV.null) then
            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "ViewTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "VIEW")]) (JV.int 0)) then
                let _ := (<- JR.callInherited this "ViewTag" "setName_1" #[(JV.str "Validation Gateway View")])
                let _ := (<- JR.callInherited this "ViewTag" "setObjectFile_1" #[(JV.str "views.admin.payment.gateway.GatewayValidationView")])
                pure ()
            else
                throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "No Such View Command: ") (<- JR.callInherited this "ViewTag" "getCommand_0" #[]))])
            return (JR.asI (<- JR.callSuper "StoreValidationTransformTag" this "doStartTag_0" #[]))
        throw (<- JR.new "Exception" #[(JV.str "Command Null")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "ViewTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "ViewTag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "StoreValidationTransformTag" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ViewTag",
    javaName := "tags.admin.payment.gateway.ViewTag",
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

end jclass_ViewTag


