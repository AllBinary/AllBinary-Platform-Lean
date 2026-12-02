-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CustomMapGeneratorBase

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_copyMapIntoCustomMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_getCustomMapArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_INT_ARRAY_ARRAY")


def m_getCustomType_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_column : JV := (JR.asI (JR.arg jargs 0))
    let mut l_row : JV := (JR.asI (JR.arg jargs 1))
    let mut l_currentType : JV := (JR.asI (JR.arg jargs 2))
    return (JR.asI (JV.int (-1)))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CustomMapGeneratorBase",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBase",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("copyMapIntoCustomMap_0", #[], false, m_copyMapIntoCustomMap_0), 
        ("getCustomMapArray_0", #[], false, m_getCustomMapArray_0), 
        ("getCustomType_3", #["int", "int", "int"], false, m_getCustomType_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CustomMapGeneratorBase


