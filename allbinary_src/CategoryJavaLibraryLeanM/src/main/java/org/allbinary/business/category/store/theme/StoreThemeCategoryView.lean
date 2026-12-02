-- Generated Code Do Not Modify
-- package org.allbinary.business.category.store.theme
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreThemeCategoryView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.callSuper "CategoryView" this "toXmlNode_1" #[l_document])
    let mut l_storeThemeCategoryInterface : JV := (<- JR.callInherited this "StoreThemeCategoryView" "getCategoryInterface_0" #[])
    let mut l_themeValidationArray : JV := (<- JR.call (<- JR.call l_storeThemeCategoryInterface "getThemes_0" #[]) "toArray_0" #[])
    let _ := (<- JR.callStatic "Arrays" "sort_2" #[l_themeValidationArray, (<- JR.new "ThemeComparator" #[])])
    let mut l_size : JV := (JR.asI (<- JR.alen l_themeValidationArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_themeValidation : JV := (<- JR.aget l_themeValidationArray l_index)
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_themeValidation "toXmlNode_1" #[l_document])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_node


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "CategoryView" this #[l_categoryInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StoreThemeCategoryView",
    javaName := "org.allbinary.business.category.store.theme.StoreThemeCategoryView",
    super := "CategoryView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["StoreThemeCategoryInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreThemeCategoryView


