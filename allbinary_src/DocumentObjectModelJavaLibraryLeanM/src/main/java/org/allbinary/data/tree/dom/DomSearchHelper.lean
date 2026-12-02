-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DomSearchHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getNodeNoThrow_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeName : JV := (JR.arg jargs 0)
    let mut l_nodeList : JV := (JR.arg jargs 1)
    let mut l_numberOfNodes : JV := (JR.asI (<- JR.call l_nodeList "getLength_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_numberOfNodes)) then break
            let mut l_node : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_node "getNodeName_0" #[]) "compareTo_1" #[l_nodeName]) (JV.int 0)) then
                return l_node
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return JV.null


def m_getNode_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeName : JV := (JR.arg jargs 0)
    let mut l_nodeList : JV := (JR.arg jargs 1)
    let mut l_node : JV := (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[l_nodeName, l_nodeList])
    if JR.truth (<- JR.ne l_node JV.null) then
        return l_node
    else
        throw (<- JR.new "Exception" #[(<- JR.concat l_nodeName (JV.str " Node Not Found in search"))])
    pure JV.null


def m_getChildNodeList_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeName : JV := (JR.arg jargs 0)
    let mut l_nodeList : JV := (JR.arg jargs 1)
    let mut l_node : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[l_nodeName, l_nodeList])
    return (<- JR.call l_node "getChildNodes_0" #[])


def m_getAllNodes_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeName : JV := (JR.arg jargs 0)
    let mut l_nodeList : JV := (JR.arg jargs 1)
    let mut l_vector : JV := (<- JR.callStatic "DomSearchHelper" "getAllNodesNoThrow_2" #[l_nodeName, l_nodeList])
    if JR.truth (<- JR.eq l_vector JV.null) then
        throw (<- JR.new "Exception" #[(<- JR.concat l_nodeName (JV.str " Node Not Found in search"))])
    else
        return l_vector
    pure JV.null


def m_getAllNodesNoThrow_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeName : JV := (JR.arg jargs 0)
    let mut l_nodeList : JV := (JR.arg jargs 1)
    let mut l_nodeVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_numberOfNodes : JV := (JR.asI (<- JR.call l_nodeList "getLength_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_numberOfNodes)) then break
            let mut l_node : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_node "getNodeName_0" #[]) "compareTo_1" #[l_nodeName]) (JV.int 0)) then
                let _ := (<- JR.call l_nodeVector "add_1" #[l_node])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_nodeVector


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DomSearchHelper",
    javaName := "org.allbinary.data.tree.dom.DomSearchHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getNodeNoThrow_2", #["String", "NodeList"], true, m_getNodeNoThrow_2), 
        ("getNode_2", #["String", "NodeList"], true, m_getNode_2), 
        ("getChildNodeList_2", #["String", "NodeList"], true, m_getChildNodeList_2), 
        ("getAllNodes_2", #["String", "NodeList"], true, m_getAllNodes_2), 
        ("getAllNodesNoThrow_2", #["String", "NodeList"], true, m_getAllNodesNoThrow_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DomSearchHelper


