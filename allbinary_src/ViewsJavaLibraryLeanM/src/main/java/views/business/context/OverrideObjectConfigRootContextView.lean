-- Generated Code Do Not Modify
-- package views.business.context
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OverrideObjectConfigRootContextView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_OverrideObjectConfigRootContextView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_OverrideObjectConfigRootContextView") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call (<- JR.callInherited this "OverrideObjectConfigRootContextView" "getTransformInfoInterface_0" #[]) "getName_0" #[])), this, (JV.str "view()")])
            pure ()
        let mut l_rootTransformInfoInterface : JV := (<- JR.new "TransformInfoHttp" #[(<- JR.callInherited this "OverrideObjectConfigRootContextView" "getTransformInfoInterface_0" #[])])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callInherited this "OverrideObjectConfigRootContextView" "getTransformInfoInterface_0" #[]) "getStoreName_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")])
        let mut l_nameStart : JV := (<- JR.call l_stringBuffer "toString_0" #[])
        if JR.truth (<- JR.gt (<- JR.call (<- JR.call (<- JR.callInherited this "OverrideObjectConfigRootContextView" "getTransformInfoInterface_0" #[]) "getName_0" #[]) "indexOf_1" #[(<- JR.getStatic "GeneratorTransformInfoData" "NAME")]) (JV.int 0)) then
            let _ := (<- JR.call l_rootTransformInfoInterface "setName_1" #[(<- JR.concat l_nameStart (<- JR.getStatic "GeneratorTransformInfoData" "NAME"))])
            pure ()
        else
            if JR.truth (<- JR.gt (<- JR.call (<- JR.call (<- JR.callInherited this "OverrideObjectConfigRootContextView" "getTransformInfoInterface_0" #[]) "getName_0" #[]) "indexOf_1" #[(<- JR.getStatic "RootTransformInfoData" "NAME")]) (JV.int 0)) then
                let _ := (<- JR.call l_rootTransformInfoInterface "setName_1" #[(<- JR.concat l_nameStart (<- JR.getStatic "RootTransformInfoData" "NAME"))])
                pure ()
            else
                throw (<- JR.new "Exception" #[(JV.str "Override Currently Not Supported")])
        let mut l_overrideObjectConfigDocument : JV := (<- JR.call (<- JR.call (<- JR.callInherited this "OverrideObjectConfigRootContextView" "getTransformInfoInterface_0" #[]) "getObjectConfigInterface_0" #[]) "toXmlDoc_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_OverrideObjectConfigRootContextView") "putF_3" #[(<- JR.concat (JV.str "Retrieved OverrideObjectConfig: ") (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_overrideObjectConfigDocument])), this, (JV.str "view()")])
            pure ()
        let mut l_transformFactory : JV := (<- JR.callStatic "TransformFactory" "getInstance_0" #[])
        let mut l_rootComponentInterface : JV := (<- JR.call l_transformFactory "getInstance_3" #[(<- JR.getInherited this "OverrideObjectConfigRootContextView" "abeClientInformation"), (<- JR.call l_rootTransformInfoInterface "getName_0" #[]), l_rootTransformInfoInterface])
        let mut l_transformTemplateInterface : JV := l_rootComponentInterface
        let mut l_componentInterface : JV := (<- JR.call l_transformFactory "getInstance_3" #[(<- JR.getInherited this "OverrideObjectConfigRootContextView" "abeClientInformation"), (<- JR.call l_transformTemplateInterface "getName_0" #[]), (<- JR.call l_rootComponentInterface "getTransformInfoInterface_0" #[])])
        let mut l_transformInfoObjectConfigInterface : JV := (<- JR.call (<- JR.callStatic "TransformInfoObjectConfigAndManipulatorFactory" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getInherited this "OverrideObjectConfigRootContextView" "abeClientInformation"), (<- JR.call l_componentInterface "getTransformInfoInterface_0" #[]), l_overrideObjectConfigDocument])
        let _ := (<- JR.call (<- JR.call l_componentInterface "getTransformInfoInterface_0" #[]) "setObjectConfigInterface_1" #[l_transformInfoObjectConfigInterface])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_OverrideObjectConfigRootContextView") "putF_3" #[(<- JR.concat (JV.str "Set OverrideObjectConfig: ") (<- JR.call (<- JR.call (<- JR.call l_componentInterface "getTransformInfoInterface_0" #[]) "getObjectConfigInterface_0" #[]) "toString_0" #[])), this, (JV.str "view()")])
            pure ()
        return (<- JR.call l_componentInterface "view_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_OverrideObjectConfigRootContextView") "put_4" #[(<- JR.getField (<- JR.getInherited this "OverrideObjectConfigRootContextView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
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
        let _ := (<- JR.call (<- JR.getField this "logUtil_OverrideObjectConfigRootContextView") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (JV.str "OverrideObjectRootContextView()")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "OverrideObjectConfigRootContextView",
    javaName := "views.business.context.OverrideObjectConfigRootContextView",
    super := "HttpStoreComponentView",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_OverrideObjectConfigRootContextView", JV.null)],
    statics := #[],
    methods := #[
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OverrideObjectConfigRootContextView


