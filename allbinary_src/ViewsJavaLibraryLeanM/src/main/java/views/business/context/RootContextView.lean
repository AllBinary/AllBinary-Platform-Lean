-- Generated Code Do Not Modify
-- package views.business.context
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RootContextView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_RootContextView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_RootContextView") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call (<- JR.callInherited this "RootContextView" "getTransformInfoInterface_0" #[]) "getName_0" #[])), this, (JV.str "view()")])
            pure ()
        let mut l_viewName : JV := (<- JR.call this "getName_0" #[])
        let mut l_componentInterface : JV := (<- JR.call (<- JR.callStatic "TransformFactory" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getInherited this "RootContextView" "abeClientInformation"), l_viewName, (<- JR.callInherited this "RootContextView" "getTransformInfoInterface_0" #[])])
        return (<- JR.call l_componentInterface "view_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_RootContextView") "put_4" #[(<- JR.getField (<- JR.getInherited this "RootContextView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_objectConfig : JV := (<- JR.new "NoTemplateTransformInfoObjectConfig" #[(<- JR.callInherited this "RootContextView" "getTransformInfoInterface_0" #[]), (<- JR.call (<- JR.call (<- JR.callInherited this "RootContextView" "getTransformInfoInterface_0" #[]) "getObjectConfigInterface_0" #[]) "toXmlDoc_0" #[])])
        let mut l_componentsVector : JV := (<- JR.call l_objectConfig "getTransforms_0" #[])
        if JR.truth (<- JR.eq (<- JR.call l_componentsVector "size_0" #[]) (JV.int 0)) then
            throw (<- JR.new "Exception" #[(JV.str "Template View Not Set - No Components")])
        if JR.truth (<- JR.gt (<- JR.call l_componentsVector "size_0" #[]) (JV.int 1)) then
            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "To Many Root Template Views: ") (<- JR.call l_componentsVector "size_0" #[]))])
        let mut l_transformInfoInterface : JV := (<- JR.call l_componentsVector "get_1" #[(JV.int 0)])
        let mut l_viewName : JV := (<- JR.call l_transformInfoInterface "getName_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_RootContextView") "putF_3" #[(<- JR.concat (JV.str "Root Template With View Name: ") l_viewName), this, (JV.str "getName()")])
            pure ()
        if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_viewName]) then
            throw (<- JR.new "Exception" #[(JV.str "Template View Not Set - No View Name")])
        return l_viewName
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_RootContextView") "put_4" #[(<- JR.getField (<- JR.getInherited this "RootContextView" "commonStrings") "EXCEPTION"), this, (JV.str "getName()"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_RootContextView") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (JV.str "RootContextView()")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "RootContextView",
    javaName := "views.business.context.RootContextView",
    super := "HttpStoreComponentView",
    interfaces := #["TransformTemplateInterface"],
    isInterface := false,
    fields := #[("logUtil_RootContextView", JV.null)],
    statics := #[],
    methods := #[
        ("view_0", #[], false, m_view_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RootContextView


