-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoDomNode

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "transformInfoInterface")


def m_getMappedName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "mappedName")


def m_getReplaceKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<transform:component name=\"")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "body")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\"/>")])
    let mut l_key : JV := (<- JR.call l_stringBuffer "toString_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Component Key: ") l_key), this, (JV.str "getReplaceKey()")])
        pure ()
    return l_key


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Constructing TransformInfo From TransformInfoDomNode: ") (<- JR.call l_node "getNodeName_0" #[])), this, (JV.str "TransformInfoDomNode(Node node)")])
        pure ()
    let mut l_transformInfoData : JV := (<- JR.callStatic "TransformInfoData" "getInstance_0" #[])
    let mut l_attributes : JV := (<- JR.call l_node "getAttributes_0" #[])
    let mut l_attrNode : JV := (<- JR.call l_attributes "getNamedItem_1" #[(<- JR.getField l_transformInfoData "NAME")])
    let mut l_name : JV := (<- JR.call l_attrNode "getValue_0" #[])
    let mut l_nodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    if JR.truth (<- JR.gt (<- JR.call l_nodeList "getLength_0" #[]) (JV.int 1)) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Constructing Complete TransformInfo Node For: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_name])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " with ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(JR.toI (<- JR.call l_nodeList "getLength_0" #[]))])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " children")])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "TransformInfoObjectConfigComponent(Node node)")])
            pure ()
        let mut l_objectFileNameNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField l_transformInfoData "OBJECTFILENAME"), l_nodeList])
        let mut l_objectFileName : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_objectFileNameNode])
        let mut l_objectConfigFileNameNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField l_transformInfoData "OBJECTCONFIGFILENAME"), l_nodeList])
        let mut l_objectConfigFileName : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_objectConfigFileNameNode])
        let mut l_templateFileNameNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField l_transformInfoData "TEMPLATEFILENAME"), l_nodeList])
        let mut l_templateFileName : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_templateFileNameNode])
        let mut l_dataFileNameNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField l_transformInfoData "DATAFILENAME"), l_nodeList])
        let mut l_dataFileName : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_dataFileNameNode])
        JR.setField this "transformInfoInterface" (<- JR.new "TransformInfo" #[l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName])
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Constructing Partial TransformInfo Node For: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_name])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " with ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(JR.toI (<- JR.call l_nodeList "getLength_0" #[]))])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " children")])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "TransformInfoObjectConfigComponent(Node node)")])
            pure ()
        JR.setField this "transformInfoInterface" (<- JR.new "TransformInfo" #[l_name])
        pure ()
    let mut l_templateAttrNode : JV := (<- JR.call l_attributes "getNamedItem_1" #[(<- JR.getField l_transformInfoData "MAPPED")])
    if JR.truth (<- JR.ne l_templateAttrNode JV.null) then
        JR.setField this "mappedName" (<- JR.call l_templateAttrNode "getValue_0" #[])
        pure ()
    else
        JR.setField this "mappedName" (<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getName_0" #[])
        pure ()
    pure this


def jinit_1_TransformInfoInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    JR.setField this "mappedName" (<- JR.call l_transformInfoInterface "getName_0" #[])
    pure this


def jinit_2_TransformInfoInterface_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_mappedName : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    JR.setField this "mappedName" l_mappedName
    pure this


def jinit_2_String_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_mappedName : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "transformInfoInterface" (<- JR.new "TransformInfo" #[l_name])
    JR.setField this "mappedName" l_mappedName
    pure this

initialize JR.registerClass {
    name := "TransformInfoDomNode",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfoDomNode",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("transformInfoInterface", JV.null), ("mappedName", JV.null)],
    statics := #[],
    methods := #[
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("getMappedName_0", #[], false, m_getMappedName_0), 
        ("getReplaceKey_0", #[], false, m_getReplaceKey_0), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1_TransformInfoInterface), 
        ("jinit_2", #["TransformInfoInterface", "String"], false, jinit_2_TransformInfoInterface_String), 
        ("jinit_2", #["String", "String"], false, jinit_2_String_String)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoDomNode


