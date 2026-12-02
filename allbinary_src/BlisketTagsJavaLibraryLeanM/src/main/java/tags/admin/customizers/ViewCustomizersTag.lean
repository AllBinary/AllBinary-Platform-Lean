-- Generated Code Do Not Modify
-- package tags.admin.customizers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ViewCustomizersTag

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.callInherited this "ViewCustomizersTag" "setName_1" #[(JV.str "Add Validation Customizers View")])
        let _ := (<- JR.callInherited this "ViewCustomizersTag" "setObjectFile_1" #[(JV.str "views.admin.customizers.CustomizersValidationView")])
        return (JR.asI (<- JR.callSuper "StoreValidationTransformTag" this "doStartTag_0" #[]))
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "ViewCustomizersTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "ViewCustomizersTag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "StoreValidationTransformTag" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ViewCustomizersTag",
    javaName := "tags.admin.customizers.ViewCustomizersTag",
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

end jclass_ViewCustomizersTag


