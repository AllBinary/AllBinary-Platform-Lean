-- Generated Code Do Not Modify
-- package org.allbinary.business.category.store.theme
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreThemeCategoriesView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call (<- JR.new "StoreThemeCategoryView" #[(<- JR.getField this "categoryInterface")]) "toXmlNode_1" #[l_document])
    let mut l_childArray : JV := (<- JR.call (<- JR.call (<- JR.getField this "categoryInterface") "getChildNodes_0" #[]) "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_childArray))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_childCategoryInterface : JV := (<- JR.aget l_childArray l_i)
            let mut l_childCategoryNode : JV := (<- JR.call (<- JR.new "StoreThemeCategoriesView" #[l_childCategoryInterface]) "toXmlNode_1" #[l_document])
            let _ := (<- JR.call l_node "appendChild_1" #[l_childCategoryNode])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_node


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "categoryInterface" l_categoryInterface
    pure this

initialize JR.registerClass {
    name := "StoreThemeCategoriesView",
    javaName := "org.allbinary.business.category.store.theme.StoreThemeCategoriesView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("categoryInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["StoreThemeCategoryInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreThemeCategoriesView


