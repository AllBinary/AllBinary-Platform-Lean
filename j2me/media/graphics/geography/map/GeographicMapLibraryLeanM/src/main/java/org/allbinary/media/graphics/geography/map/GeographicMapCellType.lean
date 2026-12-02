-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicMapCellType

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GeographicMapCellType" "NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY" (<- JR.newArray "L" 1 #[(JV.int 0)])
    JR.setStatic "GeographicMapCellType" "NULL_GEOGRAPHIC_MAP_CELL_TYPE" (<- JR.new "GeographicMapCellType" #[(<- JR.getStatic "Integer" "MIN_VALUE"), (JV.int 0)])
    pure JV.null


def m_getType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "type"))


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(<- JR.getField this "type")]) "toString_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.asI (JR.arg jargs 0))
    let mut l_reset : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "type" (JR.asI l_type)
    if JR.truth (<- JR.ne l_type (<- JR.getStatic "Integer" "MIN_VALUE")) then
        let mut l_geographicMapCellTypeFactory : JV := (<- JR.callStatic "GeographicMapCellTypeFactory" "getInstance_0" #[])
        let mut l_geographicMapCellTypeArray : JV := (<- JR.call l_geographicMapCellTypeFactory "getGeographicMapCellTypeArray_0" #[])
        if JR.truth (<- JR.cor (<- JR.eq (<- JR.aget l_geographicMapCellTypeArray l_type) JV.null) (do pure (<- JR.eq l_reset (JV.int 1)))) then
            JR.aset l_geographicMapCellTypeArray l_type this
            pure ()
        else
            if JR.truth (<- JR.ne l_reset (JV.int (-1))) then
                throw (<- JR.new "RuntimeException" #[])
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GeographicMapCellType",
    javaName := "org.allbinary.media.graphics.geography.map.GeographicMapCellType",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("type", (JV.int 0))],
    statics := #[("NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY", JV.null), ("NULL_GEOGRAPHIC_MAP_CELL_TYPE", JV.null)],
    methods := #[
        ("getType_0", #[], false, m_getType_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_2", #["int", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicMapCellType


