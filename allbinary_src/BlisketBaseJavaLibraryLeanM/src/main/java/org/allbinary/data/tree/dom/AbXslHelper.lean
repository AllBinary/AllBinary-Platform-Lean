-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbXslHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AbXslHelper" "instance" (<- JR.new "AbXslHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AbXslHelper" "instance")


def m_translate_2_AbFile_AbFile (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xslFile : JV := (JR.arg jargs 0)
    let mut l_xmlFile : JV := (JR.arg jargs 1)
    return (<- JR.call this "translate_2" #[(<- JR.call l_xslFile "getAbsolutePath_0" #[]), (<- JR.call l_xmlFile "getAbsolutePath_0" #[])])


def m_translate_2_AbPath_AbPath (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xslPath : JV := (JR.arg jargs 0)
    let mut l_xmlPath : JV := (JR.arg jargs 1)
    return (<- JR.call this "translate_2" #[(<- JR.call l_xslPath "getPath_0" #[]), (<- JR.call l_xmlPath "getPath_0" #[])])


def m_translate_2_String_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xsltFilePath : JV := (JR.arg jargs 0)
    let mut l_xmlFilePath : JV := (JR.arg jargs 1)
    try
        let mut l_outputStream : JV := (<- JR.new "ByteArrayOutputStream" #[])
        return (<- JR.call (<- JR.call (<- JR.callStatic "XslHelper" "getInstance_0" #[]) "translate_3" #[(<- JR.new "StreamSource" #[l_xsltFilePath]), (<- JR.new "StreamSource" #[l_xmlFilePath]), (<- JR.new "StreamResult" #[l_outputStream])]) "toString_0" #[])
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
    pure this

initialize JR.registerClass {
    name := "AbXslHelper",
    javaName := "org.allbinary.data.tree.dom.AbXslHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("translate_2", #["AbFile", "AbFile"], false, m_translate_2_AbFile_AbFile), 
        ("translate_2", #["AbPath", "AbPath"], false, m_translate_2_AbPath_AbPath), 
        ("translate_2", #["String", "String"], false, m_translate_2_String_String), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbXslHelper


