-- Generated Code Do Not Modify
-- package org.allbinary.business.category
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getCategoryInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "categoryInterface")


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME")])
    let mut l_childCategoryVector : JV := (<- JR.call (<- JR.getField this "categoryInterface") "getChildNodes_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Number Of Children: ") (<- JR.call l_childCategoryVector "size_0" #[])), this, (JV.str "toXmlNode")])
        pure ()
    let mut l_size : JV := (JR.asI (<- JR.call l_childCategoryVector "size_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_anyType : JV := (<- JR.call l_childCategoryVector "get_1" #[l_i])
            let mut l_categoryPropertiesInterface : JV := JV.null
            if JR.truth (<- JR.callStatic "InterfaceUtil" "isImplemented_2" #[(JV.str "CategoryPropertiesInterface"), l_anyType]) then
                l_categoryPropertiesInterface := l_anyType
                pure ()
            else
                if JR.truth (<- JR.callStatic "InterfaceUtil" "isImplemented_2" #[(JV.str "CategoryInterface"), l_anyType]) then
                    let mut l_categoryInterface : JV := l_anyType
                    l_categoryPropertiesInterface := (<- JR.call l_categoryInterface "getProperties_0" #[])
                    pure ()
                else
                    let mut l_isImpl : JV := (<- JR.callStatic "InterfaceUtil" "viewAll_2" #[(<- JR.call l_anyType "getClass_0" #[]), (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
                    throw (<- JR.new "Exception" #[(<- JR.concat (<- JR.concat (JV.str "CategoryView found unknown object.\n") (JV.str "Show Testing:")) l_isImpl)])
            let mut l_childCategoryNode : JV := (<- JR.call (<- JR.new "CategoryPropertiesView" #[l_categoryPropertiesInterface]) "toXmlNode_1" #[l_document])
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
    name := "CategoryView",
    javaName := "org.allbinary.business.category.CategoryView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("categoryInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getCategoryInterface_0", #[], false, m_getCategoryInterface_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["CategoryInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryView


