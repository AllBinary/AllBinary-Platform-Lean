-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasePathFindingInfoFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_pathFindingInfo : JV := (JR.arg jargs 1)
    let mut l_mapArray : JV := (JR.arg jargs 2)
    pure ()
    let _ := (<- JR.call (<- JR.call l_geographicMapInterface "getGeographicMapCellPositionFactory_0" #[]) "visit_1" #[(<- JR.newWith "BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor" this #[] #[this, l_geographicMapInterface, l_pathFindingInfo, l_mapArray])])
    pure JV.null


def m_addStartPathFindingNode_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingInfo : JV := (JR.arg jargs 0)
    let mut l_startGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let _ := (<- JR.call l_pathFindingInfo "addStartPathFindingNode_1" #[(<- JR.new "PathFindingNode" #[(<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT"), l_startGeographicMapCellPosition])])
    pure JV.null


def m_addEndPathFindingNode_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingInfo : JV := (JR.arg jargs 0)
    let mut l_endGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let _ := (<- JR.call l_pathFindingInfo "addEndPathFindingNode_1" #[(<- JR.new "PathFindingNode" #[(<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT"), l_endGeographicMapCellPosition])])
    pure JV.null


def m_getInstancePathFindingInfo_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_graphArray : JV := (JR.arg jargs 1)
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasePathFindingInfoFactory",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("init_3", #["BasicGeographicMap", "PathFindingInfo", "intArrArr"], false, m_init_3), 
        ("addStartPathFindingNode_2", #["PathFindingInfo", "GeographicMapCellPosition"], false, m_addStartPathFindingNode_2), 
        ("addEndPathFindingNode_2", #["PathFindingInfo", "GeographicMapCellPosition"], false, m_addEndPathFindingNode_2), 
        ("getInstancePathFindingInfo_2", #["BasicGeographicMap", "intArrArr"], false, m_getInstancePathFindingInfo_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasePathFindingInfoFactory


namespace jclass_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tiledLayer : JV := (JR.arg jargs 0)
    let mut l_cellPosition : JV := (JR.arg jargs 1)
    let mut l_row : JV := (JR.asI (<- JR.call l_cellPosition "getRow_0" #[]))
    let mut l_column : JV := (JR.asI (<- JR.call l_cellPosition "getColumn_0" #[]))
    try
        let mut l_cellTypeId : JV := (JR.asI (<- JR.aget (<- JR.aget (<- JR.getField this "mapArray") l_row) l_column))
        let mut l_geographicCellType : JV := (JR.asI (<- JR.call (<- JR.getField this "geographicMapInterface") "getCellTypeFromMapCellTypeInt_1" #[l_cellTypeId]))
        if JR.truth (<- JR.eq l_geographicCellType (<- JR.getField this "startLineId")) then
            let _ := (<- JR.call (<- JR.getField this "pathFindingInfoFactory") "addStartPathFindingNode_2" #[(<- JR.getField this "pathFindingInfo"), l_cellPosition])
            pure ()
        if JR.truth (<- JR.eq l_geographicCellType (<- JR.getField this "finishLineId")) then
            if JR.truth (<- JR.eq l_geographicCellType (<- JR.getField this "startLineId")) then
                let _ := (<- JR.call (<- JR.getField this "pathFindingInfoFactory") "addEndPathFindingNode_2" #[(<- JR.getField this "pathFindingInfo"), (<- JR.call (<- JR.call (<- JR.getField this "geographicMapInterface") "getGeographicMapCellPositionFactoryInterface_0" #[]) "getInstance_7" #[(<- JR.getField this "geographicMapInterface"), (<- JR.call l_cellPosition "getColumn_0" #[]), (<- JR.call l_cellPosition "getRow_0" #[]), (<- JR.call l_tiledLayer "getColumns_0" #[]), (<- JR.call l_tiledLayer "getRows_0" #[]), (<- JR.call l_tiledLayer "getCellWidth_0" #[]), (<- JR.call l_tiledLayer "getCellHeight_0" #[])])])
                pure ()
            else
                let _ := (<- JR.call (<- JR.getField this "pathFindingInfoFactory") "addEndPathFindingNode_2" #[(<- JR.getField this "pathFindingInfo"), l_cellPosition])
                pure ()
            pure ()
        let mut l_raceTrackGeographicMapCellTypeFactory : JV := (<- JR.call (<- JR.getField this "geographicMapInterface") "getGeographicMapCellTypeFactory_0" #[])
        let mut l_geographicMapCellTypeFactory : JV := (<- JR.callStatic "GeographicMapCellTypeFactory" "getInstance_0" #[])
        if JR.truth (<- JR.call l_raceTrackGeographicMapCellTypeFactory "isPath_1" #[(<- JR.call l_geographicMapCellTypeFactory "get_1" #[l_geographicCellType])]) then
            let _ := (<- JR.call (<- JR.callStatic "RaceTrackRoadsGeographicMapCellHistoryFactory" "getInstance_0" #[]) "track_1" #[l_cellPosition])
            pure ()
        else
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField (<- JR.getField this "pathFindingInfoFactory") "logUtil") "put_4" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField l_commonSeps "BRACKET_OPEN")]) "appendint_1" #[l_row]) "append_1" #[(<- JR.getField l_commonSeps "BRACKET_CLOSE")]) "append_1" #[(<- JR.getField l_commonSeps "BRACKET_OPEN")]) "appendint_1" #[l_column]) "append_1" #[(JV.str "] in [")]) "appendint_1" #[(<- JR.alen (<- JR.getField this "mapArray"))]) "append_1" #[(<- JR.getField l_commonSeps "BRACKET_CLOSE")]) "append_1" #[(<- JR.getField l_commonSeps "BRACKET_OPEN")]) "appendint_1" #[(<- JR.alen (<- JR.aget (<- JR.getField this "mapArray") (JV.int 0)))]) "append_1" #[(<- JR.getField l_commonSeps "BRACKET_CLOSE")]) "toString_0" #[]), this, (JV.str "visit"), l_e])
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingInfoFactory : JV := (JR.arg jargs 0)
    let mut l_geographicMapInterface : JV := (JR.arg jargs 1)
    let mut l_pathFindingInfo : JV := (JR.arg jargs 2)
    let mut l_mapArray : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "pathFindingInfoFactory" l_pathFindingInfoFactory
    JR.setField this "geographicMapInterface" l_geographicMapInterface
    JR.setField this "pathFindingInfo" l_pathFindingInfo
    JR.setField this "mapArray" l_mapArray
    let mut l_raceTrackGeographicMapCellTypeFactory : JV := (<- JR.call l_geographicMapInterface "getGeographicMapCellTypeFactory_0" #[])
    JR.setField this "startLineId" (JR.asI (<- JR.call l_raceTrackGeographicMapCellTypeFactory "getStartType_0" #[]))
    JR.setField this "finishLineId" (JR.asI (<- JR.call l_raceTrackGeographicMapCellTypeFactory "getEndType_0" #[]))
    pure this

initialize JR.registerClass {
    name := "BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory$1RaceTrackGeographicMapCellPositionFactoryInitVisitor",
    super := "Object",
    interfaces := #["GeographicMapCellPositionFactoryInitVisitorInterface"],
    isInterface := false,
    fields := #[("jouter", JV.null), ("startLineId", (JV.int 0)), ("finishLineId", (JV.int 0)), ("pathFindingInfoFactory", JV.null), ("geographicMapInterface", JV.null), ("pathFindingInfo", JV.null), ("mapArray", JV.null)],
    statics := #[],
    methods := #[
        ("visit_2", #["AllBinaryTiledLayer", "GeographicMapCellPosition"], false, m_visit_2), 
        ("jinit_4", #["BasePathFindingInfoFactory", "BasicGeographicMap", "PathFindingInfo", "intArrArr"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor


