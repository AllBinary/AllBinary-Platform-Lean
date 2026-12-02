-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DomNodeListHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getVector_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeList : JV := (JR.arg jargs 0)
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_nodeList "getLength_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call l_vector "add_1" #[(<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[(<- JR.call l_nodeList "item_1" #[l_index])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_vector


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DomNodeListHelper",
    javaName := "org.allbinary.data.tree.dom.DomNodeListHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getVector_1", #["NodeList"], true, m_getVector_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DomNodeListHelper


