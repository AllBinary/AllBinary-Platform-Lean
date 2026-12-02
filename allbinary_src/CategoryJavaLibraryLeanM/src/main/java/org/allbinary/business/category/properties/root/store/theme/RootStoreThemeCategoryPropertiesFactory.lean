-- Generated Code Do Not Modify
-- package org.allbinary.business.category.properties.root.store.theme
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RootStoreThemeCategoryPropertiesFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.getField this "categoryPropertiesInterface")
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "GET_INSTANCE"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "categoryPropertiesInterface" (<- JR.new "RootStoreThemeCategoryProperties" #[l_transformInfoInterface])
    pure this


def jinit_2_TransformInfoInterface_AbPath (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_abPath : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "categoryPropertiesInterface" (<- JR.new "RootStoreThemeCategoryProperties" #[l_transformInfoInterface, l_abPath])
    pure this


def jinit_2_TransformInfoInterface_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "categoryPropertiesInterface" (<- JR.new "RootStoreThemeCategoryProperties" #[l_transformInfoInterface, l_node])
    pure this


def jinit_2_TransformInfoInterface_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_categoryPropertiesHashMap : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "categoryPropertiesInterface" (<- JR.new "RootStoreThemeCategoryProperties" #[l_transformInfoInterface, l_categoryPropertiesHashMap])
    pure this

initialize JR.registerClass {
    name := "RootStoreThemeCategoryPropertiesFactory",
    javaName := "org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory",
    super := "Object",
    interfaces := #["CategoryPropertiesFactoryInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("categoryPropertiesInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getInstance_0", #[], false, m_getInstance_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1), 
        ("jinit_2", #["TransformInfoInterface", "AbPath"], false, jinit_2_TransformInfoInterface_AbPath), 
        ("jinit_2", #["TransformInfoInterface", "Node"], false, jinit_2_TransformInfoInterface_Node), 
        ("jinit_2", #["TransformInfoInterface", "HashMap"], false, jinit_2_TransformInfoInterface_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RootStoreThemeCategoryPropertiesFactory


