-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FakeLayerManager

def jfields (this : JV) : JM JV := do
    JR.setField this "geographicMapInterfaceArray" (<- JR.getStatic "BasicGeographicMap" "NULL_BASIC_GEOGRAPHIC_MAP_ARRAY")
    JR.setField this "cachedGeographicMapCellTypes" (<- JR.getStatic "GeographicMapCellType" "NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getGeographicMapInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "geographicMapInterfaceArray")


def m_setGeographicMapInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    JR.setField this "geographicMapInterfaceArray" l_geographicMapInterfaceArray
    JR.setField this "cachedGeographicMapCellTypes" (<- JR.newArray "L" 1 #[(<- JR.alen (<- JR.getField this "geographicMapInterfaceArray"))])
    pure JV.null


def m_geographicMapCellTypeArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "cachedGeographicMapCellTypes")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameInfo : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AllBinaryGameLayerManager" this #[(<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "BLACK"), (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "WHITE"), l_gameInfo]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FakeLayerManager",
    javaName := "org.allbinary.game.layer.FakeLayerManager",
    super := "AllBinaryGameLayerManager",
    interfaces := #["GeographicMapCompositeInterface"],
    isInterface := false,
    fields := #[("geographicMapInterfaceArray", JV.null), ("cachedGeographicMapCellTypes", JV.null)],
    statics := #[],
    methods := #[
        ("getGeographicMapInterface_0", #[], false, m_getGeographicMapInterface_0), 
        ("setGeographicMapInterface_1", #["BasicGeographicMapArr"], false, m_setGeographicMapInterface_1), 
        ("geographicMapCellTypeArray_0", #[], false, m_geographicMapCellTypeArray_0), 
        ("jinit_1", #["GameInfo"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FakeLayerManager


