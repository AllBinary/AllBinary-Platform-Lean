-- Generated Code Do Not Modify
-- package views.business.context.modules.storefront.customizer.template.objectConfig
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InsertTemplateCustomizerTransformInfoObjectConfig

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_InsertTemplateCustomizerTransformInfoObjectConfig" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aParentViewName : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_InsertTemplateCustomizerTransformInfoObjectConfig") "putF_3" #[(<- JR.concat (JV.str "Setting: ") l_aParentViewName), this, (JV.str "set()")])
        pure ()
    let mut l_document : JV := (<- JR.callInherited this "InsertTemplateCustomizerTransformInfoObjectConfig" "toXmlDoc_0" #[])
    let mut l_parentComponentsNodeList : JV := (<- JR.call l_document "getElementsByTagName_1" #[(<- JR.getField (<- JR.callStatic "TransformInfosData" "getInstance_0" #[]) "NAME")])
    if JR.truth (<- JR.cand (<- JR.ne l_parentComponentsNodeList JV.null) (do pure (<- JR.gt (<- JR.call l_parentComponentsNodeList "getLength_0" #[]) (JV.int 0)))) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InsertTemplateCustomizerTransformInfoObjectConfig") "putF_3" #[(JV.str "Replacing"), this, (JV.str "set()")])
            pure ()
        let mut l_componentNode : JV := (<- JR.call (<- JR.call (<- JR.call l_parentComponentsNodeList "item_1" #[(JV.int 0)]) "getChildNodes_0" #[]) "item_1" #[(JV.int 0)])
        if JR.truth (<- JR.ne l_componentNode JV.null) then
            let _ := (<- JR.call l_document "removeChild_1" #[l_componentNode])
            pure ()
        let _ := (<- JR.call (<- JR.call l_parentComponentsNodeList "item_1" #[(JV.int 0)]) "appendChild_1" #[(<- JR.call (<- JR.new "TransformInfoDomNodeView" #[l_aParentViewName]) "toXmlNode_1" #[l_document])])
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InsertTemplateCustomizerTransformInfoObjectConfig") "putF_3" #[(JV.str "Setting"), this, (JV.str "set()")])
            pure ()
        let mut l_objectConfigNode : JV := (<- JR.call (<- JR.call l_document "getElementsByTagName_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "NAME")]) "item_1" #[(JV.int 0)])
        let mut l_parentComponentsNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField (<- JR.callStatic "TransformInfosData" "getInstance_0" #[]) "NAME")])
        let _ := (<- JR.call l_objectConfigNode "appendChild_1" #[l_parentComponentsNode])
        let mut l_transformInfoDomNodeView : JV := (<- JR.new "TransformInfoDomNodeView" #[l_aParentViewName])
        let _ := (<- JR.call l_parentComponentsNode "appendChild_1" #[(<- JR.call l_transformInfoDomNodeView "toXmlNode_1" #[l_document])])
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "NoTemplateTransformInfoObjectConfig" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_document : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "NoTemplateTransformInfoObjectConfig" this #[l_transformInfoInterface, l_document]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "InsertTemplateCustomizerTransformInfoObjectConfig" "setDocument_1" #[(<- JR.callInherited this "InsertTemplateCustomizerTransformInfoObjectConfig" "generate_1" #[(<- JR.callInherited this "InsertTemplateCustomizerTransformInfoObjectConfig" "toXmlDoc_0" #[])])])
    pure this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_type : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "NoTemplateTransformInfoObjectConfig" this #[l_transformInfoInterface, l_name, l_type]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "InsertTemplateCustomizerTransformInfoObjectConfig" "setDocument_1" #[(<- JR.callInherited this "InsertTemplateCustomizerTransformInfoObjectConfig" "generate_1" #[(<- JR.callInherited this "InsertTemplateCustomizerTransformInfoObjectConfig" "toXmlDoc_0" #[])])])
    pure this

initialize JR.registerClass {
    name := "InsertTemplateCustomizerTransformInfoObjectConfig",
    javaName := "views.business.context.modules.storefront.customizer.template.objectConfig.InsertTemplateCustomizerTransformInfoObjectConfig",
    super := "NoTemplateTransformInfoObjectConfig",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_InsertTemplateCustomizerTransformInfoObjectConfig", JV.null)],
    statics := #[],
    methods := #[
        ("set_1", #["String"], false, m_set_1), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1), 
        ("jinit_2", #["TransformInfoInterface", "Document"], false, jinit_2), 
        ("jinit_3", #["TransformInfoInterface", "String", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InsertTemplateCustomizerTransformInfoObjectConfig


