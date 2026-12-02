-- Generated Code Do Not Modify
-- package tags.generic.address.shipping
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TaxAddressTag

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.ne (<- JR.callInherited this "TaxAddressTag" "getCommand_0" #[]) JV.null) then
            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "TaxAddressTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "VIEW")]) (JV.int 0)) then
                let _ := (<- JR.callInherited this "TaxAddressTag" "setName_1" #[(JV.str "Basic Shipping Address View")])
                let _ := (<- JR.callInherited this "TaxAddressTag" "setObjectFile_1" #[(JV.str "views.generic.address.shipping.TaxValidationView")])
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "TaxAddressTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "NEW")]) (JV.int 0)) then
                    let _ := (<- JR.callInherited this "TaxAddressTag" "setName_1" #[(JV.str "Basic Shipping Address View")])
                    let _ := (<- JR.callInherited this "TaxAddressTag" "setObjectFile_1" #[(JV.str "views.generic.address.shipping.NewValidationView")])
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "TaxAddressTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "TaxAddressTag" "commonStrings") "INSERT")]) (JV.int 0)) then
                        let _ := (<- JR.callInherited this "TaxAddressTag" "setName_1" #[(JV.str "Basic Shipping Address View")])
                        let _ := (<- JR.callInherited this "TaxAddressTag" "setObjectFile_1" #[(JV.str "views.generic.address.shipping.AddTaxValidationView")])
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "TaxAddressTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "TaxAddressTag" "commonStrings") "UPDATE")]) (JV.int 0)) then
                            let _ := (<- JR.callInherited this "TaxAddressTag" "setName_1" #[(JV.str "Basic Shipping Address View")])
                            let _ := (<- JR.callInherited this "TaxAddressTag" "setObjectFile_1" #[(JV.str "views.generic.address.shipping.UpdateTaxValidationView")])
                            pure ()
                        else
                            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "No Such View Command: ") (<- JR.callInherited this "TaxAddressTag" "getCommand_0" #[]))])
            return (JR.asI (<- JR.callSuper "StoreValidationTransformTag" this "doStartTag_0" #[]))
        throw (<- JR.new "Exception" #[(JV.str "Command Null")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "TaxAddressTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "TaxAddressTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "TaxAddressTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "TaxAddressTag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "StoreValidationTransformTag" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TaxAddressTag",
    javaName := "tags.generic.address.shipping.TaxAddressTag",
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

end jclass_TaxAddressTag


