-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoDomNodeView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_transformInfoData : JV := (<- JR.callStatic "TransformInfoData" "getInstance_0" #[])
    let mut l_subViewNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField l_transformInfoData "NAME")])
    let mut l_viewNameAttr : JV := (<- JR.call l_document "createAttribute_1" #[(<- JR.getField l_transformInfoData "NAME")])
    let _ := (<- JR.call l_viewNameAttr "setValue_1" #[(<- JR.call (<- JR.callInherited this "TransformInfoDomNodeView" "getTransformInfoInterface_0" #[]) "getName_0" #[])])
    let mut l_componentNodeAttributes : JV := (<- JR.call l_subViewNode "getAttributes_0" #[])
    let _ := (<- JR.call l_componentNodeAttributes "setNamedItem_1" #[l_viewNameAttr])
    if JR.truth (<- JR.ne (<- JR.callInherited this "TransformInfoDomNodeView" "getMappedName_0" #[]) JV.null) then
        let mut l_mappedNameAttr : JV := (<- JR.call l_document "createAttribute_1" #[(<- JR.getField l_transformInfoData "MAPPED")])
        let _ := (<- JR.call l_mappedNameAttr "setValue_1" #[(<- JR.callInherited this "TransformInfoDomNodeView" "getMappedName_0" #[])])
        let _ := (<- JR.call l_componentNodeAttributes "setNamedItem_1" #[l_mappedNameAttr])
        pure ()
    return l_subViewNode


def jinit_2_TransformInfoInterface_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_mapping : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TransformInfoDomNode" this #[l_transformInfoInterface, l_mapping]
    let _ <- jfields this
    pure this


def jinit_1_TransformInfoInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "TransformInfoDomNode" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this


def jinit_2_String_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_mappedName : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TransformInfoDomNode" this #[l_name, l_mappedName]
    let _ <- jfields this
    pure this


def jinit_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "TransformInfoDomNode" this #[l_name, JV.null]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformInfoDomNodeView",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView",
    super := "TransformInfoDomNode",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_2", #["TransformInfoInterface", "String"], false, jinit_2_TransformInfoInterface_String), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1_TransformInfoInterface), 
        ("jinit_2", #["String", "String"], false, jinit_2_String_String), 
        ("jinit_1", #["String"], false, jinit_1_String)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoDomNodeView


