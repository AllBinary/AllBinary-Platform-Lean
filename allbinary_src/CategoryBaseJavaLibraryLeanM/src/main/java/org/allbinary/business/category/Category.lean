-- Generated Code Do Not Modify
-- package org.allbinary.business.category
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Category

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "childCategoryVector" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "typeVector" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "PROPERTIES" (<- JR.new "Integer" #[(JV.int 1)])
    JR.setField this "CATEGORY" (<- JR.new "Integer" #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "categoryPropertiesInterface") "getKey_0" #[])


def m_getRootFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rootAbPath : JV := (<- JR.new "AbPath" #[(<- JR.getStatic "Category" "NOT_ROOT"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let mut l_categoryInterface : JV := (<- JR.call (<- JR.getField this "categoryHierarchyInterface") "getRoot_0" #[])
    if JR.truth (<- JR.call (<- JR.call l_categoryInterface "getProperties_0" #[]) "isRoot_0" #[]) then
        let mut l_rootCategoryPropertiesInterface : JV := (<- JR.call l_categoryInterface "getProperties_0" #[])
        l_rootAbPath := (<- JR.call l_rootCategoryPropertiesInterface "getRootFilePath_0" #[])
        pure ()
    return l_rootAbPath


def m_getFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbPath" #[(<- JR.concat (<- JR.call (<- JR.call this "getRootFilePath_0" #[]) "toString_0" #[]) (<- JR.call (<- JR.call (<- JR.call this "getProperties_0" #[]) "getPath_1" #[(<- JR.call this "getHierarchy_0" #[])]) "toString_0" #[])), (<- JR.call (<- JR.call this "getProperties_0" #[]) "getFileName_0" #[])])


def m_getWebAppPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryInterface : JV := (<- JR.call (<- JR.getField this "categoryHierarchyInterface") "getRoot_0" #[])
    return (<- JR.call (<- JR.call l_categoryInterface "getProperties_0" #[]) "getWebAppPath_0" #[])


def m_getPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "categoryPropertiesInterface") "getPath_1" #[(<- JR.getField this "categoryHierarchyInterface")])


def m_addChildProperty_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryPropertiesInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "typeVector") "add_1" #[(<- JR.getField this "PROPERTIES")])
    return (<- JR.call (<- JR.getField this "childCategoryVector") "add_1" #[l_categoryPropertiesInterface])


def m_addChild_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "removeDuplicateChild_1" #[l_categoryInterface])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "adding"), this, (JV.str "addChild")])
        pure ()
    let mut l_childCategoryHierarchyInterface : JV := (<- JR.call l_categoryInterface "getHierarchy_0" #[])
    let _ := (<- JR.call l_childCategoryHierarchyInterface "setParent_1" #[this])
    let _ := (<- JR.call l_childCategoryHierarchyInterface "setRoot_1" #[(<- JR.call (<- JR.call this "getHierarchy_0" #[]) "getRoot_0" #[])])
    let _ := (<- JR.call l_categoryInterface "setHierarchy_1" #[l_childCategoryHierarchyInterface])
    let _ := (<- JR.call (<- JR.getField this "typeVector") "add_1" #[(<- JR.getField this "CATEGORY")])
    return (<- JR.call (<- JR.getField this "childCategoryVector") "add_1" #[l_categoryInterface])


def m_getChildNodes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "childCategoryVector")


def m_removeChild_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryInterface : JV := (JR.arg jargs 0)
    let mut l_removalVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_bool_return : JV := (JV.bool false)
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "childCategoryVector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            if JR.truth (<- JR.eq (<- JR.getField this "CATEGORY") (<- JR.call (<- JR.getField this "typeVector") "get_1" #[l_index])) then
                let mut l_anyType : JV := (<- JR.call (<- JR.getField this "childCategoryVector") "get_1" #[l_index])
                let mut l_currentCategoryInterface : JV := l_anyType
                if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.call l_currentCategoryInterface "getProperties_0" #[]) "getValue_0" #[]) "compareTo_1" #[(<- JR.call (<- JR.call l_categoryInterface "getProperties_0" #[]) "getValue_0" #[])]) (JV.int 0)) then
                    let _ := (<- JR.call l_removalVector "add_1" #[l_currentCategoryInterface])
                    l_bool_return := (JV.bool true)
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call this "removal_1" #[l_removalVector])
    return l_bool_return


def m_removal_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_removalVector : JV := (JR.arg jargs 0)
    let mut l_removalSize : JV := (JR.asI (<- JR.call l_removalVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_removalSize)) then break
            let mut l_anyType : JV := (<- JR.call l_removalVector "get_1" #[l_index])
            let mut l_objectIndex : JV := (JR.asI (<- JR.call (<- JR.getField this "childCategoryVector") "indexOf_1" #[l_anyType]))
            let _ := (<- JR.call (<- JR.getField this "typeVector") "remove_1" #[l_objectIndex])
            let _ := (<- JR.call (<- JR.getField this "childCategoryVector") "remove_1" #[l_objectIndex])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_removeDuplicateChild_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryInterface : JV := (JR.arg jargs 0)
    let mut l_removalVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_bool_return : JV := (JV.bool false)
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "childCategoryVector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_anyType : JV := (<- JR.call (<- JR.getField this "childCategoryVector") "get_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.getField this "PROPERTIES") (<- JR.call (<- JR.getField this "typeVector") "get_1" #[l_index])) then
                let mut l_categoryPropertiesInterface : JV := l_anyType
                if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.call l_categoryInterface "getProperties_0" #[]) "getValue_0" #[]) "compareTo_1" #[(<- JR.call l_categoryPropertiesInterface "getValue_0" #[])]) (JV.int 0)) then
                    let _ := (<- JR.call l_removalVector "add_1" #[l_categoryPropertiesInterface])
                    l_bool_return := (JV.bool true)
                    break
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.getField this "CATEGORY") (<- JR.call (<- JR.getField this "typeVector") "get_1" #[l_index])) then
                    let mut l_existingCategoryInterface : JV := l_anyType
                    let mut l_categoryPropertiesInterface : JV := (<- JR.call l_existingCategoryInterface "getProperties_0" #[])
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.call l_categoryInterface "getProperties_0" #[]) "getValue_0" #[]) "compareTo_1" #[(<- JR.call l_categoryPropertiesInterface "getValue_0" #[])]) (JV.int 0)) then
                        let _ := (<- JR.call l_removalVector "add_1" #[l_existingCategoryInterface])
                        l_bool_return := (JV.bool true)
                        break
                    pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call this "removal_1" #[l_removalVector])
    return l_bool_return


def m_isLeaf_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "childCategoryVector") JV.null) then
        throw (<- JR.new "Exception" #[(JV.str "Category Error")])
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "childCategoryVector") "size_0" #[]) (JV.int 0)) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_getProperties_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "categoryPropertiesInterface")


def m_setProperties_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryPropertiesInterface : JV := (JR.arg jargs 0)
    JR.setField this "categoryPropertiesInterface" l_categoryPropertiesInterface
    pure JV.null


def m_getHierarchy_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "categoryHierarchyInterface")


def m_setHierarchy_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryHierarchyInterface : JV := (JR.arg jargs 0)
    JR.setField this "categoryHierarchyInterface" l_categoryHierarchyInterface
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.getField this "categoryPropertiesInterface") "isValid_0" #[]) "booleanValue_0" #[])) then
        return (JV.bool false)
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "childCategoryVector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_anyType : JV := (<- JR.call (<- JR.getField this "childCategoryVector") "get_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.getField this "PROPERTIES") (<- JR.call (<- JR.getField this "typeVector") "get_1" #[l_index])) then
                let mut l_categoryPropertiesInterface : JV := l_anyType
                if JR.truth (JR.not (<- JR.call (<- JR.call l_categoryPropertiesInterface "isValid_0" #[]) "booleanValue_0" #[])) then
                    return (JV.bool false)
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.getField this "CATEGORY") (<- JR.call (<- JR.getField this "typeVector") "get_1" #[l_index])) then
                    let mut l_categoryInterface : JV := l_anyType
                    if JR.truth (JR.not (<- JR.call (<- JR.call l_categoryInterface "isValid_0" #[]) "booleanValue_0" #[])) then
                        return (JV.bool false)
                    pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool true)


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryHashMap : JV := (<- JR.call (<- JR.getField this "categoryPropertiesInterface") "toHashMap_0" #[])
    return l_categoryHashMap


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryVector : JV := (<- JR.call (<- JR.getField this "categoryPropertiesInterface") "toVector_0" #[])
    let _ := (<- JR.call l_categoryVector "add_1" #[(<- JR.getField this "childCategoryVector")])
    return l_categoryVector


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Category Name: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "categoryPropertiesInterface") "getValue_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nPath = ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call this "getPath_0" #[]) "toString_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nFile Path: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call this "getFilePath_0" #[]) "toString_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "log()")])
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryPropertiesFactoryInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR"), this, (JV.str "Category(CategoryPropertiesFactoryInterface)")])
        pure ()
    JR.setField this "categoryPropertiesInterface" (<- JR.call l_categoryPropertiesFactoryInterface "getInstance_0" #[])
    JR.setField this "categoryHierarchyInterface" (<- JR.new "CategoryHierarchy" #[this, this])
    let _ := (<- JR.call this "log_0" #[])
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryPropertiesFactoryInterface : JV := (JR.arg jargs 0)
    let mut l_level : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "categoryPropertiesInterface" (<- JR.call l_categoryPropertiesFactoryInterface "getInstance_0" #[])
    JR.setField this "categoryHierarchyInterface" (<- JR.new "CategoryHierarchy" #[this, this, l_level])
    let _ := (<- JR.call this "log_0" #[])
    pure this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rootCategoryInterface : JV := (JR.arg jargs 0)
    let mut l_parentCategoryInterface : JV := (JR.arg jargs 1)
    let mut l_categoryPropertiesFactoryInterface : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "categoryPropertiesInterface" (<- JR.call l_categoryPropertiesFactoryInterface "getInstance_0" #[])
    JR.setField this "categoryHierarchyInterface" (<- JR.new "CategoryHierarchy" #[l_rootCategoryInterface, l_parentCategoryInterface])
    let _ := (<- JR.call this "log_0" #[])
    pure this

initialize JR.registerClass {
    name := "Category",
    javaName := "org.allbinary.business.category.Category",
    super := "Object",
    interfaces := #["CategoryInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("categoryHierarchyInterface", JV.null), ("categoryPropertiesInterface", JV.null), ("childCategoryVector", JV.null), ("typeVector", JV.null), ("PROPERTIES", JV.null), ("CATEGORY", JV.null)],
    statics := #[("NOT_ROOT", (JV.str "This is not the root so it has no file path."))],
    methods := #[
        ("getKey_0", #[], false, m_getKey_0), 
        ("getRootFilePath_0", #[], false, m_getRootFilePath_0), 
        ("getFilePath_0", #[], false, m_getFilePath_0), 
        ("getWebAppPath_0", #[], false, m_getWebAppPath_0), 
        ("getPath_0", #[], false, m_getPath_0), 
        ("addChildProperty_1", #["CategoryPropertiesInterface"], false, m_addChildProperty_1), 
        ("addChild_1", #["CategoryInterface"], false, m_addChild_1), 
        ("getChildNodes_0", #[], false, m_getChildNodes_0), 
        ("removeChild_1", #["CategoryInterface"], false, m_removeChild_1), 
        ("removal_1", #["BasicArrayList"], false, m_removal_1), 
        ("removeDuplicateChild_1", #["CategoryInterface"], false, m_removeDuplicateChild_1), 
        ("isLeaf_0", #[], false, m_isLeaf_0), 
        ("getProperties_0", #[], false, m_getProperties_0), 
        ("setProperties_1", #["CategoryPropertiesInterface"], false, m_setProperties_1), 
        ("getHierarchy_0", #[], false, m_getHierarchy_0), 
        ("setHierarchy_1", #["CategoryHierarchyInterface"], false, m_setHierarchy_1), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("log_0", #[], false, m_log_0), 
        ("jinit_1", #["CategoryPropertiesFactoryInterface"], false, jinit_1), 
        ("jinit_2", #["CategoryPropertiesFactoryInterface", "int"], false, jinit_2), 
        ("jinit_3", #["CategoryInterface", "CategoryInterface", "CategoryPropertiesFactoryInterface"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Category


