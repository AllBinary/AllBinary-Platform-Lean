-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvancedPlayerOwnedRTSLayers

def jfields (this : JV) : JM JV := do
    JR.setField this "unitsList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "waypointsList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "buildingList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "baseList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "garrisonList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "houseList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "labList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "factoryList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addUnit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "unitsList") "add_1" #[l_rtsLayer])
    let _ := (<- JR.call (<- JR.getInherited this "AdvancedPlayerOwnedRTSLayers" "rtsLayerList") "add_1" #[l_rtsLayer])
    pure JV.null


def m_addWaypoint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "waypointsList") "add_1" #[l_rtsLayer])
    let _ := (<- JR.call (<- JR.getInherited this "AdvancedPlayerOwnedRTSLayers" "rtsLayerList") "add_1" #[l_rtsLayer])
    pure JV.null


def m_addBase_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "baseList") "add_1" #[l_rtsLayer])
    let _ := (<- JR.call (<- JR.getField this "buildingList") "add_1" #[l_rtsLayer])
    let _ := (<- JR.call (<- JR.getInherited this "AdvancedPlayerOwnedRTSLayers" "rtsLayerList") "add_1" #[l_rtsLayer])
    pure JV.null


def m_addGarrison_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "garrisonList") "add_1" #[l_rtsLayer])
    let _ := (<- JR.call (<- JR.getField this "buildingList") "add_1" #[l_rtsLayer])
    let _ := (<- JR.call (<- JR.getInherited this "AdvancedPlayerOwnedRTSLayers" "rtsLayerList") "add_1" #[l_rtsLayer])
    pure JV.null


def m_addHouse_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "houseList") "add_1" #[l_rtsLayer])
    let _ := (<- JR.call (<- JR.getField this "buildingList") "add_1" #[l_rtsLayer])
    let _ := (<- JR.call (<- JR.getInherited this "AdvancedPlayerOwnedRTSLayers" "rtsLayerList") "add_1" #[l_rtsLayer])
    pure JV.null


def m_addLab_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "labList") "add_1" #[l_rtsLayer])
    let _ := (<- JR.call (<- JR.getField this "buildingList") "add_1" #[l_rtsLayer])
    let _ := (<- JR.call (<- JR.getInherited this "AdvancedPlayerOwnedRTSLayers" "rtsLayerList") "add_1" #[l_rtsLayer])
    pure JV.null


def m_addFactory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "factoryList") "add_1" #[l_rtsLayer])
    let _ := (<- JR.call (<- JR.getField this "buildingList") "add_1" #[l_rtsLayer])
    let _ := (<- JR.call (<- JR.getInherited this "AdvancedPlayerOwnedRTSLayers" "rtsLayerList") "add_1" #[l_rtsLayer])
    pure JV.null


def m_removeUnit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "unitsList") "remove_1" #[l_gameLayer])
    let _ := (<- JR.call (<- JR.getInherited this "AdvancedPlayerOwnedRTSLayers" "rtsLayerList") "remove_1" #[l_gameLayer])
    pure JV.null


def m_removeWaypoint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "waypointsList") "remove_1" #[l_gameLayer])
    let _ := (<- JR.call (<- JR.getInherited this "AdvancedPlayerOwnedRTSLayers" "rtsLayerList") "remove_1" #[l_gameLayer])
    pure JV.null


def m_getUnitsList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "unitsList")


def m_getWaypointsList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "waypointsList")


def m_getBaseList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "baseList")


def m_getGarrisonList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "garrisonList")


def m_getHouseList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "houseList")


def m_getLabList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "labList")


def m_getFactoryList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "factoryList")


def m_getTotalBuildings_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.add (<- JR.add (<- JR.add (<- JR.add (<- JR.call (<- JR.getField this "baseList") "size_0" #[]) (<- JR.call (<- JR.getField this "garrisonList") "size_0" #[])) (<- JR.call (<- JR.getField this "houseList") "size_0" #[])) (<- JR.call (<- JR.getField this "labList") "size_0" #[])) (<- JR.call (<- JR.getField this "factoryList") "size_0" #[])))


def m_removeBuilding_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "buildingList") "add_1" #[l_layerInterface])
    if JR.truth (<- JR.call (<- JR.call this "getBaseList_0" #[]) "remove_1" #[l_layerInterface]) then
        let _ := (<- JR.call (<- JR.getInherited this "AdvancedPlayerOwnedRTSLayers" "rtsLayerList") "remove_1" #[l_layerInterface])
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.call this "getFactoryList_0" #[]) "remove_1" #[l_layerInterface]) then
            let _ := (<- JR.call (<- JR.getInherited this "AdvancedPlayerOwnedRTSLayers" "rtsLayerList") "remove_1" #[l_layerInterface])
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.call this "getGarrisonList_0" #[]) "remove_1" #[l_layerInterface]) then
                let _ := (<- JR.call (<- JR.getInherited this "AdvancedPlayerOwnedRTSLayers" "rtsLayerList") "remove_1" #[l_layerInterface])
                pure ()
            else
                if JR.truth (<- JR.call (<- JR.call this "getLabList_0" #[]) "remove_1" #[l_layerInterface]) then
                    let _ := (<- JR.call (<- JR.getInherited this "AdvancedPlayerOwnedRTSLayers" "rtsLayerList") "remove_1" #[l_layerInterface])
                    pure ()
                else
                    if JR.truth (<- JR.call (<- JR.call this "getHouseList_0" #[]) "remove_1" #[l_layerInterface]) then
                        let _ := (<- JR.call (<- JR.getInherited this "AdvancedPlayerOwnedRTSLayers" "rtsLayerList") "remove_1" #[l_layerInterface])
                        pure ()
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callSuper "PlayerOwnedRTSLayers" this "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Bases: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call (<- JR.call this "getBaseList_0" #[]) "size_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Factory: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call (<- JR.call this "getFactoryList_0" #[]) "size_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Garrison: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call (<- JR.call this "getGarrisonList_0" #[]) "size_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Labs: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call (<- JR.call this "getLabList_0" #[]) "size_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Houses: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call (<- JR.call this "getHouseList_0" #[]) "size_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Waypoints: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call (<- JR.call this "getWaypointsList_0" #[]) "size_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Units: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call (<- JR.call this "getUnitsList_0" #[]) "size_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_getBuildingList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "buildingList")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "PlayerOwnedRTSLayers" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AdvancedPlayerOwnedRTSLayers",
    javaName := "org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers",
    super := "PlayerOwnedRTSLayers",
    interfaces := #[],
    isInterface := false,
    fields := #[("unitsList", JV.null), ("waypointsList", JV.null), ("buildingList", JV.null), ("baseList", JV.null), ("garrisonList", JV.null), ("houseList", JV.null), ("labList", JV.null), ("factoryList", JV.null)],
    statics := #[],
    methods := #[
        ("addUnit_1", #["RTSLayer"], false, m_addUnit_1), 
        ("addWaypoint_1", #["RTSLayer"], false, m_addWaypoint_1), 
        ("addBase_1", #["RTSLayer"], false, m_addBase_1), 
        ("addGarrison_1", #["RTSLayer"], false, m_addGarrison_1), 
        ("addHouse_1", #["RTSLayer"], false, m_addHouse_1), 
        ("addLab_1", #["RTSLayer"], false, m_addLab_1), 
        ("addFactory_1", #["RTSLayer"], false, m_addFactory_1), 
        ("removeUnit_1", #["AllBinaryGameLayer"], false, m_removeUnit_1), 
        ("removeWaypoint_1", #["AllBinaryGameLayer"], false, m_removeWaypoint_1), 
        ("getUnitsList_0", #[], false, m_getUnitsList_0), 
        ("getWaypointsList_0", #[], false, m_getWaypointsList_0), 
        ("getBaseList_0", #[], false, m_getBaseList_0), 
        ("getGarrisonList_0", #[], false, m_getGarrisonList_0), 
        ("getHouseList_0", #[], false, m_getHouseList_0), 
        ("getLabList_0", #[], false, m_getLabList_0), 
        ("getFactoryList_0", #[], false, m_getFactoryList_0), 
        ("getTotalBuildings_0", #[], false, m_getTotalBuildings_0), 
        ("removeBuilding_1", #["AllBinaryGameLayer"], false, m_removeBuilding_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("getBuildingList_0", #[], false, m_getBuildingList_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvancedPlayerOwnedRTSLayers


