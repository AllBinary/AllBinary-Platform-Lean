-- Generated Code Do Not Modify
-- package org.allbinary.game.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathFindingInfoFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PathFindingInfoFactory" "instance" (<- JR.new "PathFindingInfoFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PathFindingInfoFactory" "instance")


def m_getInstancePathFindingInfo_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_graphArray : JV := (JR.arg jargs 1)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.getField l_commonStrings "START"), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
    let mut l_pathFindingInfo : JV := (<- JR.new "PathFindingInfo" #[(<- JR.new "PathFindingNodeCostInfoFactoryBase" #[]), (<- JR.new "BasicArrayListS" #[(JV.int 1)]), (<- JR.new "BasicArrayListS" #[(JV.int 1)])])
    let _ := (<- JR.call (<- JR.callStatic "RaceTrackRoadsGeographicMapCellHistoryFactory" "getInstance_0" #[]) "init_0" #[])
    let _ := (<- JR.callInherited this "PathFindingInfoFactory" "init_3" #[l_geographicMapInterface, l_pathFindingInfo, l_graphArray])
    return l_pathFindingInfo


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BasePathFindingInfoFactory" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PathFindingInfoFactory",
    javaName := "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory",
    super := "BasePathFindingInfoFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstancePathFindingInfo_2", #["BasicGeographicMap", "intArrArr"], false, m_getInstancePathFindingInfo_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFindingInfoFactory


