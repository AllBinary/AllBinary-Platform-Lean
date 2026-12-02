-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_XslHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "XslHelper" "instance" (<- JR.new "XslHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "XslHelper" "instance")


def m_translate_3_StreamSource_StreamSource_StreamResult (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xsltStreamSource : JV := (JR.arg jargs 0)
    let mut l_xmlStreamSource : JV := (JR.arg jargs 1)
    let mut l_streamResult : JV := (JR.arg jargs 2)
    try
        let mut l_transformerFactory : JV := (<- JR.callStatic "TransformerFactory" "newInstance_0" #[])
        let mut l_transformer : JV := (<- JR.call l_transformerFactory "newTransformer_1" #[l_xsltStreamSource])
        let _ := (<- JR.call l_transformer "transform_2" #[l_xmlStreamSource, l_streamResult])
        return (<- JR.call l_streamResult "getOutputStream_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            throw l_e
        else
            throw jex0
    pure JV.null


def m_translate_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resolver : JV := (JR.arg jargs 0)
    let mut l_xsltStreamSource : JV := (JR.arg jargs 1)
    let mut l_xmlStreamSource : JV := (JR.arg jargs 2)
    let mut l_streamResult : JV := (JR.arg jargs 3)
    try
        let mut l_tFactory : JV := (<- JR.callStatic "TransformerFactory" "newInstance_0" #[])
        let _ := (<- JR.call l_tFactory "setURIResolver_1" #[l_resolver])
        let mut l_transformer : JV := (<- JR.call l_tFactory "newTransformer_1" #[l_xsltStreamSource])
        let _ := (<- JR.call l_transformer "transform_2" #[l_xmlStreamSource, l_streamResult])
        return (<- JR.call l_streamResult "getOutputStream_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            throw l_e
        else
            throw jex1
    pure JV.null


def m_translateTemplate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_templates : JV := (JR.arg jargs 0)
    let mut l_xmlStreamSource : JV := (JR.arg jargs 1)
    try
        let mut l_outputStream : JV := (<- JR.new "ByteArrayOutputStream" #[])
        let mut l_streamResult : JV := (<- JR.new "StreamResult" #[l_outputStream])
        let _ := (<- JR.call (<- JR.call l_templates "newTransformer_0" #[]) "transform_2" #[l_xmlStreamSource, l_streamResult])
        return (<- JR.call (<- JR.call l_streamResult "getOutputStream_0" #[]) "toString_0" #[])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            throw l_e
        else
            throw jex2
    pure JV.null


def m_translate_2_StreamSource_Document (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xsltStreamSource : JV := (JR.arg jargs 0)
    let mut l_xmlDocument : JV := (JR.arg jargs 1)
    try
        let mut l_outputStream : JV := (<- JR.new "ByteArrayOutputStream" #[])
        return (<- JR.call (<- JR.call this "translate_3" #[l_xsltStreamSource, (<- JR.new "StreamSource" #[(<- JR.new "StringBufferInputStream" #[(<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_xmlDocument])])]), (<- JR.new "StreamResult" #[l_outputStream])]) "toString_0" #[])
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            throw l_e
        else
            throw jex3
    pure JV.null


def m_translate_2_StreamSource_StreamSource (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xsltStreamSource : JV := (JR.arg jargs 0)
    let mut l_xmlStreamSource : JV := (JR.arg jargs 1)
    try
        let mut l_outputStream : JV := (<- JR.new "ByteArrayOutputStream" #[])
        return (<- JR.call (<- JR.call this "translate_3" #[l_xsltStreamSource, l_xmlStreamSource, (<- JR.new "StreamResult" #[l_outputStream])]) "toString_0" #[])
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            throw l_e
        else
            throw jex4
    pure JV.null


def m_translate_3_URIResolver_StreamSource_StreamSource (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resolver : JV := (JR.arg jargs 0)
    let mut l_xsltStreamSource : JV := (JR.arg jargs 1)
    let mut l_xmlStreamSource : JV := (JR.arg jargs 2)
    try
        let mut l_outputStream : JV := (<- JR.new "ByteArrayOutputStream" #[])
        return (<- JR.call (<- JR.call this "translate_4" #[l_resolver, l_xsltStreamSource, l_xmlStreamSource, (<- JR.new "StreamResult" #[l_outputStream])]) "toString_0" #[])
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            throw l_e
        else
            throw jex5
    pure JV.null


def m_export_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_outputFile : JV := (JR.arg jargs 0)
    let mut l_xsltFilePath : JV := (JR.arg jargs 1)
    let mut l_xmlDocument : JV := (JR.arg jargs 2)
    try
        let _ := (<- JR.call l_outputFile "createNewFile_0" #[])
        let _ := (<- JR.call this "translate_3" #[(<- JR.new "StreamSource" #[l_xsltFilePath]), (<- JR.new "StreamSource" #[(<- JR.new "StringBufferInputStream" #[(<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_xmlDocument])])]), (<- JR.new "StreamResult" #[l_outputFile])])
        pure ()
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            throw l_e
        else
            throw jex6
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "XslHelper",
    javaName := "org.allbinary.data.tree.dom.XslHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("translate_3", #["StreamSource", "StreamSource", "StreamResult"], false, m_translate_3_StreamSource_StreamSource_StreamResult), 
        ("translate_4", #["URIResolver", "StreamSource", "StreamSource", "StreamResult"], false, m_translate_4), 
        ("translateTemplate_2", #["Templates", "StreamSource"], false, m_translateTemplate_2), 
        ("translate_2", #["StreamSource", "Document"], false, m_translate_2_StreamSource_Document), 
        ("translate_2", #["StreamSource", "StreamSource"], false, m_translate_2_StreamSource_StreamSource), 
        ("translate_3", #["URIResolver", "StreamSource", "StreamSource"], false, m_translate_3_URIResolver_StreamSource_StreamSource), 
        ("export_3", #["File", "String", "Document"], false, m_export_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_XslHelper


