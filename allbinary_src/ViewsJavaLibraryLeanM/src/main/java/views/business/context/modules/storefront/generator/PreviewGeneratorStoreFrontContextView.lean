-- Generated Code Do Not Modify
-- package views.business.context.modules.storefront.generator
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PreviewGeneratorStoreFrontContextView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_PreviewGeneratorStoreFrontContextView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_httpTransformInfoInterface : JV := (<- JR.callInherited this "PreviewGeneratorStoreFrontContextView" "getTransformInfoInterface_0" #[])
        let _ := (<- JR.call (<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "PARTIAL"), (<- JR.concat (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE") (<- JR.getField (<- JR.callStatic "TransformInfosData" "getInstance_0" #[]) "PREVIEW"))])
        return (<- JR.callInherited this "PreviewGeneratorStoreFrontContextView" "view_1" #[(<- JR.getField (<- JR.callStatic "TransformInfosData" "getInstance_0" #[]) "PREVIEW")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PreviewGeneratorStoreFrontContextView") "put_4" #[(<- JR.getField (<- JR.getInherited this "PreviewGeneratorStoreFrontContextView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "GeneratorStoreFrontContextView" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PreviewGeneratorStoreFrontContextView",
    javaName := "views.business.context.modules.storefront.generator.PreviewGeneratorStoreFrontContextView",
    super := "GeneratorStoreFrontContextView",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_PreviewGeneratorStoreFrontContextView", JV.null)],
    statics := #[],
    methods := #[
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PreviewGeneratorStoreFrontContextView


