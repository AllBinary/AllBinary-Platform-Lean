-- Generated Code Do Not Modify
-- package org.allbinary.game.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DynamicRaceTracksPathPrinter

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_printAllPaths_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackGeographicMapInterfaceFactoryInterface : JV := (JR.arg jargs 0)
    let mut l_pathFindingInfo : JV := (JR.arg jargs 1)
    let mut l_size : JV := (JR.asI (JR.arg jargs 2))
    try
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_geographicMapInterface : JV := (<- JR.call l_raceTrackGeographicMapInterfaceFactoryInterface "getTrackInstance_1" #[(<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[l_index])])
                let mut l_list : JV := (<- JR.call (<- JR.callStatic "PathGenerator" "getInstance_0" #[]) "createList_4" #[l_geographicMapInterface, (<- JR.callStatic "RaceTrackRoadsGeographicMapCellHistoryFactory" "getInstance_0" #[]), l_pathFindingInfo, (JV.int 10)])
                let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (JV.str "Track ") l_index)])
                let _ := (<- JR.callInherited this "DynamicRaceTracksPathPrinter" "printPaths_1" #[l_list])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "PROCESS"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "RaceTracksPathPrinter" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DynamicRaceTracksPathPrinter",
    javaName := "org.allbinary.game.media.graphics.geography.map.racetrack.DynamicRaceTracksPathPrinter",
    super := "RaceTracksPathPrinter",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("printAllPaths_3", #["RaceTrackGeographicMapInterfaceFactoryInterface", "PathFindingInfo", "int"], false, m_printAllPaths_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DynamicRaceTracksPathPrinter


