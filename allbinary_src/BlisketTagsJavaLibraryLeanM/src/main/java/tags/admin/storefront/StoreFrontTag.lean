-- Generated Code Do Not Modify
-- package tags.admin.storefront
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontTag

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.ne (<- JR.callInherited this "StoreFrontTag" "getCommand_0" #[]) JV.null) then
            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "StoreFrontTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "StoreFrontTag" "commonStrings") "INSERT")]) (JV.int 0)) then
                let _ := (<- JR.callInherited this "StoreFrontTag" "setName_1" #[(JV.str "Add Validation StoreFront View")])
                let _ := (<- JR.callInherited this "StoreFrontTag" "setObjectFile_1" #[(JV.str "views.admin.storefront.AddValidationStoreFrontView")])
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "StoreFrontTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "VIEW")]) (JV.int 0)) then
                    throw (<- JR.new "Exception" #[(JV.str "View not implemented")])
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "StoreFrontTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "EDIT")]) (JV.int 0)) then
                        let _ := (<- JR.callInherited this "StoreFrontTag" "setName_1" #[(JV.str "Edit Validation StoreFront View")])
                        let _ := (<- JR.callInherited this "StoreFrontTag" "setObjectFile_1" #[(JV.str "views.admin.storefront.EditValidationStoreFrontView")])
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "StoreFrontTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "StoreFrontTag" "commonStrings") "UPDATE")]) (JV.int 0)) then
                            let _ := (<- JR.callInherited this "StoreFrontTag" "setName_1" #[(JV.str "Update Validation StoreFront View")])
                            let _ := (<- JR.callInherited this "StoreFrontTag" "setObjectFile_1" #[(JV.str "views.admin.storefront.UpdateValidationStoreFrontView")])
                            pure ()
                        else
                            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "StoreFrontTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "StoreFrontTag" "commonStrings") "DELETE")]) (JV.int 0)) then
                                let _ := (<- JR.callInherited this "StoreFrontTag" "setName_1" #[(JV.str "Delete Validation StoreFront View")])
                                let _ := (<- JR.callInherited this "StoreFrontTag" "setObjectFile_1" #[(JV.str "views.admin.storefront.DeleteValidationStoreFrontView")])
                                pure ()
                            else
                                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "StoreFrontTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "BACKUP")]) (JV.int 0)) then
                                    throw (<- JR.new "Exception" #[(JV.str "View not implemented")])
                                else
                                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "StoreFrontTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "RESTORE")]) (JV.int 0)) then
                                        throw (<- JR.new "Exception" #[(JV.str "View not implemented")])
                                    else
                                        if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "StoreFrontTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "StoreFrontTag" "commonStrings") "DROP")]) (JV.int 0)) then
                                            throw (<- JR.new "Exception" #[(JV.str "View not implemented")])
                                        else
                                            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "StoreFrontTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "StoreFrontTag" "commonStrings") "CREATE")]) (JV.int 0)) then
                                                throw (<- JR.new "Exception" #[(JV.str "View not implemented")])
                                            else
                                                throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "No Such View Command: ") (<- JR.callInherited this "StoreFrontTag" "getCommand_0" #[]))])
            return (JR.asI (<- JR.callSuper "StoreValidationTransformTag" this "doStartTag_0" #[]))
        throw (<- JR.new "Exception" #[(JV.str "Command Null")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "StoreFrontTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "StoreFrontTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "StoreFrontTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "StoreFrontTag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "StoreValidationTransformTag" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StoreFrontTag",
    javaName := "tags.admin.storefront.StoreFrontTag",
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

end jclass_StoreFrontTag


