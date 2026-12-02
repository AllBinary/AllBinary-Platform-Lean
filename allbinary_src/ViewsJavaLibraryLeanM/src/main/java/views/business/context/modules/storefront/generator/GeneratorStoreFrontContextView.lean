-- Generated Code Do Not Modify
-- package views.business.context.modules.storefront.generator
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeneratorStoreFrontContextView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_GeneratorStoreFrontContextView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_view_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_group : JV := (JR.arg jargs 0)
    let mut l_result : JV := (<- JR.call (<- JR.callStatic "TransformsGeneratorUtil" "getInstance_0" #[]) "generateComponentsFromObjectConfig_3" #[(<- JR.getInherited this "GeneratorStoreFrontContextView" "abeClientInformation"), (<- JR.callInherited this "GeneratorStoreFrontContextView" "getTransformInfoInterface_0" #[]), l_group])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPEXTRAOUTPUT")]) then
        return l_result
    else
        return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.call this "view_1" #[(<- JR.getField (<- JR.callStatic "TransformInfosData" "getInstance_0" #[]) "ALL")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_GeneratorStoreFrontContextView") "put_4" #[(<- JR.getField (<- JR.getInherited this "GeneratorStoreFrontContextView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_GeneratorStoreFrontContextView") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (<- JR.getField (<- JR.getInherited this "GeneratorStoreFrontContextView" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "GeneratorStoreFrontContextView",
    javaName := "views.business.context.modules.storefront.generator.GeneratorStoreFrontContextView",
    super := "HttpStoreComponentView",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_GeneratorStoreFrontContextView", JV.null)],
    statics := #[],
    methods := #[
        ("view_1", #["String"], false, m_view_1), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeneratorStoreFrontContextView


