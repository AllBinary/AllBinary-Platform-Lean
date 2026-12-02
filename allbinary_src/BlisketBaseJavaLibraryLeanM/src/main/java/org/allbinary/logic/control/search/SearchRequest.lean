-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.search
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SearchRequest

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setStoreFront_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFront : JV := (JR.arg jargs 0)
    JR.setField this "storeFront" l_storeFront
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


def m_getStoreFront_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "storeFront")


def m_getParams_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "searchParams")


def m_getXslFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "xslFile")


def m_getFileBaseName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "pageName")


def m_getContentType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "contentType")


def m_getFileBaseNameNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "SearchData" "FILENAME"), (<- JR.call this "getFileBaseName_0" #[])])


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFront : JV := (JR.arg jargs 0)
    let mut l_searchParams : JV := (JR.arg jargs 1)
    let mut l_xslFile : JV := (JR.arg jargs 2)
    let mut l_contentType : JV := (JR.arg jargs 3)
    let mut l_propertiesHashMap : JV := (JR.arg jargs 4)
    let mut l_pageContext : JV := (JR.arg jargs 5)
    let _ <- JR.superInit "AbContext" this #[l_propertiesHashMap, l_pageContext]
    let _ <- jfields this
    JR.setField this "storeFront" l_storeFront
    JR.setField this "searchParams" l_searchParams
    JR.setField this "xslFile" l_xslFile
    JR.setField this "pageName" (<- JR.getField this "pageName")
    JR.setField this "contentType" l_contentType
    pure this

initialize JR.registerClass {
    name := "SearchRequest",
    javaName := "org.allbinary.logic.control.search.SearchRequest",
    super := "AbContext",
    interfaces := #[],
    isInterface := false,
    fields := #[("xslFile", JV.null), ("pageName", JV.null), ("contentType", JV.null), ("searchParams", JV.null), ("storeFront", JV.null)],
    statics := #[],
    methods := #[
        ("setStoreFront_1", #["StoreFrontInterface"], false, m_setStoreFront_1), 
        ("setParams_1", #["SearchParams"], false, m_setParams_1), 
        ("setXslFile_1", #["String"], false, m_setXslFile_1), 
        ("setFileBaseName_1", #["String"], false, m_setFileBaseName_1), 
        ("setContentType_1", #["String"], false, m_setContentType_1), 
        ("getStoreFront_0", #[], false, m_getStoreFront_0), 
        ("getParams_0", #[], false, m_getParams_0), 
        ("getXslFile_0", #[], false, m_getXslFile_0), 
        ("getFileBaseName_0", #[], false, m_getFileBaseName_0), 
        ("getContentType_0", #[], false, m_getContentType_0), 
        ("getFileBaseNameNode_1", #["Document"], false, m_getFileBaseNameNode_1), 
        ("jinit_6", #["StoreFrontInterface", "SearchParams", "String", "String", "HashMap", "PageContext"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SearchRequest


