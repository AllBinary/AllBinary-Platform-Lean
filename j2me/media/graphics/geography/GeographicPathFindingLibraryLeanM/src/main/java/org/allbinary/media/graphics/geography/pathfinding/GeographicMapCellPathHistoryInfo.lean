-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicMapCellPathHistoryInfo

def jfields (this : JV) : JM JV := do
    JR.setField this "previousGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    JR.setField this "previousOnPathGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    JR.setField this "nextUnvisitedOnPathGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    JR.setField this "nextOnPathGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    JR.setField this "nextChosenOnPathGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getPreviousGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "previousGeographicMapCellPosition")


def m_setPreviousGeographicMapCellPosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_previousGeographicMapCellPosition : JV := (JR.arg jargs 0)
    JR.setField this "previousGeographicMapCellPosition" l_previousGeographicMapCellPosition
    pure JV.null


def m_getPreviousOnPathGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "previousOnPathGeographicMapCellPosition")


def m_setPreviousOnPathGeographicMapCellPosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_previousOnPathGeographicMapCellPosition : JV := (JR.arg jargs 0)
    JR.setField this "previousOnPathGeographicMapCellPosition" l_previousOnPathGeographicMapCellPosition
    pure JV.null


def m_getNextUnvisitedOnPathGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "nextUnvisitedOnPathGeographicMapCellPosition")


def m_setNextUnvisitedOnPathGeographicMapCellPosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nextUnvisitedOnPathGeographicMapCellPosition : JV := (JR.arg jargs 0)
    JR.setField this "nextUnvisitedOnPathGeographicMapCellPosition" l_nextUnvisitedOnPathGeographicMapCellPosition
    pure JV.null


def m_getNextOnPathGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "nextOnPathGeographicMapCellPosition")


def m_setNextOnPathGeographicMapCellPosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nextOnPathGeographicMapCellPosition : JV := (JR.arg jargs 0)
    JR.setField this "nextOnPathGeographicMapCellPosition" l_nextOnPathGeographicMapCellPosition
    pure JV.null


def m_getNextChosenOnPathGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "nextChosenOnPathGeographicMapCellPosition")


def m_setNextChosenOnPathGeographicMapCellPosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nextChosenOnPathGeographicMapCellPosition : JV := (JR.arg jargs 0)
    JR.setField this "nextChosenOnPathGeographicMapCellPosition" l_nextChosenOnPathGeographicMapCellPosition
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GeographicMapCellPathHistoryInfo",
    javaName := "org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("previousGeographicMapCellPosition", JV.null), ("previousOnPathGeographicMapCellPosition", JV.null), ("nextUnvisitedOnPathGeographicMapCellPosition", JV.null), ("nextOnPathGeographicMapCellPosition", JV.null), ("nextChosenOnPathGeographicMapCellPosition", JV.null)],
    statics := #[],
    methods := #[
        ("getPreviousGeographicMapCellPosition_0", #[], false, m_getPreviousGeographicMapCellPosition_0), 
        ("setPreviousGeographicMapCellPosition_1", #["GeographicMapCellPosition"], false, m_setPreviousGeographicMapCellPosition_1), 
        ("getPreviousOnPathGeographicMapCellPosition_0", #[], false, m_getPreviousOnPathGeographicMapCellPosition_0), 
        ("setPreviousOnPathGeographicMapCellPosition_1", #["GeographicMapCellPosition"], false, m_setPreviousOnPathGeographicMapCellPosition_1), 
        ("getNextUnvisitedOnPathGeographicMapCellPosition_0", #[], false, m_getNextUnvisitedOnPathGeographicMapCellPosition_0), 
        ("setNextUnvisitedOnPathGeographicMapCellPosition_1", #["GeographicMapCellPosition"], false, m_setNextUnvisitedOnPathGeographicMapCellPosition_1), 
        ("getNextOnPathGeographicMapCellPosition_0", #[], false, m_getNextOnPathGeographicMapCellPosition_0), 
        ("setNextOnPathGeographicMapCellPosition_1", #["GeographicMapCellPosition"], false, m_setNextOnPathGeographicMapCellPosition_1), 
        ("getNextChosenOnPathGeographicMapCellPosition_0", #[], false, m_getNextChosenOnPathGeographicMapCellPosition_0), 
        ("setNextChosenOnPathGeographicMapCellPosition_1", #["GeographicMapCellPosition"], false, m_setNextChosenOnPathGeographicMapCellPosition_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicMapCellPathHistoryInfo


