-- Generated Code Do Not Modify
-- package tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_TransformTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_result : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.callInherited this "TransformTag" "getHelper_0" #[]) "getClass_0" #[]) "getMethod_2" #[(JV.str "view"), JV.null]) "invoke_2" #[(<- JR.callInherited this "TransformTag" "getHelper_0" #[]), JV.null])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TransformTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "TransformTag" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_TransformTag") "putF_3" #[(<- JR.concat (JV.str "Creating with: \n") (<- JR.call (<- JR.callInherited this "TransformTag" "getPropertiesHashMap_0" #[]) "toString_0" #[])), this, (<- JR.getField (<- JR.getInherited this "TransformTag" "tagStrings") "DO_START_TAG")])
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "ViewTag Start For: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "TransformTag" "getName_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nViewFile: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "TransformTag" "getObjectFile_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil_TransformTag") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "TransformTag" "tagStrings") "DO_START_TAG")])
            pure ()
        let _ := (<- JR.callInherited this "TransformTag" "setHelper_0" #[])
        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "TransformTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.call this "view_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_TransformTag") "putF_3" #[(JV.str "Tag End"), this, (<- JR.getField (<- JR.getInherited this "TransformTag" "tagStrings") "DO_START_TAG")])
            pure ()
        return (JR.asI (<- JR.getInherited this "TransformTag" "SKIP_BODY"))
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["LicensingException"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "TransformTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "TransformTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "TransformTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "TransformTag" "SKIP_BODY"))
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TransformInfoTag" this #[(<- JR.new "ViewHelperFactory" #[])]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_TransformTag") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TransformTag" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "TransformTag" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tagHelperFactoryInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "TransformInfoTag" this #[l_tagHelperFactoryInterface]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_TransformTag") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TransformTag" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "TransformTag" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "TransformTag",
    javaName := "tags.TransformTag",
    super := "TransformInfoTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_TransformTag", JV.null)],
    statics := #[],
    methods := #[
        ("view_0", #[], false, m_view_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["TagHelperFactoryInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformTag


