-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom.document
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DomDocumentHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonPhoneStrings : JV := (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[])
    let _ := (<- JR.callStatic "System" "setProperty_2" #[(JV.str "jdk.xml.maxElementDepth"), (<- JR.getField l_commonPhoneStrings "ZERO")])
    let _ := (<- JR.callStatic "System" "setProperty_2" #[(JV.str "jdk.xml.xpathExprOpLimit"), (<- JR.getField l_commonPhoneStrings "ZERO")])
    let _ := (<- JR.callStatic "System" "setProperty_2" #[(JV.str "jdk.xml.xpathTotalOpLimit"), (<- JR.getField l_commonPhoneStrings "ZERO")])
    let mut l_LIMIT : JV := (JV.str "500000")
    let _ := (<- JR.callStatic "System" "setProperty_2" #[(JV.str "jdk.xml.maxGeneralEntitySizeLimit"), l_LIMIT])
    let _ := (<- JR.callStatic "System" "setProperty_2" #[(JV.str "jdk.xml.totalEntitySizeLimit"), l_LIMIT])
    pure JV.null


def m_create_0 (this : JV) (jargs : Array JV) : JM JV := do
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


def m_create_1_InputStream (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputStream : JV := (JR.arg jargs 0)
    try
        let mut l_factory : JV := (<- JR.callStatic "DocumentBuilderFactory" "newInstance_0" #[])
        let mut l_builder : JV := (<- JR.call l_factory "newDocumentBuilder_0" #[])
        let mut l_document : JV := (<- JR.call l_builder "parse_1" #[l_inputStream])
        return l_document
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            throw l_e
        else
            throw jex1
    pure JV.null


def m_create_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xmlString : JV := (JR.arg jargs 0)
    try
        let mut l_factory : JV := (<- JR.callStatic "DocumentBuilderFactory" "newInstance_0" #[])
        let mut l_builder : JV := (<- JR.call l_factory "newDocumentBuilder_0" #[])
        let mut l_document : JV := (<- JR.call l_builder "parse_1" #[(<- JR.new "StringBufferInputStream" #[l_xmlString])])
        return l_document
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            throw l_e
        else
            throw jex2
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DomDocumentHelper",
    javaName := "org.allbinary.data.tree.dom.document.DomDocumentHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("init_0", #[], true, m_init_0), 
        ("create_0", #[], true, m_create_0), 
        ("create_1", #["InputStream"], true, m_create_1_InputStream), 
        ("create_1", #["String"], true, m_create_1_String), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DomDocumentHelper


