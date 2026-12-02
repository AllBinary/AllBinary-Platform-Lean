-- Generated Code Do Not Modify
-- package tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreValidationTransformTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_StoreValidationTransformTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setStoreName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "storeName_StoreValidationTransformTag" l_value
    let _ := (<- JR.call (<- JR.callInherited this "StoreValidationTransformTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "storeName_StoreValidationTransformTag")])
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_StoreValidationTransformTag") "putF_3" #[(JV.str "Tag Start"), this, (<- JR.getField (<- JR.getInherited this "StoreValidationTransformTag" "tagStrings") "DO_START_TAG")])
            pure ()
        return (JR.asI (<- JR.callSuper "ValidationTransformTag" this "doStartTag_0" #[]))
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "StoreValidationTransformTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "StoreValidationTransformTag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ValidationTransformTag" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StoreValidationTransformTag",
    javaName := "tags.StoreValidationTransformTag",
    super := "ValidationTransformTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_StoreValidationTransformTag", JV.null), ("storeName_StoreValidationTransformTag", JV.null)],
    statics := #[],
    methods := #[
        ("setStoreName_1", #["String"], false, m_setStoreName_1), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreValidationTransformTag


