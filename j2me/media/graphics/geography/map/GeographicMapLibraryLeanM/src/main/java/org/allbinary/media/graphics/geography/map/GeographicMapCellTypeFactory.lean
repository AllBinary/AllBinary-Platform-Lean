-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicMapCellTypeFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "geographicMapCellTypeArray" (<- JR.newArray "L" 1 #[(JV.int 512)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GeographicMapCellTypeFactory" "instance" (<- JR.new "GeographicMapCellTypeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GeographicMapCellTypeFactory" "instance")


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.aget (<- JR.getField this "geographicMapCellTypeArray") l_type)


def m_getGeographicMapCellTypeArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "geographicMapCellTypeArray")


def m_getStartType_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getEndType_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getEmptyType_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_isPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellType : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GeographicMapCellTypeFactory",
    javaName := "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("geographicMapCellTypeArray", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("get_1", #["int"], false, m_get_1), 
        ("getGeographicMapCellTypeArray_0", #[], false, m_getGeographicMapCellTypeArray_0), 
        ("getStartType_0", #[], false, m_getStartType_0), 
        ("getEndType_0", #[], false, m_getEndType_0), 
        ("getEmptyType_0", #[], false, m_getEmptyType_0), 
        ("isPath_1", #["GeographicMapCellType"], false, m_isPath_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicMapCellTypeFactory


