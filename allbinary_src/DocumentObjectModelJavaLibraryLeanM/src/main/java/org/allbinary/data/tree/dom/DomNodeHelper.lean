-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DomNodeHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFirstChildElement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parentNode : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call l_parentNode "getFirstChild_0" #[])
    if JR.truth (<- JR.cand (<- JR.ne l_node JV.null) (do pure (<- JR.ne (<- JR.call l_node "getNodeType_0" #[]) (<- JR.getStatic "Node" "ELEMENT_NODE")))) then
        let mut l_nodeList : JV := (<- JR.call l_parentNode "getChildNodes_0" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
                l_node := (<- JR.call l_nodeList "item_1" #[l_index])
                if JR.truth (<- JR.eq (<- JR.call l_node "getNodeType_0" #[]) (JV.int 1)) then
                    break
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    return l_node


def m_getTextNodeValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let mut l_nodeTextNode : JV := (<- JR.call l_node "getFirstChild_0" #[])
    if JR.truth (<- JR.ne l_nodeTextNode JV.null) then
        return (<- JR.call l_nodeTextNode "getNodeValue_0" #[])
    else
        return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    pure JV.null


def m_getTextNodeValue_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeName : JV := (JR.arg jargs 0)
    let mut l_nodeList : JV := (JR.arg jargs 1)
    let mut l_node : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[l_nodeName, l_nodeList])
    return (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_node])


def m_getTextNodesValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_nodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
            let mut l_nodeTextNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call l_nodeTextNode "getNodeType_0" #[]) (<- JR.getStatic "Node" "TEXT_NODE")) then
                if JR.truth (<- JR.ne l_nodeTextNode JV.null) then
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_nodeTextNode "getNodeValue_0" #[])])
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DomNodeHelper",
    javaName := "org.allbinary.data.tree.dom.DomNodeHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getFirstChildElement_1", #["Node"], true, m_getFirstChildElement_1), 
        ("getTextNodeValue_1", #["Node"], true, m_getTextNodeValue_1), 
        ("getTextNodeValue_2", #["String", "NodeList"], true, m_getTextNodeValue_2), 
        ("getTextNodesValue_1", #["Node"], true, m_getTextNodesValue_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DomNodeHelper


