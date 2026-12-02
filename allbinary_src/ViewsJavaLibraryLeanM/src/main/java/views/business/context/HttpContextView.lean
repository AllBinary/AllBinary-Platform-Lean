-- Generated Code Do Not Modify
-- package views.business.context
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HttpContextView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_HttpContextView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings_HttpContextView" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.callInherited this "HttpContextView" "toXmlDoc_0" #[])
        let mut l_success : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.callInherited this "HttpContextView" "getDoc_0" #[])])
        let mut l_result : JV := (<- JR.call (<- JR.new "ContextTransformer" #[(<- JR.getInherited this "HttpContextView" "abeClientInformation"), (<- JR.callInherited this "HttpContextView" "getTransformInfoInterface_0" #[])]) "translate_1" #[l_success])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_HttpContextView") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings_HttpContextView") "EXCEPTION"), this, (JV.str "view"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_HttpContextView") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings_HttpContextView") "CONSTRUCTOR")])
        pure ()
    let _ := (<- JR.callInherited this "HttpContextView" "setTransformDocumentInterface_1" #[(<- JR.callStatic "TransformHttpRequestDocumentFactory" "getInstance_2" #[(<- JR.callInherited this "HttpContextView" "getPageContext_0" #[]), (<- JR.callInherited this "HttpContextView" "getWeblisketSession_0" #[])])])
    pure this

initialize JR.registerClass {
    name := "HttpContextView",
    javaName := "views.business.context.HttpContextView",
    super := "HttpComponentView",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_HttpContextView", JV.null), ("commonStrings_HttpContextView", JV.null)],
    statics := #[],
    methods := #[
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HttpContextView


