-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.actions.script.condition.processors.output
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageTypes

def jfields (this : JV) : JM JV := do
    JR.setField this "vector" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_valueOf_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_imageTypes : JV := (<- JR.new "ImageTypes" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_anyType))) then break
            let mut l_imageType : JV := (<- JR.callStatic "InputImageType" "getInstance_1" #[(<- JR.aget l_anyType l_index)])
            let _ := (<- JR.call (<- JR.call l_imageTypes "getVector_0" #[]) "add_1" #[l_imageType])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_imageTypes


def m_getVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "vector")


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_newNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "ImageActionScriptOutputData" "TYPES")])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "vector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_imageType : JV := (<- JR.call (<- JR.getField this "vector") "get_1" #[l_index])
            let _ := (<- JR.call l_newNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createTextNode_3" #[l_document, (<- JR.getStatic "ImageActionScriptOutputData" "TYPE"), (<- JR.call l_imageType "getName_0" #[])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_newNode


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "ImageTypes: ")])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "vector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_imageType : JV := (<- JR.call (<- JR.getField this "vector") "get_1" #[l_index])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_imageType "getName_0" #[])])
            if JR.truth (<- JR.lt l_index (<- JR.sub l_size (JV.int 1))) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ", ")])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_nodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
            let mut l_childNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "ImageActionScriptOutputData" "TYPE")]) (JV.int 0)) then
                let mut l_nextImageTypeString : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                let _ := (<- JR.call (<- JR.call this "getVector_0" #[]) "add_1" #[(<- JR.callStatic "InputImageType" "getInstance_1" #[l_nextImageTypeString])])
                pure ()
            else
                throw (<- JR.new "Exception" #[(JV.str "ImageTypes Unknown Node")])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "ImageTypes",
    javaName := "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("vector", JV.null)],
    statics := #[],
    methods := #[
        ("valueOf_1", #["AnyArr"], true, m_valueOf_1), 
        ("getVector_0", #[], false, m_getVector_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["Node"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageTypes


