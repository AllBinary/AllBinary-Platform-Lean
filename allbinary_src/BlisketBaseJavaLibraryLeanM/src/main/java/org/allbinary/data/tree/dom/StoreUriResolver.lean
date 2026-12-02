-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreUriResolver

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "uriResolverStrings" (<- JR.callStatic "URIResolverStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_resolve_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_href : JV := (JR.arg jargs 0)
    let mut l_base : JV := (JR.arg jargs 1)
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let mut l_transformInfoHttpStoreInterface : JV := (<- JR.getField this "parentTransformInfoInterface")
        let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[])]) "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")]) "append_1" #[(<- JR.call l_transformInfoHttpStoreInterface "getStoreName_0" #[])]) "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")]) "append_1" #[l_href])
        let mut l_fileAbPath : JV := (<- JR.new "AbFilePath" #[(<- JR.call l_stringBuffer "toString_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XMLLOGGING")]) then
            let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "uriResolverStrings") "ATTEMPT")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_href])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "uriResolverStrings") "BASE")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_base])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "uriResolverStrings") "NEW_PATH")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fileAbPath "toString_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "uriResolverStrings") "NOTE")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "uriResolverStrings") "URL_GLOBAL")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "uriResolverStrings") "REQUIRED_EXTENSION")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "basicURIResolver") "getExtension_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "uriResolverStrings") "RESOLVE")])
            pure ()
        return (<- JR.new "StreamSource" #[(<- JR.call (<- JR.new "CryptFileReader" #[(<- JR.getField (<- JR.callStatic "TransformInfoTemplateData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"), (<- JR.getField (<- JR.callStatic "TransformInfoTemplateData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")]) "getInputStream_1" #[l_fileAbPath])])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["TransformerException"]) then
            let mut l_e : JV := jex0
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            throw (<- JR.new "TransformerException" #[l_e])
        else
            throw jex0
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.concat (<- JR.concat (<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[]) (<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")) (JV.str "{Store Name if Any}/{import url}"))
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            return (JV.str "StoreUriResolver - Does not work without webapp path should be changed")
        else
            throw jex1
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parentTransformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_basicURIResolver : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "parentTransformInfoInterface" l_parentTransformInfoInterface
    JR.setField this "basicURIResolver" l_basicURIResolver
    pure this

initialize JR.registerClass {
    name := "StoreUriResolver",
    javaName := "org.allbinary.data.tree.dom.StoreUriResolver",
    super := "Object",
    interfaces := #["URIResolver"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("uriResolverStrings", JV.null), ("basicURIResolver", JV.null), ("parentTransformInfoInterface", JV.null)],
    statics := #[],
    methods := #[
        ("resolve_2", #["String", "String"], false, m_resolve_2), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_2", #["TransformInfoInterface", "BasicUriResolver"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreUriResolver


