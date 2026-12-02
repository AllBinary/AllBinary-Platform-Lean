-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info.objectConfig
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoObjectConfig

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createDocument_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "document" (<- JR.callStatic "DomDocumentHelper" "create_0" #[])
    let mut l_objectConfigNode : JV := (<- JR.call (<- JR.getField this "document") "createElement_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "NAME")])
    let _ := (<- JR.call (<- JR.getField this "document") "appendChild_1" #[l_objectConfigNode])
    pure JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "ownerTransformInfoInterface")


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "document")


def m_setDocument_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    JR.setField this "document" l_document
    pure JV.null


def m_containsView_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_objectConfigNode : JV := (<- JR.call (<- JR.call (<- JR.getField this "document") "getElementsByTagName_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "NAME")]) "item_1" #[(JV.int 0)])
    let mut l_viewNodeList : JV := (<- JR.call l_objectConfigNode "getChildNodes_0" #[])
    let mut l_numberOfViews : JV := (JR.asI (<- JR.call l_viewNodeList "getLength_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_numberOfViews)) then break
            let mut l_viewNode : JV := (<- JR.call l_viewNodeList "item_1" #[l_index])
            let mut l_viewAttributes : JV := (<- JR.call l_viewNode "getAttributes_0" #[])
            let mut l_attrNode : JV := (<- JR.call l_viewAttributes "getNamedItem_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "NAME")])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_transformInfoInterface "getName_0" #[]) "compareTo_1" #[(<- JR.call l_attrNode "getValue_0" #[])]) (JV.int 0)) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def m_getTemplateAttributes_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_componentNode : JV := (<- JR.call (<- JR.call (<- JR.getField this "document") "getElementsByTagName_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "NAME")]) "item_1" #[(JV.int 0)])
    return (<- JR.call l_componentNode "getAttributes_0" #[])


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_attrNode : JV := (<- JR.call (<- JR.call this "getTemplateAttributes_0" #[]) "getNamedItem_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "NAME")])
    return (<- JR.call l_attrNode "getValue_0" #[])


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_attrNode : JV := (<- JR.call (<- JR.call this "getTemplateAttributes_0" #[]) "getNamedItem_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "NAME")])
    let _ := (<- JR.call l_attrNode "setValue_1" #[l_name])
    pure JV.null


def m_getNodeVector_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeName : JV := (JR.arg jargs 0)
    let mut l_componentsNodeList : JV := (<- JR.call (<- JR.getField this "document") "getElementsByTagName_1" #[l_nodeName])
    if JR.truth (<- JR.cand (<- JR.ne l_componentsNodeList JV.null) (do pure (<- JR.gt (<- JR.call l_componentsNodeList "getLength_0" #[]) (JV.int 0)))) then
        let mut l_viewNodeVector : JV := (<- JR.callStatic "DomSearchHelper" "getAllNodes_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "NAME"), (<- JR.call (<- JR.call l_componentsNodeList "item_1" #[(JV.int 0)]) "getChildNodes_0" #[])])
        let mut l_numberOfViews : JV := (JR.asI (<- JR.call l_viewNodeVector "size_0" #[]))
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Number Of ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_nodeName])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Nodes: ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_numberOfViews])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "getNodeVector(nodename)")])
            pure ()
        return l_viewNodeVector
    return (<- JR.new "BasicArrayListD" #[])


def m_getTransformDomNodes_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeName : JV := (JR.arg jargs 0)
    let mut l_viewVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_viewNodeVector : JV := (<- JR.call this "getNodeVector_1" #[l_nodeName])
    let mut l_size : JV := (JR.asI (<- JR.call l_viewNodeVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_viewNode : JV := (<- JR.call l_viewNodeVector "get_1" #[l_index])
            let _ := (<- JR.call l_viewVector "add_1" #[(<- JR.new "TransformInfoDomNode" #[l_viewNode])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_viewVector


def m_getTransforms_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeName : JV := (JR.arg jargs 0)
    let mut l_viewVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_viewNodeVector : JV := (<- JR.call this "getNodeVector_1" #[l_nodeName])
    let mut l_size : JV := (JR.asI (<- JR.call l_viewNodeVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_viewNode : JV := (<- JR.call l_viewNodeVector "get_1" #[l_index])
            let _ := (<- JR.call l_viewVector "add_1" #[(<- JR.call (<- JR.new "TransformInfoDomNode" #[l_viewNode]) "getTransformInfoInterface_0" #[])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_viewVector


def m_getTransformsGroup_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_group : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Started: ") l_group), this, (JV.str "getTransformsGroup()")])
        pure ()
    let mut l_viewVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_GROUP : JV := (<- JR.getField (<- JR.callStatic "TransformInfosData" "getInstance_0" #[]) "GROUP")
    let mut l_componentsNodeList : JV := (<- JR.call (<- JR.getField this "document") "getElementsByTagName_1" #[l_GROUP])
    if JR.truth (<- JR.cand (<- JR.ne l_componentsNodeList JV.null) (do pure (<- JR.gt (<- JR.call l_componentsNodeList "getLength_0" #[]) (JV.int 0)))) then
        let mut l_componentsNode : JV := (<- JR.call l_componentsNodeList "item_1" #[(JV.int 0)])
        let mut l_length : JV := (JR.asI (<- JR.call l_componentsNodeList "getLength_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_length)) then break
                let mut l_node : JV := (<- JR.call l_componentsNodeList "item_1" #[l_index])
                let mut l_attributes : JV := (<- JR.call l_node "getAttributes_0" #[])
                let mut l_attrNode : JV := (<- JR.call l_attributes "getNamedItem_1" #[l_GROUP])
                let mut l_value : JV := (<- JR.call l_attrNode "getValue_0" #[])
                if JR.truth (<- JR.eq (<- JR.call l_value "compareTo_1" #[l_group]) (JV.int 0)) then
                    l_componentsNode := l_node
                    break
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let mut l_viewNodeVector : JV := (<- JR.callStatic "DomSearchHelper" "getAllNodes_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "NAME"), (<- JR.call l_componentsNode "getChildNodes_0" #[])])
        let mut l_numberOfViews : JV := (JR.asI (<- JR.call l_viewNodeVector "size_0" #[]))
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Number Of Nodes: ") l_numberOfViews), this, (JV.str "getTransformsGroup()")])
            pure ()
        let mut l_size : JV := (JR.asI (<- JR.call l_viewNodeVector "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_viewNode : JV := (<- JR.call l_viewNodeVector "get_1" #[l_index])
                let _ := (<- JR.call l_viewVector "add_1" #[(<- JR.new "TransformInfoDomNode" #[l_viewNode])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            if JR.truth (<- JR.eq l_componentsNodeList JV.null) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Number Of Nodes: NULL"), this, (JV.str "getTransformsGroup()")])
                pure ()
            else
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Number Of Nodes: 0"), this, (JV.str "getTransformsGroup()")])
                pure ()
            pure ()
        pure ()
    return l_viewVector


def m_getTransformDomNodes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getTransformDomNodes_1" #[(<- JR.getField (<- JR.callStatic "TransformInfosData" "getInstance_0" #[]) "GROUP")])


def m_getTransforms_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getTransforms_1" #[(<- JR.getField (<- JR.callStatic "TransformInfosData" "getInstance_0" #[]) "NAME")])


def m_getGroupTransforms_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getTransforms_1" #[(<- JR.getField (<- JR.callStatic "TransformInfosData" "getInstance_0" #[]) "GROUP")])


def m_getParentTransforms_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getTransforms_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "PARENT")])


def m_getRootNode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call (<- JR.getField this "document") "getElementsByTagName_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "NAME")]) "item_1" #[(JV.int 0)])


def m_setOutputTypeName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_outputTypeName : JV := (JR.arg jargs 0)
    JR.setField this "outputTypeName" l_outputTypeName
    pure JV.null


def m_getOutputTypeName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "outputTypeName")


def m_getInputOutputTypeName_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "InputOutputTypeData" "getInstance_0" #[]) "NAME"), (<- JR.call (<- JR.call this "getRootNode_0" #[]) "getChildNodes_0" #[])])
    return (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_node])


def m_getInputOutputTypeFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "InputOutputTypeData" "getInstance_0" #[]) "FILE"), (<- JR.call (<- JR.call this "getRootNode_0" #[]) "getChildNodes_0" #[])])
    return (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_node])


def m_getImportUriPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "XslData" "getInstance_0" #[]) "ROOT_IMPORT_URI"), (<- JR.call (<- JR.call this "getRootNode_0" #[]) "getChildNodes_0" #[])])
    return (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_node])


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.ne (<- JR.getField this "document") JV.null) then
            return (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.getField this "document")])
        else
            return JV.null
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "DOM Document error"), this, (<- JR.getField (<- JR.getField this "commonStrings") "TOSTRING")])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "ownerTransformInfoInterface" l_transformInfoInterface
    let _ := (<- JR.call this "createDocument_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "TransformInfo: ")])
        if JR.truth (<- JR.ne (<- JR.getField this "ownerTransformInfoInterface") JV.null) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "ownerTransformInfoInterface") "getName_0" #[])])
            pure ()
        else
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "No Owner!?#@")])
            pure ()
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nConstructed with document: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "toString_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "Constructor(TransformInfoInterface)")])
        pure ()
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_document : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "ownerTransformInfoInterface" l_transformInfoInterface
    JR.setField this "document" l_document
    let mut l_node : JV := (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[(<- JR.getField (<- JR.callStatic "OutputTypeData" "getInstance_0" #[]) "NAME"), (<- JR.call (<- JR.call this "getRootNode_0" #[]) "getChildNodes_0" #[])])
    if JR.truth (<- JR.ne l_node JV.null) then
        let _ := (<- JR.call this "setOutputTypeName_1" #[(<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_node])])
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "TransformInfo: ")])
        if JR.truth (<- JR.ne (<- JR.getField this "ownerTransformInfoInterface") JV.null) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "ownerTransformInfoInterface") "getName_0" #[])])
            pure ()
        else
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "No Owner!?#@")])
            pure ()
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nConstructed with document: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "toString_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "Constructor(TransformInfoInterface, Document)")])
        pure ()
    pure this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_type : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "ownerTransformInfoInterface" l_transformInfoInterface
    let _ := (<- JR.call this "createDocument_0" #[])
    let mut l_configNameAttr : JV := (<- JR.call (<- JR.getField this "document") "createAttribute_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "NAME")])
    let _ := (<- JR.call l_configNameAttr "setValue_1" #[l_name])
    let mut l_objectConfigNode : JV := (<- JR.call (<- JR.call (<- JR.getField this "document") "getElementsByTagName_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "NAME")]) "item_1" #[(JV.int 0)])
    let _ := (<- JR.call l_objectConfigNode "appendChild_1" #[l_configNameAttr])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "TransformInfo: ")])
        if JR.truth (<- JR.ne (<- JR.getField this "ownerTransformInfoInterface") JV.null) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "ownerTransformInfoInterface") "getName_0" #[])])
            pure ()
        else
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "No Owner!?#@")])
            pure ()
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nConstructed with document: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "toString_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "Constructor(TransformInfoInterface, name, type)")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "TransformInfoObjectConfig",
    javaName := "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig",
    super := "Object",
    interfaces := #["TransformInfoObjectConfigInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("ownerTransformInfoInterface", JV.null), ("document", JV.null), ("outputTypeName", JV.null)],
    statics := #[],
    methods := #[
        ("createDocument_0", #[], false, m_createDocument_0), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("setDocument_1", #["Document"], false, m_setDocument_1), 
        ("containsView_1", #["TransformInfoInterface"], false, m_containsView_1), 
        ("getTemplateAttributes_0", #[], false, m_getTemplateAttributes_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("getNodeVector_1", #["String"], false, m_getNodeVector_1), 
        ("getTransformDomNodes_1", #["String"], false, m_getTransformDomNodes_1), 
        ("getTransforms_1", #["String"], false, m_getTransforms_1), 
        ("getTransformsGroup_1", #["String"], false, m_getTransformsGroup_1), 
        ("getTransformDomNodes_0", #[], false, m_getTransformDomNodes_0), 
        ("getTransforms_0", #[], false, m_getTransforms_0), 
        ("getGroupTransforms_0", #[], false, m_getGroupTransforms_0), 
        ("getParentTransforms_0", #[], false, m_getParentTransforms_0), 
        ("getRootNode_0", #[], false, m_getRootNode_0), 
        ("setOutputTypeName_1", #["String"], false, m_setOutputTypeName_1), 
        ("getOutputTypeName_0", #[], false, m_getOutputTypeName_0), 
        ("getInputOutputTypeName_0", #[], false, m_getInputOutputTypeName_0), 
        ("getInputOutputTypeFile_0", #[], false, m_getInputOutputTypeFile_0), 
        ("getImportUriPath_0", #[], false, m_getImportUriPath_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1), 
        ("jinit_2", #["TransformInfoInterface", "Document"], false, jinit_2), 
        ("jinit_3", #["TransformInfoInterface", "String", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoObjectConfig


