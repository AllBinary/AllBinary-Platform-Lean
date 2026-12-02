-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.util
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformTemplateCustomizerUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TransformTemplateCustomizerUtil" "instance" (<- JR.new "TransformTemplateCustomizerUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TransformTemplateCustomizerUtil" "instance")


def m_getPageNameHack_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_viewName : JV := (JR.arg jargs 0)
    let mut l_storeName : JV := (JR.arg jargs 1)
    let mut l_SPACE : JV := (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")
    let mut l_ONE_EMPTY_STRING_ARRAY : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "ONE_EMPTY_STRING_ARRAY")
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.arrayOf "L" #[(<- JR.concat l_viewName l_SPACE)]), l_ONE_EMPTY_STRING_ARRAY])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.arrayOf "L" #[(<- JR.concat l_storeName l_SPACE)]), l_ONE_EMPTY_STRING_ARRAY])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.arrayOf "L" #[(<- JR.getField this "CUSTOMIZER_NAME")]), l_ONE_EMPTY_STRING_ARRAY])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.arrayOf "L" #[(<- JR.getField this "BODY_VIEWNAMEKEY")]), l_ONE_EMPTY_STRING_ARRAY])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.arrayOf "L" #[(<- JR.getField this "TITLE_VIEWNAMEKEY")]), l_ONE_EMPTY_STRING_ARRAY])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.arrayOf "L" #[(<- JR.getField this "GLOBALS_NEW")]), l_ONE_EMPTY_STRING_ARRAY])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.arrayOf "L" #[(<- JR.getField this "GLOBALS_INSERT")]), l_ONE_EMPTY_STRING_ARRAY])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.arrayOf "L" #[(<- JR.getField this "GLOBALS_DELETE")]), l_ONE_EMPTY_STRING_ARRAY])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.arrayOf "L" #[(<- JR.getField this "GLOBALS_EDIT")]), l_ONE_EMPTY_STRING_ARRAY])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.arrayOf "L" #[(<- JR.getField this "GLOBALS_UPDATE")]), l_ONE_EMPTY_STRING_ARRAY])
    let mut l_replace : JV := JV.null
    let mut l_rootViewName : JV := (<- JR.call l_replace "all_1" #[l_viewName])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "RootViewName for ObjectConfig: ") l_rootViewName), this, (JV.str "getPageNameHack")])
        pure ()
    return l_rootViewName


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_SPACE : JV := (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")
    JR.setField this "CUSTOMIZER_NAME" (<- JR.concat l_SPACE (<- JR.getStatic "CustomizerTransformInfoData" "NAME"))
    JR.setField this "BODY_VIEWNAMEKEY" (<- JR.concat l_SPACE (<- JR.getField (<- JR.callStatic "BodyData" "getInstance_0" #[]) "VIEWNAMEKEY"))
    JR.setField this "TITLE_VIEWNAMEKEY" (<- JR.concat l_SPACE (<- JR.getField (<- JR.callStatic "TitleData" "getInstance_0" #[]) "VIEWNAMEKEY"))
    JR.setField this "GLOBALS_NEW" (<- JR.concat (<- JR.getStatic "GLOBALS2" "NEW") l_SPACE)
    JR.setField this "GLOBALS_INSERT" (<- JR.concat (<- JR.getField l_commonStrings "INSERT") l_SPACE)
    JR.setField this "GLOBALS_DELETE" (<- JR.concat (<- JR.getField l_commonStrings "DELETE") l_SPACE)
    JR.setField this "GLOBALS_EDIT" (<- JR.concat (<- JR.getStatic "GLOBALS2" "EDIT") l_SPACE)
    JR.setField this "GLOBALS_UPDATE" (<- JR.concat (<- JR.getField l_commonStrings "UPDATE") l_SPACE)
    pure this

initialize JR.registerClass {
    name := "TransformTemplateCustomizerUtil",
    javaName := "org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("CUSTOMIZER_NAME", JV.null), ("BODY_VIEWNAMEKEY", JV.null), ("TITLE_VIEWNAMEKEY", JV.null), ("GLOBALS_NEW", JV.null), ("GLOBALS_INSERT", JV.null), ("GLOBALS_DELETE", JV.null), ("GLOBALS_EDIT", JV.null), ("GLOBALS_UPDATE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getPageNameHack_2", #["String", "String"], false, m_getPageNameHack_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformTemplateCustomizerUtil


