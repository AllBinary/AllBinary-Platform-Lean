-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom.document
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_XmlDocumentHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "INDENT_NUMBER" (JV.str "indent-number")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "XmlDocumentHelper" "instance" (<- JR.new "XmlDocumentHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "XmlDocumentHelper" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_indent : JV := (JR.asI (JR.arg jargs 0))
    let mut l_ignoreDeclaration : JV := (JR.arg jargs 1)
    JR.setField this "indent" (JR.asI l_indent)
    JR.setField this "ignoreDeclaration" l_ignoreDeclaration
    pure JV.null


def m_createTransformer_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_indent : JV := (JR.asI (JR.arg jargs 0))
    let mut l_ignoreDeclaration : JV := (JR.arg jargs 1)
    let mut l_booleanFactory : JV := (<- JR.callStatic "BooleanFactory" "getInstance_0" #[])
    let mut l_transformerFactory : JV := (<- JR.callStatic "TransformerFactory" "newInstance_0" #[])
    let _ := (<- JR.call l_transformerFactory "setAttribute_2" #[(<- JR.getField this "INDENT_NUMBER"), l_indent])
    let mut l_transformer : JV := (<- JR.call l_transformerFactory "newTransformer_0" #[])
    let _ := (<- JR.call l_transformer "setOutputProperty_2" #[(<- JR.getStatic "OutputKeys" "ENCODING"), (<- JR.getField (<- JR.callStatic "CharacterSetData" "getInstance_0" #[]) "UTF_8")])
    let _ := (<- JR.call l_transformer "setOutputProperty_2" #[(<- JR.getStatic "OutputKeys" "OMIT_XML_DECLARATION"), (<- JR.cond l_ignoreDeclaration (do pure (<- JR.getField l_booleanFactory "YES")) (do pure (<- JR.getField l_booleanFactory "NO")))])
    let _ := (<- JR.call l_transformer "setOutputProperty_2" #[(<- JR.getStatic "OutputKeys" "INDENT"), (<- JR.getField l_booleanFactory "YES")])
    return l_transformer


def m_createTransformer_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_currentIndent : JV := (JR.asI (JV.int 0))
    let mut l_currentIgnoreDeclaration : JV := (JV.bool false)
    if true then
        l_currentIndent := (JR.asI (<- JR.getField this "indent"))
        l_currentIgnoreDeclaration := (<- JR.getField this "ignoreDeclaration")
        pure ()
    return (<- JR.call this "createTransformer_2" #[l_currentIndent, l_currentIgnoreDeclaration])


def m_format_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xmlString : JV := (JR.arg jargs 0)
    return (<- JR.call this "formatWithTransformer_2" #[l_xmlString, (<- JR.call this "createTransformer_0" #[])])


def m_formatWithTransformer_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xmlString : JV := (JR.arg jargs 0)
    let mut l_transformer : JV := (JR.arg jargs 1)
    let mut l_src : JV := (<- JR.new "InputSource" #[(<- JR.new "StringReader" #[l_xmlString])])
    let mut l_document : JV := (<- JR.call (<- JR.call (<- JR.callStatic "DocumentBuilderFactory" "newInstance_0" #[]) "newDocumentBuilder_0" #[]) "parse_1" #[l_src])
    let mut l_out : JV := (<- JR.new "StringWriter" #[])
    let _ := (<- JR.call l_transformer "transform_2" #[(<- JR.new "DOMSource" #[l_document]), (<- JR.new "StreamResult" #[l_out])])
    return (<- JR.call l_out "toString_0" #[])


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
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "init_2" #[(JV.int 4), (JV.bool true)])
    pure this

initialize JR.registerClass {
    name := "XmlDocumentHelper",
    javaName := "org.allbinary.data.tree.dom.document.XmlDocumentHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("INDENT_NUMBER", JV.null), ("indent", (JV.int 0)), ("ignoreDeclaration", (JV.bool false))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["int", "boolean"], false, m_init_2), 
        ("createTransformer_2", #["int", "boolean"], false, m_createTransformer_2), 
        ("createTransformer_0", #[], false, m_createTransformer_0), 
        ("format_1", #["String"], false, m_format_1), 
        ("formatWithTransformer_2", #["String", "Transformer"], false, m_formatWithTransformer_2), 
        ("toString_1", #["Document"], true, m_toString_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_XmlDocumentHelper


