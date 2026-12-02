-- Generated Code Do Not Modify
-- package org.allbinary.dom
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DomHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "DomHelper" "instance" (<- JR.new "DomHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "DomHelper" "instance")


def m_createDocument_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_factory : JV := (<- JR.callStatic "DocumentBuilderFactory" "newInstance_0" #[])
        let mut l_builder : JV := (<- JR.call l_factory "newDocumentBuilder_0" #[])
        let mut l_document : JV := (<- JR.call l_builder "newDocument_0" #[])
        return l_document
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            return JV.null
        else
            throw jex0
    pure JV.null


def m_createDocument_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xmlFile : JV := (JR.arg jargs 0)
    try
        let mut l_factory : JV := (<- JR.callStatic "DocumentBuilderFactory" "newInstance_0" #[])
        let mut l_builder : JV := (<- JR.call l_factory "newDocumentBuilder_0" #[])
        let mut l_document : JV := (<- JR.call l_builder "parse_1" #[l_xmlFile])
        return l_document
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            throw l_e
        else
            throw jex1
    pure JV.null


def m_toString_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_domSource : JV := (<- JR.new "DOMSource" #[l_document])
        let mut l_byteArrayOutputStream : JV := (<- JR.new "ByteArrayOutputStream" #[])
        let mut l_streamResult : JV := (<- JR.new "StreamResult" #[l_byteArrayOutputStream])
        let mut l_copyTransformerFactory : JV := (<- JR.callStatic "TransformerFactory" "newInstance_0" #[])
        let mut l_copyTransformer : JV := (<- JR.call l_copyTransformerFactory "newTransformer_0" #[])
        let _ := (<- JR.call l_copyTransformer "transform_2" #[l_domSource, l_streamResult])
        return (<- JR.call l_byteArrayOutputStream "toString_0" #[])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            throw l_e
        else
            throw jex2
    pure JV.null


def m_save_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_document : JV := (JR.arg jargs 1)
    try
        let mut l_copyTransformerFactory : JV := (<- JR.callStatic "TransformerFactory" "newInstance_0" #[])
        let mut l_copyTransformer : JV := (<- JR.call l_copyTransformerFactory "newTransformer_0" #[])
        let mut l_domSource : JV := (<- JR.new "DOMSource" #[l_document])
        let _ := (<- JR.call l_file "createNewFile_0" #[])
        let mut l_streamResult : JV := (<- JR.new "StreamResult" #[l_file])
        let _ := (<- JR.call l_copyTransformer "transform_2" #[l_domSource, l_streamResult])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            throw l_e
        else
            throw jex3
    pure JV.null


def m_getChildNodeList_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeName : JV := (JR.arg jargs 0)
    let mut l_nodeList : JV := (JR.arg jargs 1)
    let mut l_numberOfNodes : JV := (JR.asI (<- JR.call l_nodeList "getLength_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_numberOfNodes)) then break
            let mut l_node : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_node "getNodeName_0" #[]) "compareTo_1" #[l_nodeName]) (JV.int 0)) then
                return (<- JR.call l_node "getChildNodes_0" #[])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (<- JR.new "Exception" #[(<- JR.concat l_nodeName (JV.str " Node Not Found"))])


def m_getChildrenWithoutTextNodes_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeName : JV := (JR.arg jargs 0)
    let mut l_nodeList : JV := (JR.arg jargs 1)
    let mut l_list : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_childNodeList : JV := (<- JR.call this "getChildNodeList_2" #[l_nodeName, l_nodeList])
    let mut l_numberOfChildren : JV := (JR.asI (<- JR.call l_childNodeList "getLength_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_numberOfChildren)) then break
            let mut l_node : JV := (<- JR.call l_childNodeList "item_1" #[l_index])
            if JR.truth (<- JR.ne (<- JR.call l_node "getNodeType_0" #[]) (<- JR.getStatic "Node" "TEXT_NODE")) then
                let _ := (<- JR.call l_list "add_1" #[l_node])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_list


def m_getWithoutTextNodes_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeList : JV := (JR.arg jargs 0)
    let mut l_list : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_numberOfChildren : JV := (JR.asI (<- JR.call l_nodeList "getLength_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_numberOfChildren)) then break
            let mut l_node : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            if JR.truth (<- JR.ne (<- JR.call l_node "getNodeType_0" #[]) (<- JR.getStatic "Node" "TEXT_NODE")) then
                let _ := (<- JR.call l_list "add_1" #[l_node])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_list


def m_searchNodeList_2_String_NodeList (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeName : JV := (JR.arg jargs 0)
    let mut l_nodeList : JV := (JR.arg jargs 1)
    let mut l_numberOfNodes : JV := (JR.asI (<- JR.call l_nodeList "getLength_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_numberOfNodes)) then break
            let mut l_node : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "NodeName: ") (<- JR.call l_node "getNodeName_0" #[])), this, (JV.str "searchNodeList")])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_node "getNodeName_0" #[]) "compareTo_1" #[l_nodeName]) (JV.int 0)) then
                return l_node
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (<- JR.new "Exception" #[(<- JR.concat l_nodeName (JV.str " Node Not Found in search"))])


def m_searchNodeList_2_String_BasicArrayList (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeName : JV := (JR.arg jargs 0)
    let mut l_nodeList : JV := (JR.arg jargs 1)
    let mut l_numberOfNodes : JV := (JR.asI (<- JR.call l_nodeList "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_numberOfNodes)) then break
            let mut l_node : JV := (<- JR.call l_nodeList "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "NodeName: ") (<- JR.call l_node "getNodeName_0" #[])), this, (JV.str "searchNodeList")])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_node "getNodeName_0" #[]) "compareTo_1" #[l_nodeName]) (JV.int 0)) then
                return l_node
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (<- JR.new "Exception" #[(<- JR.concat l_nodeName (JV.str " Node Not Found in search"))])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DomHelper",
    javaName := "org.allbinary.dom.DomHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("createDocument_0", #[], false, m_createDocument_0), 
        ("createDocument_1", #["File"], false, m_createDocument_1), 
        ("toString_1", #["Document"], false, m_toString_1), 
        ("save_2", #["File", "Document"], false, m_save_2), 
        ("getChildNodeList_2", #["String", "NodeList"], false, m_getChildNodeList_2), 
        ("getChildrenWithoutTextNodes_2", #["String", "NodeList"], false, m_getChildrenWithoutTextNodes_2), 
        ("getWithoutTextNodes_1", #["NodeList"], false, m_getWithoutTextNodes_1), 
        ("searchNodeList_2", #["String", "NodeList"], false, m_searchNodeList_2_String_NodeList), 
        ("searchNodeList_2", #["String", "BasicArrayList"], false, m_searchNodeList_2_String_BasicArrayList), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DomHelper


