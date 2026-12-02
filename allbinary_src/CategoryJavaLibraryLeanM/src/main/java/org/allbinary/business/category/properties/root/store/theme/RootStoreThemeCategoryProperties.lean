-- Generated Code Do Not Modify
-- package org.allbinary.business.category.properties.root.store.theme
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RootStoreThemeCategoryProperties

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoHttpStoreInterface : JV := (<- JR.getInherited this "RootStoreThemeCategoryProperties" "transformInfoInterface")
    let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call l_transformInfoHttpStoreInterface "getStoreName_0" #[])])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_storeFrontInterface "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "THEMEPATH")])
    let mut l_abPath : JV := (<- JR.new "AbPath" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let mut l_httpServletRequest : JV := (<- JR.call (<- JR.call l_transformInfoHttpStoreInterface "getPageContext_0" #[]) "getRequest_0" #[])
    JR.setInherited this "RootStoreThemeCategoryProperties" "webAppAbPath" (<- JR.new "AbPath" #[(<- JR.concat (<- JR.call l_httpServletRequest "getContextPath_0" #[]) (<- JR.call l_abPath "toString_0" #[])), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let _ := (<- JR.callInherited this "RootStoreThemeCategoryProperties" "setRootFilePath_1" #[(<- JR.new "AbPath" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[]) (<- JR.call l_abPath "toString_0" #[])), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "RootStoreCategoryProperties" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this


def jinit_2_TransformInfoInterface_AbPath (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_abPath : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "RootStoreCategoryProperties" this #[l_transformInfoInterface, l_abPath]
    let _ <- jfields this
    pure this


def jinit_2_TransformInfoInterface_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "RootStoreCategoryProperties" this #[l_transformInfoInterface, l_node]
    let _ <- jfields this
    pure this


def jinit_2_TransformInfoInterface_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_categoryPropertiesHashMap : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "RootStoreCategoryProperties" this #[l_transformInfoInterface, l_categoryPropertiesHashMap]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RootStoreThemeCategoryProperties",
    javaName := "org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryProperties",
    super := "RootStoreCategoryProperties",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("initPath_0", #[], false, m_initPath_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1), 
        ("jinit_2", #["TransformInfoInterface", "AbPath"], false, jinit_2_TransformInfoInterface_AbPath), 
        ("jinit_2", #["TransformInfoInterface", "Node"], false, jinit_2_TransformInfoInterface_Node), 
        ("jinit_2", #["TransformInfoInterface", "HashMap"], false, jinit_2_TransformInfoInterface_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RootStoreThemeCategoryProperties


