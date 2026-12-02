-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicMapCellPositionEvent

def jfields (this : JV) : JM JV := do
    JR.setField this "geographicMapCellPosition" (<- JR.getField (<- JR.callStatic "CellPositionFactory" "getInstance_0" #[]) "NONE")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let _ := (<- JR.callInherited this "GeographicMapCellPositionEvent" "setSource_1" #[l_anyType])
    pure JV.null


def m_setGeographicMapCellPosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    JR.setField this "geographicMapCellPosition" l_geographicMapCellPosition
    pure JV.null


def m_getGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "geographicMapCellPosition")


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "CellPositionEvent: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nGeographicMapCellPosition: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[(<- JR.call this "getGeographicMapCellPosition_0" #[])])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "AllBinaryEventObject" this #[l_anyType]
    let _ <- jfields this
    JR.setField this "geographicMapCellPosition" l_geographicMapCellPosition
    pure this

initialize JR.registerClass {
    name := "GeographicMapCellPositionEvent",
    javaName := "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent",
    super := "AllBinaryEventObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("geographicMapCellPosition", JV.null)],
    statics := #[],
    methods := #[
        ("init_1", #["Any"], false, m_init_1), 
        ("setGeographicMapCellPosition_1", #["GeographicMapCellPosition"], false, m_setGeographicMapCellPosition_1), 
        ("getGeographicMapCellPosition_0", #[], false, m_getGeographicMapCellPosition_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_2", #["Any", "CellPosition"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicMapCellPositionEvent


