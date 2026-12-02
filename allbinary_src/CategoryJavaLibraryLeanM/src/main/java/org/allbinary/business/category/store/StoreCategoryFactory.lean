-- Generated Code Do Not Modify
-- package org.allbinary.business.category.store
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreCategoryFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_StoreCategoryFactory" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getRootInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "RootStoreCategoryPropertiesFactory" #[(<- JR.getField this "transformInfoInterface")])
        return (<- JR.new "Category" #[l_categoryPropertiesFactoryInterface])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StoreCategoryFactory") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreCategoryFactory" "commonStrings") "EXCEPTION"), this, (JV.str "getInstance(String, int)"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_getRootInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryPath : JV := (JR.arg jargs 0)
    try
        let mut l_level : JV := (JR.asI (<- JR.callStatic "CategoryUtil" "getPathLevel_1" #[l_categoryPath]))
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "RootStoreCategoryPropertiesFactory" #[(<- JR.getField this "transformInfoInterface"), l_categoryPath])
        return (<- JR.new "Category" #[l_categoryPropertiesFactoryInterface, l_level])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StoreCategoryFactory") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreCategoryFactory" "commonStrings") "EXCEPTION"), this, (JV.str "getInstance(String, int)"), l_e])
                pure ()
            return JV.null
        else
            throw jex1
    pure JV.null


def m_getRootInstanceFromNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    try
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "RootStoreCategoryPropertiesFactory" #[(<- JR.getField this "transformInfoInterface"), l_node])
        let mut l_categoryPath : JV := (<- JR.new "AbPath" #[(<- JR.callStatic "CategoryUtil" "getNameFromNode_1" #[l_node]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        let mut l_level : JV := (JR.asI (<- JR.callStatic "CategoryUtil" "getPathLevel_1" #[l_categoryPath]))
        return (<- JR.new "Category" #[l_categoryPropertiesFactoryInterface, l_level])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StoreCategoryFactory") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreCategoryFactory" "commonStrings") "EXCEPTION"), this, (JV.str "getInstance(String, int)"), l_e])
                pure ()
            return JV.null
        else
            throw jex2
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "CategoryAbstractFactory" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_StoreCategoryFactory") "putF_3" #[(<- JR.getField (<- JR.getInherited this "StoreCategoryFactory" "commonStrings") "START"), this, (JV.str "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")])
        pure ()
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    pure this

initialize JR.registerClass {
    name := "StoreCategoryFactory",
    javaName := "org.allbinary.business.category.store.StoreCategoryFactory",
    super := "CategoryAbstractFactory",
    interfaces := #["CategoryFactoryInterface"],
    isInterface := false,
    fields := #[("logUtil_StoreCategoryFactory", JV.null), ("transformInfoInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getRootInstance_0", #[], false, m_getRootInstance_0), 
        ("getRootInstance_1", #["AbPath"], false, m_getRootInstance_1), 
        ("getRootInstanceFromNode_1", #["Node"], false, m_getRootInstanceFromNode_1), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreCategoryFactory


