-- Generated Code Do Not Modify
-- package tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HelperTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_HelperTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "anyType") JV.null) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_HelperTag") "putF_3" #[(<- JR.concat (JV.str "Creating TagHelper with: \n") (<- JR.call (<- JR.callInherited this "HelperTag" "getPropertiesHashMap_0" #[]) "toString_0" #[])), this, (JV.str "doStartTag")])
            pure ()
        JR.setField this "anyType" (<- JR.call (<- JR.getField this "tagHelperFactoryInterface") "getInstance_2" #[(<- JR.callInherited this "HelperTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "HelperTag" "pageContext")])
        pure ()
    pure JV.null


def m_getHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "anyType")


def m_doEndTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_HelperTag") "putF_3" #[(JV.str "Tag Ended"), this, (JV.str "doEndTag")])
        pure ()
    JR.setField this "anyType" JV.null
    return (JR.asI (<- JR.callSuper "PropertiesTag" this "doEndTag_0" #[]))


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tagHelperFactoryInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "PropertiesTag" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_HelperTag") "putF_3" #[(<- JR.getField (<- JR.getInherited this "HelperTag" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "HelperTag" "commonStrings") "CONSTRUCTOR")])
        pure ()
    JR.setField this "tagHelperFactoryInterface" l_tagHelperFactoryInterface
    pure this

initialize JR.registerClass {
    name := "HelperTag",
    javaName := "tags.HelperTag",
    super := "PropertiesTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_HelperTag", JV.null), ("tagHelperFactoryInterface", JV.null), ("anyType", JV.null)],
    statics := #[],
    methods := #[
        ("setHelper_0", #[], false, m_setHelper_0), 
        ("getHelper_0", #[], false, m_getHelper_0), 
        ("doEndTag_0", #[], false, m_doEndTag_0), 
        ("jinit_1", #["TagHelperFactoryInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HelperTag


