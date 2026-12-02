-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.search
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TableSearchRequest

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setKeywords_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "keywords" l_value
    pure JV.null


def m_setParams_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_searchParams : JV := (JR.arg jargs 0)
    JR.setField this "searchParams" l_searchParams
    pure JV.null


def m_setXslFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "xslFile" l_value
    pure JV.null


def m_setFileBaseName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "pageName" l_value
    pure JV.null


def m_setContentType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "contentType" l_value
    pure JV.null


def m_getKeywords_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "keywords")


def m_getParams_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "searchParams")


def m_getXslFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (<- JR.concat (<- JR.concat (<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[]) (<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")) (<- JR.getField this "xslFile"))
    return l_path


def m_getFileBaseName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "pageName")


def m_getContentType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "contentType")


def m_getFileBaseNameNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "SearchData" "FILENAME"), (<- JR.call this "getFileBaseName_0" #[])])


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keywords : JV := (JR.arg jargs 0)
    let mut l_searchParams : JV := (JR.arg jargs 1)
    let mut l_xslFile : JV := (JR.arg jargs 2)
    let mut l_contentType : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "keywords" l_keywords
    JR.setField this "searchParams" l_searchParams
    JR.setField this "xslFile" l_xslFile
    JR.setField this "pageName" (<- JR.getField this "pageName")
    JR.setField this "contentType" l_contentType
    pure this

initialize JR.registerClass {
    name := "TableSearchRequest",
    javaName := "org.allbinary.logic.control.search.TableSearchRequest",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("xslFile", JV.null), ("pageName", JV.null), ("contentType", JV.null), ("keywords", JV.null), ("searchParams", JV.null)],
    statics := #[],
    methods := #[
        ("setKeywords_1", #["String"], false, m_setKeywords_1), 
        ("setParams_1", #["SearchParams"], false, m_setParams_1), 
        ("setXslFile_1", #["String"], false, m_setXslFile_1), 
        ("setFileBaseName_1", #["String"], false, m_setFileBaseName_1), 
        ("setContentType_1", #["String"], false, m_setContentType_1), 
        ("getKeywords_0", #[], false, m_getKeywords_0), 
        ("getParams_0", #[], false, m_getParams_0), 
        ("getXslFile_0", #[], false, m_getXslFile_0), 
        ("getFileBaseName_0", #[], false, m_getFileBaseName_0), 
        ("getContentType_0", #[], false, m_getContentType_0), 
        ("getFileBaseNameNode_1", #["Document"], false, m_getFileBaseNameNode_1), 
        ("jinit_4", #["String", "SearchParams", "String", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TableSearchRequest


