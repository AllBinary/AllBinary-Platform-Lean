-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SimpleTransform

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_transform_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputStream : JV := (<- JR.new "AbFileLocalInputStream" #[(<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[(<- JR.getField this "xsltFilePath")])])
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[(<- JR.new "AbFileLocalInputStream" #[(<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[(<- JR.getField this "dataFilePath")])])])
    let mut l_result : JV := (<- JR.call (<- JR.callStatic "XslHelper" "getInstance_0" #[]) "translate_2" #[(<- JR.new "StreamSource" #[l_inputStream]), (<- JR.new "StreamSource" #[(<- JR.new "StringBufferInputStream" #[(<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_document])])])])
    return l_result


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xsltFilePath : JV := (JR.arg jargs 0)
    let mut l_dataFilePath : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "xsltFilePath" l_xsltFilePath
    JR.setField this "dataFilePath" l_dataFilePath
    pure this

initialize JR.registerClass {
    name := "SimpleTransform",
    javaName := "org.allbinary.data.tree.dom.SimpleTransform",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("xsltFilePath", JV.null), ("dataFilePath", JV.null)],
    statics := #[],
    methods := #[
        ("transform_0", #[], false, m_transform_0), 
        ("jinit_2", #["AbPath", "AbPath"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SimpleTransform


