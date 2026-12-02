-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoHttpStoreFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TransformInfoHttpStoreFactory" "instance" (<- JR.new "TransformInfoHttpStoreFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TransformInfoHttpStoreFactory" "instance")


def m_getInstance_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_databaseHashMap : JV := (JR.arg jargs 0)
    let mut l_propertiesHashMap : JV := (JR.arg jargs 1)
    let mut l_pageContext : JV := (JR.arg jargs 2)
    return (<- JR.new "TransformInfoHttpStore" #[l_databaseHashMap, l_propertiesHashMap, l_pageContext])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformInfoHttpStoreFactory",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreFactory",
    super := "Object",
    interfaces := #["TransformInfoFactoryInterface"],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_3", #["HashMap", "HashMap", "PageContext"], false, m_getInstance_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoHttpStoreFactory


