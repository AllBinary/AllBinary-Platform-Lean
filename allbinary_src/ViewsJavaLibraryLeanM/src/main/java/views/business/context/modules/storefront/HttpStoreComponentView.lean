-- Generated Code Do Not Modify
-- package views.business.context.modules.storefront
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HttpStoreComponentView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_HttpStoreComponentView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings_HttpStoreComponentView" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_HttpStoreComponentView") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings_HttpStoreComponentView") "START"), this, (JV.str "view")])
            pure ()
        let _ := (<- JR.callInherited this "HttpStoreComponentView" "toXmlDoc_0" #[])
        let mut l_success : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.callInherited this "HttpStoreComponentView" "getDoc_0" #[])])
        let mut l_result : JV := (<- JR.call (<- JR.new "StoreTransformer" #[(<- JR.getInherited this "HttpStoreComponentView" "abeClientInformation"), (<- JR.callInherited this "HttpStoreComponentView" "getTransformInfoInterface_0" #[])]) "translate_1" #[l_success])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_HttpStoreComponentView") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings_HttpStoreComponentView") "EXCEPTION"), this, (JV.str "view"), l_e])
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
        let _ := (<- JR.call (<- JR.getField this "logUtil_HttpStoreComponentView") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings_HttpStoreComponentView") "CONSTRUCTOR")])
        pure ()
    let _ := (<- JR.callInherited this "HttpStoreComponentView" "setTransformDocumentInterface_1" #[(<- JR.callStatic "TransformStoreDocumentFactory" "getInstance_2" #[(<- JR.callInherited this "HttpStoreComponentView" "getPageContext_0" #[]), (<- JR.callInherited this "HttpStoreComponentView" "getWeblisketSession_0" #[])])])
    pure this

initialize JR.registerClass {
    name := "HttpStoreComponentView",
    javaName := "views.business.context.modules.storefront.HttpStoreComponentView",
    super := "HttpComponentView",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_HttpStoreComponentView", JV.null), ("commonStrings_HttpStoreComponentView", JV.null)],
    statics := #[],
    methods := #[
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HttpStoreComponentView


