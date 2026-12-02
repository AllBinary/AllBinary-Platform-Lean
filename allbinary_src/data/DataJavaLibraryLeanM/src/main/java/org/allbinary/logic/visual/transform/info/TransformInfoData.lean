-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoData

def jfields (this : JV) : JM JV := do
    JR.setField this "PARENT" (JV.str "TRANSFORM_INFO_PARENT")
    JR.setField this "MAPPED" (JV.str "TRANSFORM_INFO_MAPPED")
    JR.setField this "NAME" (JV.str "TRANSFORM_INFO_NAME")
    JR.setField this "DESCRIPTION" (JV.str "TRANSFORM_INFO_DESCRIPTION")
    JR.setField this "CATEGORY" (JV.str "TRANSFORM_INFO_CATEGORY")
    JR.setField this "OBJECTFILENAME" (JV.str "TRANSFORM_INFO_OBJECTFILENAME")
    JR.setField this "OBJECT" (JV.str "TRANSFORM_INFO_OBJECT")
    JR.setField this "OBJECTCONFIGFILENAME" (JV.str "TRANSFORM_INFO_OBJECTCONFIGFILENAME")
    JR.setField this "OBJECTCONFIG" (JV.str "TRANSFORM_INFO_OBJECTCONFIG")
    JR.setField this "TEMPLATEFILENAME" (JV.str "TRANSFORM_INFO_TEMPLATEFILENAME")
    JR.setField this "TEMPLATE" (JV.str "TRANSFORM_INFO_TEMPLATE")
    JR.setField this "DATAFILENAME" (JV.str "TRANSFORM_INFO_DATAFILENAME")
    JR.setField this "DATA" (JV.str "TRANSFORM_INFO_DATA")
    JR.setField this "LABEL" (JV.str "TRANSFORM_INFO_LABEL")
    JR.setField this "OWNER" (<- JR.concat (JV.str "OWNER_") (<- JR.getField this "NAME"))
    JR.setField this "PARTIAL" (<- JR.concat (JV.str "PARTIAL_") (<- JR.getField this "NAME"))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TransformInfoData" "instance" (<- JR.new "TransformInfoData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TransformInfoData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformInfoData",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfoData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("PARENT", JV.null), ("MAPPED", JV.null), ("NAME", JV.null), ("DESCRIPTION", JV.null), ("CATEGORY", JV.null), ("OBJECTFILENAME", JV.null), ("OBJECT", JV.null), ("OBJECTCONFIGFILENAME", JV.null), ("OBJECTCONFIG", JV.null), ("TEMPLATEFILENAME", JV.null), ("TEMPLATE", JV.null), ("DATAFILENAME", JV.null), ("DATA", JV.null), ("LABEL", JV.null), ("OWNER", JV.null), ("PARTIAL", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoData


