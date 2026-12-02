-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathFindingNode

def jfields (this : JV) : JM JV := do
    JR.setField this "parent" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    JR.setField this "geographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getParentP_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "parent")


def m_setGeographicMapCellPositionP_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    JR.setField this "geographicMapCellPosition" l_geographicMapCellPosition
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callInherited this "PathFindingNode" "getClass_0" #[]) "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "COLON_SEP")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Path: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "geographicMapCellPosition") "toString_0" #[])])
    let mut l_pathFindingNode : JV := (<- JR.call this "getParentP_0" #[])
    repeat
        if !(JR.truth (<- JR.ne l_pathFindingNode JV.null)) then break
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField l_pathFindingNode "geographicMapCellPosition") "toString_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")])
        l_pathFindingNode := (<- JR.call l_pathFindingNode "getParentP_0" #[])
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parent : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "parent" l_parent
    let _ := (<- JR.call this "setGeographicMapCellPositionP_1" #[l_geographicMapCellPosition])
    if JR.truth (<- JR.eq (<- JR.getField this "geographicMapCellPosition") (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) then
        throw (<- JR.new "Exception" #[(JV.str "No GeographicMapCellPosition")])
    pure this

initialize JR.registerClass {
    name := "PathFindingNode",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.PathFindingNode",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("parent", JV.null), ("geographicMapCellPosition", JV.null)],
    statics := #[],
    methods := #[
        ("getParentP_0", #[], false, m_getParentP_0), 
        ("setGeographicMapCellPositionP_1", #["GeographicMapCellPosition"], false, m_setGeographicMapCellPositionP_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_2", #["Any", "GeographicMapCellPosition"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFindingNode


