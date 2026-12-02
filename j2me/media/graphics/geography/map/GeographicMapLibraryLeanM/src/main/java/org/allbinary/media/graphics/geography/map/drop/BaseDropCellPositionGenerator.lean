-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.drop
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BaseDropCellPositionGenerator

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.callInherited this "BaseDropCellPositionGenerator" "getClass_0" #[]) "getName_0" #[])


def m_update_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let mut l_geographicMapInterface : JV := (JR.arg jargs 1)
    pure JV.null


def m_isDropAllowedAt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    return (JV.bool true)


def m_processTick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryLayerManager : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BaseDropCellPositionGenerator",
    javaName := "org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator",
    super := "Object",
    interfaces := #["DropCellPositionGeneratorInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("update_2", #["AllBinaryGameLayerManager", "BasicGeographicMap"], false, m_update_2), 
        ("isDropAllowedAt_1", #["GeographicMapCellPosition"], false, m_isDropAllowedAt_1), 
        ("processTick_1", #["AllBinaryLayerManager"], false, m_processTick_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BaseDropCellPositionGenerator


