-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbTransformer

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "transformInfoInterface")


def m_setInputStream_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputStream : JV := (JR.arg jargs 0)
    JR.setField this "inputStream" l_inputStream
    pure JV.null


def m_setURIResolver_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_uriResolver : JV := (JR.arg jargs 0)
    JR.setField this "uriResolver" l_uriResolver
    pure JV.null


def m_getInputStream_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inputStream")


def m_getURIResolver_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "uriResolver")


def m_getStreamSource_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "StreamSource" #[(<- JR.call this "getInputStream_0" #[])])


def m_translate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xmlDocumentStr : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XMLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "xml: \n") l_xmlDocumentStr), this, (JV.str "translate(String xmlDocumentStr)")])
            pure ()
        if JR.truth (<- JR.eq (<- JR.call this "getURIResolver_0" #[]) JV.null) then
            throw (<- JR.new "Exception" #[(JV.str "No URIResolver")])
        let mut l_result : JV := (<- JR.call (<- JR.callStatic "XslHelper" "getInstance_0" #[]) "translate_3" #[(<- JR.call this "getURIResolver_0" #[]), (<- JR.new "StreamSource" #[(<- JR.call this "getInputStream_0" #[])]), (<- JR.new "StreamSource" #[(<- JR.new "StringBufferInputStream" #[l_xmlDocumentStr])])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XSLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "translated xml: ") l_result), this, (JV.str "translate(String xmlDocumentStr)")])
            pure ()
        let mut l_transformInfoObjectConfigGeneratorInterface : JV := (<- JR.call (<- JR.callStatic "TransformInfoObjectConfigGeneratorFactory" "getInstance_0" #[]) "getInstance_1" #[(<- JR.call this "getTransformInfoInterface_0" #[])])
        return (<- JR.call l_transformInfoObjectConfigGeneratorInterface "process_1" #[l_result])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call (<- JR.getField this "transformInfoInterface") "log_0" #[]), this, (JV.str "translate(document)"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    pure this

initialize JR.registerClass {
    name := "AbTransformer",
    javaName := "org.allbinary.logic.visual.transform.AbTransformer",
    super := "Object",
    interfaces := #["BasicTransformerInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("transformInfoInterface", JV.null), ("inputStream", JV.null), ("uriResolver", JV.null)],
    statics := #[],
    methods := #[
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("setInputStream_1", #["InputStream"], false, m_setInputStream_1), 
        ("setURIResolver_1", #["URIResolver"], false, m_setURIResolver_1), 
        ("getInputStream_0", #[], false, m_getInputStream_0), 
        ("getURIResolver_0", #[], false, m_getURIResolver_0), 
        ("getStreamSource_0", #[], false, m_getStreamSource_0), 
        ("translate_1", #["String"], false, m_translate_1), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbTransformer


