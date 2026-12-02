-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfosData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "TRANSFORM_INFOS_NAME")
    JR.setField this "GROUP" (JV.str "TRANSFORM_INFOS_GROUP")
    JR.setField this "ALL" (JV.str "TRANSFORM_INFOS_ALL")
    JR.setField this "PREVIEW" (JV.str "TRANSFORM_INFOS_PREVIEW")
    JR.setField this "SMALL_PREVIEW" (JV.str "TRANSFORM_INFOS_SMALL_PREVIEW")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TransformInfosData" "instance" (<- JR.new "TransformInfosData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TransformInfosData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformInfosData",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfosData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("GROUP", JV.null), ("ALL", JV.null), ("PREVIEW", JV.null), ("SMALL_PREVIEW", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfosData


