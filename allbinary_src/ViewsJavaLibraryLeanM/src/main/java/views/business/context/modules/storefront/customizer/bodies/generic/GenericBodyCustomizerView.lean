-- Generated Code Do Not Modify
-- package views.business.context.modules.storefront.customizer.bodies.generic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericBodyCustomizerView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_GenericBodyCustomizerView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "GenericBodyCustomizerView" "addDomNodeInterface_1" #[(<- JR.getField this "body")])
    let _ := (<- JR.callInherited this "GenericBodyCustomizerView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_pageName : JV := (<- JR.call (<- JR.callStatic "TransformTemplateCustomizerUtil" "getInstance_0" #[]) "getPageNameHack_2" #[(<- JR.call (<- JR.callInherited this "GenericBodyCustomizerView" "getTransformInfoInterface_0" #[]) "getName_0" #[]), (<- JR.call (<- JR.callInherited this "GenericBodyCustomizerView" "getWeblisketSession_0" #[]) "getStoreName_0" #[])])
    if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_pageName]) then
        l_pageName := (<- JR.getStatic "GenericBodyCustomizerView" "NAME")
        pure ()
    return (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "PageData" "getInstance_0" #[]) "NAME"), l_pageName])


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        let mut l_success : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.callInherited this "GenericBodyCustomizerView" "getDoc_0" #[])])
        let mut l_result : JV := (<- JR.call (<- JR.new "StoreTransformer" #[(<- JR.getInherited this "GenericBodyCustomizerView" "abeClientInformation"), (<- JR.callInherited this "GenericBodyCustomizerView" "getTransformInfoInterface_0" #[])]) "translate_1" #[l_success])
        return (<- JR.callStatic "StringEscapeUtils" "unescapeHtml3_1" #[l_result])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_GenericBodyCustomizerView") "put_4" #[(<- JR.getField (<- JR.getInherited this "GenericBodyCustomizerView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericBodyCustomizerView",
    javaName := "views.business.context.modules.storefront.customizer.bodies.generic.GenericBodyCustomizerView",
    super := "HttpStoreComponentView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_GenericBodyCustomizerView", JV.null), ("body", JV.null)],
    statics := #[("NAME", (JV.str "None"))],
    methods := #[
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericBodyCustomizerView


