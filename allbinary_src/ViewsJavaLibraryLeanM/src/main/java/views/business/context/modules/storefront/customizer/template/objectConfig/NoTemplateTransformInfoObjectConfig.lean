-- Generated Code Do Not Modify
-- package views.business.context.modules.storefront.customizer.template.objectConfig
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NoTemplateTransformInfoObjectConfig

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_NoTemplateTransformInfoObjectConfig" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_generate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_objectConfigDocument : JV := (JR.arg jargs 0)
    let mut l_docString : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_objectConfigDocument])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_NoTemplateTransformInfoObjectConfig") "putF_3" #[(<- JR.concat (JV.str "Initial ObjectConfig: ") l_docString), this, (JV.str "generate()")])
        pure ()
    let mut l_storeName : JV := (<- JR.call (<- JR.callInherited this "NoTemplateTransformInfoObjectConfig" "getTransformInfoInterface_0" #[]) "getStoreName_0" #[])
    let mut l_viewName : JV := (<- JR.call (<- JR.callInherited this "NoTemplateTransformInfoObjectConfig" "getTransformInfoInterface_0" #[]) "getName_0" #[])
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_VARKEY : JV := (<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "VARKEY")
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.concat l_VARKEY (<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")), l_storeName])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.concat l_VARKEY (<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "OWNER")), l_viewName])
    let mut l_pageName : JV := (<- JR.call (<- JR.callStatic "TransformTemplateCustomizerUtil" "getInstance_0" #[]) "getPageNameHack_2" #[(<- JR.call (<- JR.callInherited this "NoTemplateTransformInfoObjectConfig" "getTransformInfoInterface_0" #[]) "getName_0" #[]), (<- JR.call (<- JR.callInherited this "NoTemplateTransformInfoObjectConfig" "getTransformInfoInterface_0" #[]) "getStoreName_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.concat l_VARKEY (<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "PARTIAL")), l_pageName])
    let mut l_replace : JV := (<- JR.new "Replace" #[l_hashMap])
    let mut l_newObjectConfigDocument : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[(<- JR.call l_replace "all_1" #[l_docString])])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_NoTemplateTransformInfoObjectConfig") "putF_3" #[(<- JR.concat (JV.str "Final ObjectConfig: ") (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_newObjectConfigDocument])), this, (JV.str "generate()")])
        pure ()
    return l_newObjectConfigDocument


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "TransformInfoObjectConfig" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_document : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TransformInfoObjectConfig" this #[l_transformInfoInterface, l_document]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "NoTemplateTransformInfoObjectConfig" "setDocument_1" #[(<- JR.call this "generate_1" #[(<- JR.callInherited this "NoTemplateTransformInfoObjectConfig" "toXmlDoc_0" #[])])])
    pure this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_type : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "TransformInfoObjectConfig" this #[l_transformInfoInterface, l_name, l_type]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "NoTemplateTransformInfoObjectConfig" "setDocument_1" #[(<- JR.call this "generate_1" #[(<- JR.callInherited this "NoTemplateTransformInfoObjectConfig" "toXmlDoc_0" #[])])])
    pure this

initialize JR.registerClass {
    name := "NoTemplateTransformInfoObjectConfig",
    javaName := "views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig",
    super := "TransformInfoObjectConfig",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_NoTemplateTransformInfoObjectConfig", JV.null)],
    statics := #[],
    methods := #[
        ("generate_1", #["Document"], false, m_generate_1), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1), 
        ("jinit_2", #["TransformInfoInterface", "Document"], false, jinit_2), 
        ("jinit_3", #["TransformInfoInterface", "String", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NoTemplateTransformInfoObjectConfig


