-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoPropertiesFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TransformInfoPropertiesFactory" "instance" (<- JR.new "TransformInfoPropertiesFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TransformInfoPropertiesFactory" "instance")


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let mut l_transformInfoChildNodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    let mut l_transformInfoData : JV := (<- JR.callStatic "TransformInfoData" "getInstance_0" #[])
    let mut l_attributes : JV := (<- JR.call l_node "getAttributes_0" #[])
    let mut l_attrNode : JV := (<- JR.call l_attributes "getNamedItem_1" #[(<- JR.getField l_transformInfoData "NAME")])
    let mut l_name : JV := (<- JR.call l_attrNode "getValue_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "NEXT") (JV.str " View Name: ")) l_name), this, (JV.str "toTransformInfoPropertiesHashMap()")])
        pure ()
    let mut l_labelNode : JV := (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[(<- JR.getField l_transformInfoData "LABEL"), l_transformInfoChildNodeList])
    let mut l_label : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodesValue_1" #[l_labelNode])
    if JR.truth (<- JR.eq l_label JV.null) then
        l_label := l_name
        pure ()
    let mut l_descriptionNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField l_transformInfoData "DESCRIPTION"), l_transformInfoChildNodeList])
    let mut l_description : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodesValue_1" #[l_descriptionNode])
    let mut l_objectFileNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField l_transformInfoData "OBJECTFILENAME"), l_transformInfoChildNodeList])
    let mut l_objectFileName : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_objectFileNode])
    let mut l_objectConfigFileNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField l_transformInfoData "OBJECTCONFIGFILENAME"), l_transformInfoChildNodeList])
    let mut l_objectConfigFileName : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_objectConfigFileNode])
    let mut l_templateFileNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField l_transformInfoData "TEMPLATEFILENAME"), l_transformInfoChildNodeList])
    let mut l_templateFileName : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_templateFileNode])
    let mut l_transformInfoProperties : JV := (<- JR.new "TransformInfoProperties" #[l_name, l_label, l_description, l_objectFileName, l_objectConfigFileName, l_templateFileName])
    return l_transformInfoProperties


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformInfoPropertiesFactory",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_1", #["Node"], false, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoPropertiesFactory


