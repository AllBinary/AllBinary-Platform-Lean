-- Generated Code Do Not Modify
-- package org.allbinary.game.ai.path
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicAIProcessor

def jfields (this : JV) : JM JV := do
    JR.setField this "geographicMapDirectionUtil" (<- JR.callStatic "GeographicMapDirectionUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setNewPath_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellHistory : JV := (JR.arg jargs 0)
    let mut l_chosenPathList : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "setGeographicMapCellHistory_1" #[l_geographicMapCellHistory])
    JR.setField this "geographicMapCellPositionBasicArrayList" l_chosenPathList
    let _ := (<- JR.call this "init_0" #[])
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "geographicMapCellPathHistoryInfo" (<- JR.new "GeographicMapCellPathHistoryInfo" #[])
    let _ := (<- JR.call (<- JR.getField this "geographicMapCellPathHistoryInfo") "setPreviousOnPathGeographicMapCellPosition_1" #[(<- JR.call (<- JR.getField this "geographicMapCellPositionBasicArrayList") "get_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "geographicMapCellPositionBasicArrayList") "size_0" #[]) (JV.int 1))])])
    let _ := (<- JR.call (<- JR.getField this "geographicMapCellPathHistoryInfo") "setNextOnPathGeographicMapCellPosition_1" #[(<- JR.call (<- JR.getField this "geographicMapCellPositionBasicArrayList") "get_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "geographicMapCellPositionBasicArrayList") "size_0" #[]) (JV.int 1))])])
    let _ := (<- JR.call this "update_0" #[])
    pure JV.null


def m_goTowardNextChosenOnPathPosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_currentGeographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_keyDirection : JV := (JR.asI (JV.int (-1)))
    let mut l_goToGeographicMapCellPosition : JV := (<- JR.call (<- JR.getField this "geographicMapCellPathHistoryInfo") "getNextChosenOnPathGeographicMapCellPosition_0" #[])
    let mut l_geographicMapDirectionData : JV := (<- JR.call (<- JR.getField this "geographicMapDirectionUtil") "getDirectionFromCellPositionToAdjacentCellPosition_2" #[l_currentGeographicMapCellPosition, l_goToGeographicMapCellPosition])
    if JR.truth (<- JR.eq l_geographicMapDirectionData (<- JR.getField (<- JR.callStatic "DirectionFactory" "getInstance_0" #[]) "NOT_BORDERED_WITH")) then
        l_geographicMapDirectionData := (<- JR.call (<- JR.getField this "geographicMapDirectionUtil") "getDirectionFromCellPositionToCellPosition_2" #[l_currentGeographicMapCellPosition, l_goToGeographicMapCellPosition])
        pure ()
    l_keyDirection := (JR.asI (<- JR.call (<- JR.getField this "basicAI") "getAIKeyPressedFromDirection_1" #[l_geographicMapDirectionData]))
    return (JR.asI l_keyDirection)


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "geographicMapCellPathHistoryInfo") "setNextUnvisitedOnPathGeographicMapCellPosition_1" #[(<- JR.call (<- JR.call this "getGeographicMapCellHistory_0" #[]) "getFirstUnvisited_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "geographicMapCellPathHistoryInfo") "setNextChosenOnPathGeographicMapCellPosition_1" #[(<- JR.call (<- JR.getField this "geographicMapCellPathHistoryInfo") "getNextUnvisitedOnPathGeographicMapCellPosition_0" #[])])
    pure JV.null


def m_processAI_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_myManager : JV := (JR.arg jargs 0)
    let mut l_currentGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_keyDirection : JV := (JR.asI (JV.int (-1)))
    if JR.truth (<- JR.call (<- JR.getField this "geographicMapCellPositionBasicArrayList") "contains_1" #[l_currentGeographicMapCellPosition]) then
        let _ := (<- JR.call this "update_0" #[])
        l_keyDirection := (JR.asI (<- JR.call this "goTowardNextChosenOnPathPosition_1" #[l_currentGeographicMapCellPosition]))
        let _ := (<- JR.call (<- JR.getField this "geographicMapCellPathHistoryInfo") "setPreviousOnPathGeographicMapCellPosition_1" #[l_currentGeographicMapCellPosition])
        pure ()
    else
        l_keyDirection := (JR.asI (<- JR.call this "goTowardNextChosenOnPathPosition_1" #[l_currentGeographicMapCellPosition]))
        pure ()
    return (JR.asI l_keyDirection)


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    JR.setField this "name" l_name
    pure JV.null


def m_getGeographicMapCellPathHistoryInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "geographicMapCellPathHistoryInfo")


def m_setGeographicMapCellPathHistoryInfo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPathHistoryInfo : JV := (JR.arg jargs 0)
    JR.setField this "geographicMapCellPathHistoryInfo" l_geographicMapCellPathHistoryInfo
    pure JV.null


def m_getGeographicMapCellHistory_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "geographicMapCellHistory")


def m_setGeographicMapCellHistory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellHistory : JV := (JR.arg jargs 0)
    JR.setField this "geographicMapCellHistory" l_geographicMapCellHistory
    pure JV.null


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellHistory : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPathHistoryInfo : JV := (JR.arg jargs 2)
    let mut l_chosenPathList : JV := (JR.arg jargs 3)
    let mut l_angleInfo : JV := (JR.arg jargs 4)
    let mut l_seed : JV := (JR.asI (JR.arg jargs 5))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    JR.setField this "geographicMapCellHistory" l_geographicMapCellHistory
    JR.setField this "geographicMapCellPositionBasicArrayList" l_chosenPathList
    JR.setField this "geographicMapCellPathHistoryInfo" l_geographicMapCellPathHistoryInfo
    let _ := (<- JR.call this "setName_1" #[l_name])
    let _ := (<- JR.call this "setNewPath_2" #[l_geographicMapCellHistory, l_chosenPathList])
    JR.setField this "basicAI" (<- JR.new "BasicDirectionAIHelper" #[(<- JR.call this "getName_0" #[]), l_angleInfo])
    pure this

initialize JR.registerClass {
    name := "BasicAIProcessor",
    javaName := "org.allbinary.game.ai.path.BasicAIProcessor",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("geographicMapCellHistory", JV.null), ("geographicMapCellPositionBasicArrayList", JV.null), ("geographicMapCellPathHistoryInfo", JV.null), ("basicAI", JV.null), ("geographicMapDirectionUtil", JV.null)],
    statics := #[],
    methods := #[
        ("setNewPath_2", #["GeographicMapCellHistory", "BasicArrayList"], false, m_setNewPath_2), 
        ("init_0", #[], false, m_init_0), 
        ("goTowardNextChosenOnPathPosition_1", #["GeographicMapCellPosition"], false, m_goTowardNextChosenOnPathPosition_1), 
        ("update_0", #[], false, m_update_0), 
        ("processAI_2", #["AllBinaryLayerManager", "GeographicMapCellPosition"], false, m_processAI_2), 
        ("getName_0", #[], false, m_getName_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("getGeographicMapCellPathHistoryInfo_0", #[], false, m_getGeographicMapCellPathHistoryInfo_0), 
        ("setGeographicMapCellPathHistoryInfo_1", #["GeographicMapCellPathHistoryInfo"], false, m_setGeographicMapCellPathHistoryInfo_1), 
        ("getGeographicMapCellHistory_0", #[], false, m_getGeographicMapCellHistory_0), 
        ("setGeographicMapCellHistory_1", #["GeographicMapCellHistory"], false, m_setGeographicMapCellHistory_1), 
        ("jinit_6", #["String", "GeographicMapCellHistory", "GeographicMapCellPathHistoryInfo", "BasicArrayList", "AngleInfo", "int"], false, jinit_6)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicAIProcessor


