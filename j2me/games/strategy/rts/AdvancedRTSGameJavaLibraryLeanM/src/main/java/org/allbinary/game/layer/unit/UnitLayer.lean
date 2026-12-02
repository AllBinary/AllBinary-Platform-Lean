-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.unit
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UnitLayer

def jfields (this : JV) : JM JV := do
    JR.setField this "basicColorFactory" (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[])
    JR.setField this "groupCommonFactory" (<- JR.callStatic "GroupCommonFactory" "getInstance_0" #[])
    JR.setField this "layerPartialCellPositionsUtil" (<- JR.callStatic "LayerPartialCellPositionsUtil" "getInstance_0" #[])
    JR.setField this "layerDistanceUtil_UnitLayer" (<- JR.callStatic "LayerDistanceUtil" "getInstance_0" #[])
    JR.setField this "angleFactory" (<- JR.callStatic "AngleFactory" "getInstance_0" #[])
    JR.setField this "cellPositionFactory" (<- JR.callStatic "CellPositionFactory" "getInstance_0" #[])
    JR.setField this "accelerationBasicDecimal" (<- JR.new "BasicDecimal" #[(JV.int 1600)])
    JR.setField this "decelerationBasicDecimal" (<- JR.new "BasicDecimal" #[(JV.int (-1000))])
    JR.setField this "resourceAnimation" (<- JR.call (<- JR.callStatic "NullIndexedAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)])
    JR.setField this "pathAnimation" (<- JR.call (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)])
    JR.setField this "captionAnimationHelper" (<- JR.new "CaptionAnimationHelper" #[(<- JR.call (<- JR.call (<- JR.callStatic "FeaturedAnimationInterfaceFactoryInterfaceFactory" "getInstance_0" #[]) "get_1" #[(<- JR.getField (<- JR.callStatic "LayerCaptionResources" "getInstance_0" #[]) "RESOURCE")]) "getInstance_1" #[(JV.int 0)]), (JV.int (-23)), (JV.int (-25)), (JV.int 6), (JV.int 0)])
    JR.setField this "resourceLoad" (JR.asI (JV.int 0))
    JR.setField this "rtsLogHelper" (<- JR.callStatic "RTSLayerLogHelper" "getInstance_0" #[])
    JR.setField this "movementAngle" (<- JR.getField (<- JR.getField this "angleFactory") "NOT_ANGLE")
    JR.setField this "steeringInsideGeographicMapCellPosition" (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    JR.setField this "sensorGeographicMapCellPositionList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "CAPITAL_EVENT" (<- JR.new "CapitalEvent" #[this])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "UnitLayer" "partialPositionList" (<- JR.new "BasicArrayListS" #[(JV.int 4)])
    pure JV.null


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
    let _ := (<- JR.call (<- JR.getField this "initPathAnimation") "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
    pure JV.null


def m_updateWaypointBehavior_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    let mut l_hashtable : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])
    let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getField (<- JR.getField this "groupCommonFactory") "ID"), (<- JR.callInherited this "UnitLayer" "getGroupInterface_0" #[])])
    let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getStatic "Layer" "ID"), this])
    let _ := (<- JR.call l_hashtable "put_2" #[(<- JR.getStatic "AllBinaryGameLayerManager" "ID"), (<- JR.getInherited this "UnitLayer" "allBinaryGameLayerManagerP")])
    let _ := (<- JR.callInherited this "UnitLayer" "setWaypointBehavior_1" #[(<- JR.new "UnitWaypointBehavior2" #[this, (<- JR.call (<- JR.getField this "waypointLayerInterfaceFactoryInterface") "getNextInstance_4" #[l_hashtable, (<- JR.getInherited this "UnitLayer" "x"), (<- JR.getInherited this "UnitLayer" "y"), (<- JR.getInherited this "UnitLayer" "z")])])])
    let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
    let mut l_waypoint : JV := (<- JR.cond (<- JR.callStatic "J2MEUtil" "isHTML_0" #[]) (do pure (<- JR.new "MultipassNoCacheWaypoint" #[this, (<- JR.callStatic "AttackSound" "getInstance_0" #[])])) (do pure (<- JR.new "NoCacheWaypoint" #[this, (<- JR.callStatic "AttackSound" "getInstance_0" #[])])))
    let _ := (<- JR.call (<- JR.callInherited this "UnitLayer" "getWaypointBehavior_0" #[]) "setWaypoint_1" #[l_waypoint])
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "updateWaypointBehavior_1" #[l_geographicMapInterface])
    let _ := (<- JR.call this "initRangeHack_0" #[])
    pure JV.null


def m_construct_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "construct_1" #[l_rtsPlayerLayerInterface])
    let _ := (<- JR.call (<- JR.callStatic "TrackingEventHandler" "getInstance_0" #[]) "addListenerInterface_1" #[this])
    let _ := (<- JR.call (<- JR.callStatic "WaypointEventHandlerFactory" "getInstance_1" #[(<- JR.aget (<- JR.callInherited this "UnitLayer" "getGroupInterface_0" #[]) (JV.int 0))]) "addListenerInterface_1" #[(<- JR.call this "getUnitWaypointBehavior_0" #[])])
    let _ := (<- JR.call (<- JR.callStatic "BuildingEventHandler" "getInstance_0" #[]) "addListenerInterface_1" #[this])
    let _ := (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "setCurrentPathGeographicMapCellPosition_1" #[(<- JR.call this "getCurrentGeographicMapCellPosition_0" #[])])
    let _ := (<- JR.call this "updateSensorGeographicMapCellPositionList_0" #[])
    let _ := (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "setLastPathGeographicMapCellPosition_1" #[(<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "getCurrentPathGeographicMapCellPosition_0" #[])])
    pure JV.null


def m_updateSensorGeographicMapCellPositionList_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.callStatic "VisibleCellPositionsSingleton" "getInstance_0" #[]) "shouldProcess_0" #[]) then
        let mut l_currentGeographicMapCellPosition : JV := (<- JR.call this "getCurrentGeographicMapCellPosition_0" #[])
        let _ := (<- JR.call (<- JR.getField this "sensorGeographicMapCellPositionList") "clear_0" #[])
        let _ := (<- JR.call (<- JR.getField this "sensorGeographicMapCellPositionList") "add_1" #[l_currentGeographicMapCellPosition])
        let mut l_sensorRange : JV := (JR.asI (<- JR.mul (<- JR.getField this "weaponRange") (<- JR.getStatic "UnitLayer" "SENSOR_RANGE_MULTIPLIER")))
        let mut l_geographicMapCompositeInterface : JV := (<- JR.getInherited this "UnitLayer" "allBinaryGameLayerManagerP")
        let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
        let mut l_tiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
        let mut l_totalCells : JV := (JR.asI (<- JR.div ((<- JR.div l_sensorRange (<- JR.call l_tiledLayer "getCellHeight_0" #[]))) (JV.int 2)))
        let mut l_geographicMapCellPositionFactory : JV := (<- JR.call l_geographicMapInterface "getGeographicMapCellPositionFactory_0" #[])
        let mut l_column : JV := (JR.asI (<- JR.call l_currentGeographicMapCellPosition "getColumn_0" #[]))
        let mut l_row : JV := (JR.asI (<- JR.call l_currentGeographicMapCellPosition "getRow_0" #[]))
        let mut l_lastColumn : JV := (JR.asI (<- JR.add l_column l_totalCells))
        let mut l_lastRow : JV := (JR.asI (<- JR.add l_row l_totalCells))
        if JR.truth (<- JR.gt l_lastColumn (<- JR.call l_tiledLayer "getColumns_0" #[])) then
            l_lastColumn := (JR.asI (<- JR.call l_tiledLayer "getColumns_0" #[]))
            pure ()
        if JR.truth (<- JR.gt l_lastRow (<- JR.call l_tiledLayer "getRows_0" #[])) then
            l_lastRow := (JR.asI (<- JR.call l_tiledLayer "getRows_0" #[]))
            pure ()
        let mut l_firstColumn : JV := (JR.asI (<- JR.sub l_column l_totalCells))
        let mut l_firstRow : JV := (JR.asI (<- JR.sub l_row l_totalCells))
        if JR.truth (<- JR.lt l_firstColumn (JV.int 0)) then
            l_firstColumn := (JR.asI (JV.int 0))
            pure ()
        if JR.truth (<- JR.lt l_firstRow (JV.int 0)) then
            l_firstRow := (JR.asI (JV.int 0))
            pure ()
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub l_lastColumn (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index l_firstColumn)) then break
                if true then
                    let mut l_index2 : JV := (JR.asI (<- JR.sub l_lastRow (JV.int 1)))
                    repeat
                        if !(JR.truth (<- JR.ge l_index2 l_firstRow)) then break
                        let mut l_geographicMapCellPosition : JV := (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[l_index, l_index2])
                        if JR.truth (JR.not (<- JR.call (<- JR.getField this "sensorGeographicMapCellPositionList") "contains_1" #[l_geographicMapCellPosition])) then
                            let _ := (<- JR.call (<- JR.getField this "sensorGeographicMapCellPositionList") "add_1" #[l_geographicMapCellPosition])
                            pure ()
                        l_index2 := (JR.dec l_index2)
                        pure ()
                    pure ()
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_getSensorGeographicMapCellPositionList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "sensorGeographicMapCellPositionList")


def m_select_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "pathAnimation" (<- JR.getField this "initPathAnimation")
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "select_0" #[])
    pure JV.null


def m_deselect_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "pathAnimation" (<- JR.call (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)])
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "deselect_0" #[])
    pure JV.null


def m_setSelected_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selected : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "setSelected_1" #[l_selected])
    if JR.truth l_selected then
        if JR.truth (<- JR.getInherited this "UnitLayer" "debug") then
            JR.setField this "rtsLogHelper" (<- JR.callStatic "RTSLayerSelectedLogHelper" "getInstance_0" #[])
            pure ()
        JR.setInherited this "UnitLayer" "rtsLayer2LogHelper" (<- JR.callStatic "RTSLayer2SelectedLogHelper" "getInstance_0" #[])
        pure ()
    else
        if JR.truth (<- JR.getInherited this "UnitLayer" "debug") then
            JR.setField this "rtsLogHelper" (<- JR.callStatic "RTSLayerLogHelper" "getInstance_0" #[])
            pure ()
        JR.setInherited this "UnitLayer" "rtsLayer2LogHelper" (<- JR.callStatic "RTSLayer2LogHelper" "getInstance_0" #[])
        pure ()
    pure JV.null


def m_setClosestGeographicMapCellHistory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathsList : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "rtsLogHelper") "setClosestGeographicMapCellHistory_2" #[this, l_pathsList])
    let mut l_closestIndex : JV := (JR.asI (JV.int (-1)))
    let mut l_shortestDistance : JV := (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    let mut l_currentDistance : JV := (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    if true then
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_pathsList "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_geographicMapCellPositionBasicArrayList : JV := (<- JR.call l_pathsList "get_1" #[l_index])
            let mut l_geographicMapCellPosition : JV := (<- JR.call l_geographicMapCellPositionBasicArrayList "get_1" #[(<- JR.sub (<- JR.call l_geographicMapCellPositionBasicArrayList "size_0" #[]) (JV.int 1))])
            l_currentDistance := (JR.asI (<- JR.call (<- JR.getField this "layerDistanceUtil_UnitLayer") "getDistanceAt_2" #[this, (<- JR.call l_geographicMapCellPosition "getMidPoint_0" #[])]))
            if JR.truth (<- JR.lt l_currentDistance l_shortestDistance) then
                l_shortestDistance := (JR.asI l_currentDistance)
                l_closestIndex := (JR.asI l_index)
                pure ()
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.ge l_closestIndex (JV.int 0)) then
        let mut l_geographicMapCellPositionBasicArrayList : JV := (<- JR.call l_pathsList "get_1" #[l_closestIndex])
        let mut l_geographicMapCellPosition : JV := (<- JR.call l_geographicMapCellPositionBasicArrayList "get_1" #[(JV.int 0)])
        let _ := (<- JR.call this "teleportTo_1" #[l_geographicMapCellPosition])
        pure ()
    pure JV.null


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellHistory : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPositionBasicArrayList : JV := (JR.arg jargs 1)
    let _ := (<- JR.call l_geographicMapCellHistory "trackAll_1" #[l_geographicMapCellPositionBasicArrayList])
    pure JV.null


def m_onMovement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_trackingEvent : JV := (JR.arg jargs 0)
    try
        let mut l_layerInterface : JV := (<- JR.call l_trackingEvent "getLayerInterface_0" #[])
        if JR.truth (<- JR.ne (<- JR.aget (<- JR.call l_layerInterface "getGroupInterface_0" #[]) (JV.int 0)) (<- JR.aget (<- JR.callInherited this "UnitLayer" "getGroupInterface_0" #[]) (JV.int 0))) then
            let _ := (<- JR.call (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "getPossibleTargetList_0" #[]) "add_1" #[l_layerInterface])
            let _ := (<- JR.call l_layerInterface "onMovementFound_1" #[(<- JR.call this "getTrackingEvent_0" #[])])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "UnitLayer" "commonStrings") "EXCEPTION"), this, (JV.str "onMovement"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_onMovementFound_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_trackingEvent : JV := (JR.arg jargs 0)
    let mut l_layerInterface : JV := (<- JR.call l_trackingEvent "getLayerInterface_0" #[])
    if JR.truth (<- JR.ne (<- JR.aget (<- JR.call l_layerInterface "getGroupInterface_0" #[]) (JV.int 0)) (<- JR.aget (<- JR.callInherited this "UnitLayer" "getGroupInterface_0" #[]) (JV.int 0))) then
        let _ := (<- JR.call (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "getPossibleTargetList_0" #[]) "add_1" #[l_layerInterface])
        pure ()
    pure JV.null


def m_initRangeHack_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicWeaponPart : JV := (<- JR.aget (<- JR.callInherited this "UnitLayer" "getPartInterfaceArray_0" #[]) (JV.int 0))
    let mut l_weaponProperties : JV := (<- JR.call l_basicWeaponPart "getWeaponProperties_0" #[])
    JR.setField this "weaponRange" (JR.asI (<- JR.call l_weaponProperties "getRange_0" #[]))
    JR.setInherited this "UnitLayer" "initRangeAnimation" (<- JR.callStatic "AdjustedCircleAnimation" "createW_4" #[(<- JR.getField this "weaponRange"), (<- JR.getField this "weaponRange"), (<- JR.callInherited this "UnitLayer" "getWidth_0" #[]), (<- JR.getField (<- JR.getField this "basicColorFactory") "GREEN")])
    let mut l_sensorRange : JV := (JR.asI (<- JR.mul (<- JR.getField this "weaponRange") (<- JR.getStatic "UnitLayer" "SENSOR_RANGE_MULTIPLIER")))
    JR.setInherited this "UnitLayer" "initSensorRangeAnimation" (<- JR.callStatic "AdjustedCircleAnimation" "createW_4" #[l_sensorRange, l_sensorRange, (<- JR.callInherited this "UnitLayer" "getWidth_0" #[]), (<- JR.getField (<- JR.getField this "basicColorFactory") "RED")])
    let _ := (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "initRange_1" #[(<- JR.getField this "weaponRange")])
    JR.setField (<- JR.getInherited this "UnitLayer" "fireTimeHelper") "delay" (JR.asI ((JR.toI (<- JR.call l_weaponProperties "getReloadTime_0" #[]))))
    pure JV.null


def m_processBuiltTick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryLayerManager : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.callInherited this "UnitLayer" "getHealthInterface_0" #[]) "isAlive_0" #[])) then
        if JR.truth (<- JR.callInherited this "UnitLayer" "isReadyForExplosion_0" #[]) then
            let mut l_currentFrame : JV := (JR.asI (<- JR.call (<- JR.getInherited this "UnitLayer" "destroyAnimationInterface") "getFrame_0" #[]))
            let mut l_size : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getInherited this "UnitLayer" "destroyAnimationInterface") "getSize_0" #[]) (JV.int 1)))
            if JR.truth (<- JR.eq l_currentFrame l_size) then
                if JR.truth (JR.not (<- JR.call (<- JR.callInherited this "UnitLayer" "getHealthInterface_0" #[]) "isAlive_0" #[])) then
                    let _ := (<- JR.call this "setDestroyed_1" #[(JV.bool true)])
                    pure ()
                pure ()
            else
                let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "destroyAnimationInterface") "nextFrame_0" #[])
                pure ()
            pure ()
        else
            let _ := (<- JR.callInherited this "UnitLayer" "setAnimationInterface_1" #[(<- JR.getInherited this "UnitLayer" "destroyAnimationInterface")])
            let _ := (<- JR.call (<- JR.callStatic "SecondaryPlayerQueueFactory" "getInstance_0" #[]) "add_1" #[(<- JR.callStatic "ExplosionBasicSound" "getInstance_0" #[])])
            let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "shakeListener") "onSmallShakeEvent_0" #[])
            let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "vibration") "vibrate_3" #[(<- JR.getInherited this "UnitLayer" "duration"), (JV.int 0), (JV.int 0)])
            let _ := (<- JR.callInherited this "UnitLayer" "setReadyForExplosion_1" #[(JV.bool true)])
            pure ()
        pure ()
    else
        let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "processBuiltTick_1" #[l_allBinaryLayerManager])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "captionAnimationHelper") "tick_0" #[])
    let _ := (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "processTick_1" #[l_allBinaryLayerManager])
    pure JV.null


def m_teleportTo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_point : JV := (<- JR.call l_geographicMapCellPosition "getMidPoint_0" #[])
    let _ := (<- JR.callInherited this "UnitLayer" "setPosition_3" #[(<- JR.sub (<- JR.call l_point "getX_0" #[]) (<- JR.callInherited this "UnitLayer" "getHalfWidth_0" #[])), (<- JR.sub (<- JR.call l_point "getY_0" #[]) (<- JR.callInherited this "UnitLayer" "getHalfHeight_0" #[])), (<- JR.getInherited this "UnitLayer" "z")])
    pure JV.null


def m_getCurrentGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCompositeInterface : JV := (<- JR.getInherited this "UnitLayer" "allBinaryGameLayerManagerP")
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let mut l_geographicMapCellPosition : JV := (<- JR.call l_geographicMapInterface "getCellPositionAtXY_2" #[(<- JR.add (<- JR.getInherited this "UnitLayer" "x") (<- JR.callInherited this "UnitLayer" "getHalfWidth_0" #[])), (<- JR.add (<- JR.getInherited this "UnitLayer" "y") (<- JR.callInherited this "UnitLayer" "getHalfHeight_0" #[]))])
    let mut l_raceTrackGeographicMap : JV := l_geographicMapInterface
    if JR.truth (JR.not (<- JR.call l_raceTrackGeographicMap "isValid_1" #[l_geographicMapCellPosition])) then
        throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Position is not really on the map: ") l_geographicMapCellPosition)])
    return l_geographicMapCellPosition


def m_fire_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    let mut l_gameKeyEvent : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getInherited this "UnitLayer" "fireTimeHelper") "isTimeTNT_0" #[]) then
        let _ := (<- JR.call this "fireAll_1" #[l_layerManager])
        pure ()
    else
        let _ := (<- JR.callInherited this "UnitLayer" "reload_0" #[])
        pure ()
    pure JV.null


def m_left_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "initResourceAnimation") "previousRotation_0" #[])
    let _ := (<- JR.call (<- JR.getField this "decalAnimation") "previousRotation_0" #[])
    let _ := (<- JR.call (<- JR.getField this "rotationAnimationInterfaceP") "previousRotation_0" #[])
    pure JV.null


def m_right_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "initResourceAnimation") "nextRotation_0" #[])
    let _ := (<- JR.call (<- JR.getField this "decalAnimation") "nextRotation_0" #[])
    let _ := (<- JR.call (<- JR.getField this "rotationAnimationInterfaceP") "nextRotation_0" #[])
    pure JV.null


def m_down_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_velocityProperties : JV := (<- JR.call (<- JR.call this "getVehicleProperties_0" #[]) "getVelocityProperties_0" #[])
    if JR.truth (JR.not (<- JR.call l_velocityProperties "isOverXYMaxForwardVelocity_0" #[])) then
        let _ := (<- JR.call this "accelerate_1" #[(<- JR.getField this "decelerationBasicDecimal")])
        pure ()
    pure JV.null


def m_up_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_velocityProperties : JV := (<- JR.call (<- JR.call this "getVehicleProperties_0" #[]) "getVelocityProperties_0" #[])
    if JR.truth (JR.not (<- JR.call l_velocityProperties "isOverXYMaxForwardVelocity_0" #[])) then
        let _ := (<- JR.call this "accelerate_1" #[(<- JR.getField this "accelerationBasicDecimal")])
        pure ()
    pure JV.null


def m_initInputProcessors_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.aset (<- JR.getInherited this "UnitLayer" "inputProcessorArray") (<- JR.getStatic "Canvas" "RIGHT") (<- JR.new "SpecialRightGameInputProcessor" #[this])
    JR.aset (<- JR.getInherited this "UnitLayer" "inputProcessorArray") (<- JR.getStatic "Canvas" "LEFT") (<- JR.new "SpecialLeftGameInputProcessor" #[this])
    JR.aset (<- JR.getInherited this "UnitLayer" "inputProcessorArray") (<- JR.getStatic "Canvas" "KEY_NUM0") (<- JR.new "SpecialFireGameInputProcessor" #[this])
    JR.aset (<- JR.getInherited this "UnitLayer" "inputProcessorArray") (<- JR.getStatic "Canvas" "KEY_POUND") (<- JR.aget (<- JR.getInherited this "UnitLayer" "inputProcessorArray") (<- JR.getStatic "Canvas" "KEY_NUM0"))
    JR.aset (<- JR.getInherited this "UnitLayer" "inputProcessorArray") (<- JR.getStatic "Canvas" "DOWN") (<- JR.new "SpecialDownGameInputProcessor" #[this])
    JR.aset (<- JR.getInherited this "UnitLayer" "inputProcessorArray") (<- JR.getStatic "Canvas" "UP") (<- JR.new "SpecialUpGameInputProcessor" #[this])
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "initInputProcessors_0" #[])
    pure JV.null


def m_processInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    let mut l_list : JV := (<- JR.callInherited this "UnitLayer" "getGameKeyEventList_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_anyType : JV := (<- JR.call l_list "get_1" #[l_index])
            let mut l_key : JV := (JR.asI (<- JR.callStatic "GameKeyEventUtil" "getKey_1" #[l_anyType]))
            let _ := (<- JR.call (<- JR.aget (<- JR.getInherited this "UnitLayer" "inputProcessorArray") l_key) "processEvent_2" #[l_layerManager, (<- JR.getStatic "GameKeyEvent" "NONE")])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_list "clear_0" #[])
    let _ := (<- JR.call this "groundFriction_0" #[])
    let _ := (<- JR.call this "move_0" #[])
    pure JV.null


def m_accelerate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_accelerate : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call (<- JR.call this "getVehicleProperties_0" #[]) "getVelocityProperties_0" #[]) "addVelocityi_3" #[(<- JR.call l_accelerate "getUnscaled_0" #[]), (JR.toI (<- JR.call (<- JR.call (<- JR.getField this "rotationAnimationInterfaceP") "getAngleInfoP_0" #[]) "getAngle_0" #[])), (JV.int 90)])
    pure JV.null


def m_fireAll_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    let mut l_angleInfo : JV := (<- JR.call (<- JR.getField this "rotationAnimationInterfaceP") "getAngleInfoP_0" #[])
    let mut l_angle : JV := (JR.asI (JR.toI ((<- JR.add (<- JR.call l_angleInfo "getAngle_0" #[]) (<- JR.getInherited this "UnitLayer" "slightAngle")))))
    let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "hashtable") "put_2" #[(<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 1)]), (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JR.toI (<- JR.call (<- JR.call (<- JR.callStatic "AngleFactory" "getInstance_0" #[]) "getAt_1" #[l_angle]) "getValue_0" #[]))])])
    let mut l_salvoInterface : JV := (<- JR.aget (<- JR.callInherited this "UnitLayer" "getPartInterfaceArray_0" #[]) (JV.int 0))
    let _ := (<- JR.call l_salvoInterface "process_3" #[l_layerManager, (JR.toS l_angle), (JR.toS (JV.int 90))])
    pure JV.null


def m_downgrade_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.gt (<- JR.callInherited this "UnitLayer" "getLevel_0" #[]) (JV.int 1)) then
        let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "downgrade_0" #[])
        pure ()
    pure JV.null


def m_upgrade_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "upgrade_0" #[])
    let _ := (<- JR.call this "initRangeHack_0" #[])
    pure JV.null


def m_groundFriction_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vehicleFrictionProperties : JV := (<- JR.call (<- JR.call this "getVehicleProperties_0" #[]) "getVehicleFrictionProperties_0" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.call this "getVehicleProperties_0" #[]) "getVehicleFrictionProperties_0" #[]) "friction_2" #[(<- JR.call (<- JR.call this "getVehicleProperties_0" #[]) "getVelocityProperties_0" #[]), (<- JR.call l_vehicleFrictionProperties "getTireFrictionNominator_0" #[])])
    pure JV.null


def m_trackTo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_reason : JV := (JR.arg jargs 0)
    let mut l_waypointBehaviorBase : JV := (<- JR.getInherited this "UnitLayer" "waypointBehaviorBase")
    let mut l_nextUnvisitedPathGeographicMapCellPosition : JV := (<- JR.call l_waypointBehaviorBase "getNextUnvisitedPathGeographicMapCellPosition_0" #[])
    let mut l_point : JV := (<- JR.call l_nextUnvisitedPathGeographicMapCellPosition "getMidPoint_0" #[])
    let mut l_dx : JV := (JR.asI (<- JR.sub ((<- JR.add (<- JR.callInherited this "UnitLayer" "getXP_0" #[]) (<- JR.callInherited this "UnitLayer" "getHalfWidth_0" #[]))) (<- JR.call l_point "getX_0" #[])))
    let mut l_dy : JV := (JR.asI (<- JR.sub ((<- JR.add (<- JR.callInherited this "UnitLayer" "getYP_0" #[]) (<- JR.callInherited this "UnitLayer" "getHalfHeight_0" #[]))) (<- JR.call l_point "getY_0" #[])))
    let _ := (<- JR.call (<- JR.getField this "rtsLogHelper") "trackTo_5" #[this, l_nextUnvisitedPathGeographicMapCellPosition, l_dx, l_dy, l_reason])
    let _ := (<- JR.call this "trackToDXY_2" #[l_dx, l_dy])
    pure JV.null


def m_trackToDXY_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dx : JV := (JR.asI (JR.arg jargs 0))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 1))
    let mut l_angleOfTarget : JV := (JR.asI (JV.int 0))
    let _ := (<- JR.call this "trackToDXYTargetAngle_3" #[l_dx, l_dy, l_angleOfTarget])
    pure JV.null


def m_turnTo_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dx : JV := (JR.asI (JR.arg jargs 0))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 1))
    let mut l_targetAngle : JV := (JR.asI (JR.arg jargs 2))
    let mut l_waypointBehaviorBase : JV := (<- JR.getInherited this "UnitLayer" "waypointBehaviorBase")
    let mut l_nextUnvisitedPathGeographicMapCellPosition : JV := (<- JR.call l_waypointBehaviorBase "getNextUnvisitedPathGeographicMapCellPosition_0" #[])
    let mut l_evading : JV := (JV.bool false)
    if JR.truth (<- JR.eq (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "getSensorAction_0" #[]) (<- JR.getField (<- JR.callStatic "SensorActionFactory" "getInstance_0" #[]) "EVADE")) then
        let _ := (<- JR.call (<- JR.getField this "rtsLogHelper") "evade_1" #[this])
        l_evading := (JV.bool true)
        l_targetAngle := (JR.castLike l_targetAngle (<- JR.add l_targetAngle (JV.int 180)))
        pure ()
    let mut l_angleInfo : JV := (<- JR.call (<- JR.getField this "rotationAnimationInterfaceP") "getAngleInfoP_0" #[])
    let mut l_angle : JV := (JR.asI (<- JR.call (<- JR.callStatic "FrameUtil" "getInstance_0" #[]) "adjustAngleToFrameAngle_1" #[(<- JR.sub (JR.toI (<- JR.call l_angleInfo "getAngle_0" #[])) (JV.int 270))]))
    let _ := (<- JR.call (<- JR.getField this "rtsLogHelper") "turnTo_8" #[this, l_dx, l_dy, l_angleInfo, l_angle, (<- JR.getField this "movementAngle"), l_evading, l_targetAngle])
    let mut l_gameKeyEventFactory : JV := (<- JR.callStatic "GameKeyEventFactory" "getInstance_0" #[])
    if JR.truth (<- JR.cand (<- JR.eq l_dx (JV.int 0)) (do pure (<- JR.eq l_dy (JV.int 0)))) then
        let _ := (<- JR.call (<- JR.getField this "rtsLogHelper") "doneMoving_1" #[this])
        return (JV.bool true)
    else
        if JR.truth (<- JR.eq ((JR.toI (<- JR.call (<- JR.getField this "movementAngle") "getValue_0" #[]))) l_angle) then
            if JR.truth (<- JR.cand (<- JR.gt l_dx (JV.int 0)) (do pure (<- JR.eq (<- JR.getField this "movementAngle") (<- JR.getField (<- JR.getField this "angleFactory") "LEFT")))) then
                let _ := (<- JR.call (<- JR.getField this "rtsLogHelper") "movingLeft_1" #[this])
                return (JV.bool false)
            if JR.truth (<- JR.cand (<- JR.lt l_dx (JV.int 0)) (do pure (<- JR.eq (<- JR.getField this "movementAngle") (<- JR.getField (<- JR.getField this "angleFactory") "RIGHT")))) then
                let _ := (<- JR.call (<- JR.getField this "rtsLogHelper") "movingRight_1" #[this])
                return (JV.bool false)
            if JR.truth (<- JR.cand (<- JR.gt l_dy (JV.int 0)) (do pure (<- JR.eq (<- JR.getField this "movementAngle") (<- JR.getField (<- JR.getField this "angleFactory") "UP")))) then
                let _ := (<- JR.call (<- JR.getField this "rtsLogHelper") "movingUp_1" #[this])
                return (JV.bool false)
            if JR.truth (<- JR.cand (<- JR.lt l_dy (JV.int 0)) (do pure (<- JR.eq (<- JR.getField this "movementAngle") (<- JR.getField (<- JR.getField this "angleFactory") "DOWN")))) then
                let _ := (<- JR.call (<- JR.getField this "rtsLogHelper") "movingDown_1" #[this])
                return (JV.bool false)
            let _ := (<- JR.call (<- JR.getField this "rtsLogHelper") "currentMoveEnded_1" #[this])
            if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "movementAngle") (<- JR.getField (<- JR.getField this "angleFactory") "LEFT")) (do pure (<- JR.eq (<- JR.getField this "movementAngle") (<- JR.getField (<- JR.getField this "angleFactory") "RIGHT")))) then
                let _ := (<- JR.call this "handleDeltalY_2" #[l_dx, l_dy])
                pure ()
            else
                if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "movementAngle") (<- JR.getField (<- JR.getField this "angleFactory") "UP")) (do pure (<- JR.eq (<- JR.getField this "movementAngle") (<- JR.getField (<- JR.getField this "angleFactory") "DOWN")))) then
                    let _ := (<- JR.call this "handleDeltalX_2" #[l_dx, l_dy])
                    pure ()
            return (JV.bool true)
        else
            if JR.truth (<- JR.ne l_nextUnvisitedPathGeographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) then
                if JR.truth (<- JR.ne (<- JR.getField this "steeringInsideGeographicMapCellPosition") l_nextUnvisitedPathGeographicMapCellPosition) then
                    if JR.truth (<- JR.cand (<- JR.gt (<- JR.callStatic "Math" "abs_1" #[l_dx]) (<- JR.callStatic "Math" "abs_1" #[l_dy])) (do pure (<- JR.ne l_dy (JV.int 0)))) then
                        let _ := (<- JR.call this "handleDeltalY_2" #[l_dx, l_dy])
                        pure ()
                    else
                        if JR.truth (<- JR.ne l_dx (JV.int 0)) then
                            let _ := (<- JR.call this "handleDeltalX_2" #[l_dx, l_dy])
                            pure ()
                        else
                            let _ := (<- JR.call this "handleDeltalY_2" #[l_dx, l_dy])
                            pure ()
                    pure ()
                let mut l_deltaAngle2 : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "movementAngle") "getValue_0" #[]) l_angle))
                if JR.truth (<- JR.gt l_deltaAngle2 (JV.int 0)) then
                    let _ := (<- JR.call (<- JR.getField this "rtsLogHelper") "rotateRight_1" #[this])
                    let _ := (<- JR.call (<- JR.callInherited this "UnitLayer" "getGameKeyEventList_0" #[]) "add_1" #[(<- JR.call l_gameKeyEventFactory "getInstanceForKey_2" #[this, (<- JR.getStatic "Canvas" "RIGHT")])])
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getField this "rtsLogHelper") "rotateLeft_1" #[this])
                    let _ := (<- JR.call (<- JR.callInherited this "UnitLayer" "getGameKeyEventList_0" #[]) "add_1" #[(<- JR.call l_gameKeyEventFactory "getInstanceForKey_2" #[this, (<- JR.getStatic "Canvas" "LEFT")])])
                    pure ()
                return (JV.bool true)
            else
                let _ := (<- JR.call (<- JR.getField this "rtsLogHelper") "noRotation_1" #[this])
                pure ()
            return (JV.bool false)
    pure JV.null


def m_handleDeltalX_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dx : JV := (JR.asI (JR.arg jargs 0))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 1))
    let mut l_waypointBehaviorBase : JV := (<- JR.getInherited this "UnitLayer" "waypointBehaviorBase")
    let mut l_nextUnvisitedPathGeographicMapCellPosition : JV := (<- JR.call l_waypointBehaviorBase "getNextUnvisitedPathGeographicMapCellPosition_0" #[])
    if JR.truth (<- JR.gt l_dx (JV.int 0)) then
        JR.setField this "movementAngle" (<- JR.getField (<- JR.getField this "angleFactory") "LEFT")
        JR.setField this "steeringInsideGeographicMapCellPosition" l_nextUnvisitedPathGeographicMapCellPosition
        pure ()
    else
        JR.setField this "movementAngle" (<- JR.getField (<- JR.getField this "angleFactory") "RIGHT")
        JR.setField this "steeringInsideGeographicMapCellPosition" l_nextUnvisitedPathGeographicMapCellPosition
        pure ()
    let _ := (<- JR.call (<- JR.getField this "rtsLogHelper") "handle_2" #[this, (<- JR.getField this "movementAngle")])
    pure JV.null


def m_handleDeltalY_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dx : JV := (JR.asI (JR.arg jargs 0))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 1))
    let mut l_waypointBehaviorBase : JV := (<- JR.getInherited this "UnitLayer" "waypointBehaviorBase")
    let mut l_nextUnvisitedPathGeographicMapCellPosition : JV := (<- JR.call l_waypointBehaviorBase "getNextUnvisitedPathGeographicMapCellPosition_0" #[])
    if JR.truth (<- JR.gt l_dy (JV.int 0)) then
        JR.setField this "movementAngle" (<- JR.getField (<- JR.getField this "angleFactory") "UP")
        JR.setField this "steeringInsideGeographicMapCellPosition" l_nextUnvisitedPathGeographicMapCellPosition
        pure ()
    else
        JR.setField this "movementAngle" (<- JR.getField (<- JR.getField this "angleFactory") "DOWN")
        JR.setField this "steeringInsideGeographicMapCellPosition" l_nextUnvisitedPathGeographicMapCellPosition
        pure ()
    let _ := (<- JR.call (<- JR.getField this "rtsLogHelper") "handle_2" #[this, (<- JR.getField this "movementAngle")])
    pure JV.null


def m_trackToDXYTargetAngle_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dx : JV := (JR.asI (JR.arg jargs 0))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 1))
    let mut l_targetAngle : JV := (JR.asI (JR.arg jargs 2))
    let mut l_list : JV := (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "getSteeringVisitorList_0" #[])
    if JR.truth (<- JR.gt (<- JR.call l_list "size_0" #[]) (JV.int 0)) then
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call l_list "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                let mut l_steeringVisitor : JV := (<- JR.call l_list "get_1" #[l_index])
                let mut l_anyType : JV := (<- JR.call l_steeringVisitor "visit_1" #[this])
                if JR.truth (<- JR.eq l_anyType JV.null) then
                    let _ := (<- JR.call l_list "removeAt_1" #[l_index])
                    pure ()
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        let _ := (<- JR.call this "fireOrMove_0" #[])
        pure ()
    else
        if JR.truth (JR.not (<- JR.call this "turnTo_3" #[l_dx, l_dy, l_targetAngle])) then
            let _ := (<- JR.call this "fireOrMove_0" #[])
            pure ()
    pure JV.null


def m_fireOrMove_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameKeyEventFactory : JV := (<- JR.callStatic "GameKeyEventFactory" "getInstance_0" #[])
    if JR.truth (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "needToMove_0" #[]) then
        let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "rtsLayer2LogHelper") "steeringUp_1" #[this])
        if JR.truth (<- JR.cand (<- JR.getInherited this "UnitLayer" "showMoreCaptionStates") (do pure (JR.not (<- JR.call (<- JR.getField this "captionAnimationHelper") "isShowing_0" #[])))) then
            let _ := (<- JR.call (<- JR.getField this "captionAnimationHelper") "update_2" #[(<- JR.getStatic "UnitLayer" "MOVE"), (<- JR.getField (<- JR.getField this "basicColorFactory") "GREEN")])
            pure ()
        let _ := (<- JR.call (<- JR.callInherited this "UnitLayer" "getGameKeyEventList_0" #[]) "add_1" #[(<- JR.call l_gameKeyEventFactory "getInstanceForKey_2" #[this, (<- JR.getStatic "Canvas" "UP")])])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "captionAnimationHelper") "update_2" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "FIRE"), (<- JR.getField (<- JR.getField this "basicColorFactory") "RED")])
        let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "rtsLayer2LogHelper") "steeringFireOrStop_1" #[this])
        let _ := (<- JR.call this "allStop_0" #[])
        let _ := (<- JR.call (<- JR.callInherited this "UnitLayer" "getGameKeyEventList_0" #[]) "add_1" #[(<- JR.call l_gameKeyEventFactory "getInstanceForKey_2" #[this, (<- JR.getStatic "Canvas" "KEY_NUM0")])])
        let _ := (<- JR.call (<- JR.callStatic "TrackingEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.call this "getTrackingEvent_0" #[])])
        pure ()
    pure JV.null


def m_move_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_velocityProperties : JV := (<- JR.call (<- JR.call this "getVehicleProperties_0" #[]) "getVelocityProperties_0" #[])
        let mut l_velocityXScaled : JV := (JR.asJ (JR.toJ (<- JR.call (<- JR.call l_velocityProperties "getVelocityXBasicDecimalP_0" #[]) "getScaled_0" #[])))
        let mut l_velocityYScaled : JV := (JR.asJ (JR.toJ (<- JR.call (<- JR.call l_velocityProperties "getVelocityYBasicDecimalP_0" #[]) "getScaled_0" #[])))
        let _ := (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "move_0" #[])
        if JR.truth (<- JR.cor (<- JR.ne l_velocityXScaled (JV.long 0)) (do pure (<- JR.ne l_velocityYScaled (JV.long 0)))) then
            let _ := (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "setMoving_1" #[(JV.bool true)])
            let mut l_geographicMapCompositeInterface : JV := (<- JR.getInherited this "UnitLayer" "allBinaryGameLayerManagerP")
            let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
            let _ := (<- JR.call (<- JR.getField this "layerPartialCellPositionsUtil") "getAllDXY_5" #[l_geographicMapInterface, this, (JR.toI l_velocityXScaled), (JR.toI l_velocityYScaled), (<- JR.callStatic "UnitLayer" "getPartialpositionlist_0" #[])])
            let mut l_cellPosition : JV := (<- JR.call (<- JR.callStatic "DropCellPositionHistory" "getInstance_0" #[]) "getCellPositionWithDrop_1" #[(<- JR.callStatic "UnitLayer" "getPartialpositionlist_0" #[])])
            if JR.truth (<- JR.eq l_cellPosition (<- JR.getField (<- JR.getField this "cellPositionFactory") "NONE")) then
                let mut l_tiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
                let mut l_tiledLayerUtil : JV := (<- JR.callStatic "TiledLayerUtil" "getInstance_0" #[])
                let mut l_x : JV := (JR.asI (<- JR.add (<- JR.getInherited this "UnitLayer" "x") (JR.toI l_velocityXScaled)))
                let mut l_y : JV := (JR.asI (<- JR.add (<- JR.getInherited this "UnitLayer" "y") (JR.toI l_velocityYScaled)))
                l_x := (JR.asI (<- JR.call l_tiledLayerUtil "keepOnMapX_3" #[l_tiledLayer, l_x, (<- JR.callInherited this "UnitLayer" "getWidth_0" #[])]))
                l_y := (JR.asI (<- JR.call l_tiledLayerUtil "keepOnMapY_3" #[l_tiledLayer, l_y, (<- JR.callInherited this "UnitLayer" "getHeight_0" #[])]))
                let _ := (<- JR.callInherited this "UnitLayer" "setPosition_3" #[l_x, l_y, (<- JR.getInherited this "UnitLayer" "z")])
                pure ()
            else
                let mut l_allbinaryLayer : JV := (<- JR.call (<- JR.callStatic "DropCellPositionHistory" "getInstance_0" #[]) "getLayerInterface_1" #[l_cellPosition])
                let _ := (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "setMovingFromStopped_1" #[(JV.bool false)])
                let _ := (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "addBuildingChase_2" #[l_allbinaryLayer, l_cellPosition])
                pure ()
            pure ()
        if JR.truth (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "isMoving_0" #[]) then
            let _ := (<- JR.call (<- JR.callStatic "TrackingEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.call this "getTrackingEvent_0" #[])])
            pure ()
        else
            let _ := (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "setMovingFromStopped_1" #[(JV.bool false)])
            pure ()
        if JR.truth (<- JR.cand (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "isMovingFromStopped_0" #[]) (do pure (<- JR.callInherited this "UnitLayer" "isVisible_0" #[]))) then
            let _ := (<- JR.call (<- JR.callStatic "SecondaryPlayerQueueFactory" "getInstance_0" #[]) "add_1" #[(<- JR.getField this "moveSoundInterface")])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "UnitLayer" "commonStrings") "EXCEPTION"), this, (JV.str "move"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_allStop_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_velocityProperties : JV := (<- JR.call (<- JR.call this "getVehicleProperties_0" #[]) "getVelocityProperties_0" #[])
    let _ := (<- JR.call (<- JR.call l_velocityProperties "getVelocityXBasicDecimalP_0" #[]) "setint_1" #[(JV.int 0)])
    let _ := (<- JR.call (<- JR.call l_velocityProperties "getVelocityYBasicDecimalP_0" #[]) "setint_1" #[(JV.int 0)])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.callInherited this "UnitLayer" "isVisible_0" #[]) then
        let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "paint_1" #[l_graphics])
        let mut l_viewPosition : JV := (<- JR.callInherited this "UnitLayer" "getViewPosition_0" #[])
        let mut l_viewX : JV := (JR.asI (<- JR.call l_viewPosition "getX_0" #[]))
        let mut l_viewY : JV := (JR.asI (<- JR.call l_viewPosition "getY_0" #[]))
        let _ := (<- JR.call (<- JR.getField this "decalAnimation") "paintXY_3" #[l_graphics, l_viewX, l_viewY])
        let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "rangeAnimation") "paintXY_3" #[l_graphics, l_viewX, l_viewY])
        let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "sensorRangeAnimation") "paintXY_3" #[l_graphics, l_viewX, l_viewY])
        let _ := (<- JR.call (<- JR.getField this "damageFloatersPaintableInterface") "paint_1" #[l_graphics])
        let _ := (<- JR.call (<- JR.getField this "healthBar") "paint_1" #[l_graphics])
        let _ := (<- JR.call (<- JR.getField this "captionAnimationHelper") "paintXY_3" #[l_graphics, l_viewX, l_viewY])
        let _ := (<- JR.call (<- JR.getField this "pathAnimation") "paintXY_3" #[l_graphics, l_viewX, l_viewY])
        let _ := (<- JR.call (<- JR.getField this "resourceAnimation") "paintXY_3" #[l_graphics, l_viewX, l_viewY])
        pure ()
    pure JV.null


def m_onBuildingEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    let mut l_buildingLayer : JV := (<- JR.call l_event "getRtsLayer_0" #[])
    let _ := (<- JR.call (<- JR.call this "getUnitWaypointBehavior_0" #[]) "moveAwayFromBuilding_1" #[l_buildingLayer])
    pure JV.null


def m_getVehicleProperties_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "vehicleProperties")


def m_damage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_damage : JV := (JR.asI (JR.arg jargs 0))
    let mut l_damageType : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "damage_2" #[l_damage, l_damageType])
    let _ := (<- JR.call (<- JR.getField this "damageFloaters") "add_1" #[l_damage])
    if JR.truth (<- JR.gt l_damage (JV.int 0)) then
        let _ := (<- JR.call (<- JR.callInherited this "UnitLayer" "getHealthInterface_0" #[]) "damage_1" #[l_damage])
        pure ()
    pure JV.null


def m_getDamage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_damageType : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (JV.int 0))


def m_setDestroyed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_destroyed : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "UnitLayer" "commonStrings") "START"), this, (JV.str "setDestroyed")])
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "setDestroyed_1" #[l_destroyed])
    if JR.truth (<- JR.callInherited this "UnitLayer" "isDestroyed_0" #[]) then
        let _ := (<- JR.call (<- JR.callStatic "WaypointEventHandlerFactory" "getInstance_1" #[(<- JR.aget (<- JR.callInherited this "UnitLayer" "getGroupInterface_0" #[]) (JV.int 0))]) "removeListener_1" #[(<- JR.call this "getUnitWaypointBehavior_0" #[])])
        let _ := (<- JR.call (<- JR.callStatic "TrackingEventHandler" "getInstance_0" #[]) "removeListener_1" #[this])
        let _ := (<- JR.call (<- JR.callStatic "BuildingEventHandler" "getInstance_0" #[]) "removeListener_1" #[this])
        if JR.truth (JR.not (<- JR.call (<- JR.callInherited this "UnitLayer" "getHealthInterface_0" #[]) "isAlive_0" #[])) then
            let mut l_damage : JV := (JR.asI (<- JR.call (<- JR.callInherited this "UnitLayer" "getHealthInterface_0" #[]) "getMaxHealth_0" #[]))
            if JR.truth (<- JR.gt l_damage (JV.int 10)) then
                let _ := (<- JR.call (<- JR.callStatic "SecondaryPlayerQueueFactory" "getInstance_0" #[]) "add_1" #[(<- JR.callStatic "ExplosionBasicSound" "getInstance_0" #[])])
                if JR.truth (<- JR.lt l_damage (JV.int 100)) then
                    let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "shakeListener") "onSmallShakeEvent_0" #[])
                    let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "vibration") "vibrate_3" #[(<- JR.getInherited this "UnitLayer" "duration"), (JV.int 0), (JV.int 0)])
                    pure ()
                else
                    if JR.truth (<- JR.lt l_damage (JV.int 1000)) then
                        let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "shakeListener") "onMediumShakeEvent_0" #[])
                        let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "vibration") "vibrate_3" #[(<- JR.mul (<- JR.getInherited this "UnitLayer" "duration") (JV.int 2)), (JV.int 0), (JV.int 0)])
                        pure ()
                    else
                        if JR.truth (<- JR.lt l_damage (JV.int 3000)) then
                            let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "shakeListener") "onLargeShakeEvent_0" #[])
                            let _ := (<- JR.call (<- JR.getInherited this "UnitLayer" "vibration") "vibrate_3" #[(<- JR.mul (<- JR.getInherited this "UnitLayer" "duration") (JV.int 4)), (JV.int 0), (JV.int 0)])
                            pure ()
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_getLoad_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "resourceLoad"))


def m_clearResourceAnimation_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "resourceAnimation" (<- JR.call (<- JR.callStatic "NullIndexedAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)])
    pure JV.null


def m_setLoad_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.gt l_resource (JV.int 0)) then
        JR.setField this "resourceAnimation" (<- JR.getField this "initResourceAnimation")
        pure ()
    else
        let _ := (<- JR.call this "clearResourceAnimation_0" #[])
        pure ()
    JR.setField this "resourceLoad" (JR.asI l_resource)
    pure JV.null


def m_addLoad_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "resourceLoad" (JR.castLike (<- JR.getField this "resourceLoad") (<- JR.add (<- JR.getField this "resourceLoad") l_resource))
    pure JV.null


def m_handleCost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.gt (<- JR.call this "getLoad_0" #[]) (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "CAPITAL_EVENT") "setValue_1" #[(<- JR.call this "getLoad_0" #[])])
        let _ := (<- JR.call (<- JR.callStatic "CapitalEventHandlerFactory" "getInstance_1" #[(<- JR.aget (<- JR.call l_ownerLayer "getGroupInterface_0" #[]) (JV.int 0))]) "fireEvent_1" #[(<- JR.getField this "CAPITAL_EVENT")])
        let _ := (<- JR.call this "setLoad_1" #[(JV.int 0)])
        pure ()
    pure JV.null


def m_createHudPaintable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayerHudPaintable : JV := (<- JR.callStatic "RTSLayerHudPaintable" "getInstance_0" #[])
    let _ := (<- JR.call l_rtsLayerHudPaintable "setBasicColorP_1" #[(<- JR.call (<- JR.getInherited this "UnitLayer" "allBinaryGameLayerManagerP") "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call l_rtsLayerHudPaintable "setRtsLayer_1" #[this])
    return l_rtsLayerHudPaintable


def m_getHudPaintable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayerHudPaintable : JV := (<- JR.callStatic "RTSLayerHudPaintable" "getInstance_0" #[])
    return l_rtsLayerHudPaintable


def m_getType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 1))


def m_getStaticType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 1))


def m_getUnitWaypointBehavior_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callInherited this "UnitLayer" "getWaypointBehavior_0" #[])


def m_getTrackingEvent_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "trackingEvent")


def m_getCaptionAnimationHelper_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "captionAnimationHelper")


def m_isSelfUpgradeable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_getMaxResourceLoad_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asS (<- JR.getField this "maxResourceLoad"))


def m_getPartialpositionlist_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "UnitLayer" "partialPositionList")


def jinit_25 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_remoteInfo : JV := (JR.arg jargs 0)
    let mut l_parentLayer : JV := (JR.arg jargs 1)
    let mut l_advancedRTSProperties : JV := (JR.arg jargs 2)
    let mut l_groupInterface : JV := (JR.arg jargs 3)
    let mut l_rootName : JV := (JR.arg jargs 4)
    let mut l_name : JV := (JR.arg jargs 5)
    let mut l_vehicleProperties : JV := (JR.arg jargs 6)
    let mut l_healthInterface : JV := (JR.arg jargs 7)
    let mut l_maxResourceLoad : JV := (JR.arg jargs 8)
    let mut l_moveSoundInterface : JV := (JR.arg jargs 9)
    let mut l_waypointLayerInterfaceFactoryInterface : JV := (JR.arg jargs 10)
    let mut l_animationInterfaceFactoryInterface : JV := (JR.arg jargs 11)
    let mut l_emptyAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 12)
    let mut l_baseAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 13)
    let mut l_buildAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 14)
    let mut l_verticleBuildAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 15)
    let mut l_decalAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 16)
    let mut l_resourceAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 17)
    let mut l_proceduralAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 18)
    let mut l_rectangle : JV := (JR.arg jargs 19)
    let mut l_direction : JV := (JR.arg jargs 20)
    let mut l_x : JV := (JR.asI (JR.arg jargs 21))
    let mut l_y : JV := (JR.asI (JR.arg jargs 22))
    let mut l_z : JV := (JR.asI (JR.arg jargs 23))
    let mut l_viewPosition : JV := (JR.arg jargs 24)
    let _ <- JR.superInit "AdvancedRTSGameLayer" this #[l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, (<- JR.new "WaypointRTSFormInput" #[l_groupInterface, (JV.bool true)]), l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, l_viewPosition]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "UnitLayer" "setCollidableInferface_1" #[(<- JR.new "CollidableUnitBehavior" #[(JV.bool true)])])
    JR.setField this "waypointLayerInterfaceFactoryInterface" l_waypointLayerInterfaceFactoryInterface
    JR.setField this "maxResourceLoad" (JR.asS (<- JR.call l_maxResourceLoad "shortValue_0" #[]))
    JR.setField this "moveSoundInterface" l_moveSoundInterface
    if JR.truth (<- JR.call (<- JR.callStatic "Features" "getInstance_0" #[]) "isFeature_1" #[(<- JR.getField (<- JR.callStatic "GameFeatureFactory" "getInstance_0" #[]) "DAMAGE_FLOATERS")]) then
        JR.setField this "damageFloaters" (<- JR.new "PtsDamageFloaters" #[this])
        JR.setField this "damageFloatersPaintableInterface" (<- JR.getField this "damageFloaters")
        pure ()
    else
        JR.setField this "damageFloatersPaintableInterface" (<- JR.callStatic "NullPaintable" "getInstance_0" #[])
        JR.setField this "damageFloaters" (<- JR.new "DamageFloaters" #[])
        pure ()
    if JR.truth (<- JR.call (<- JR.callStatic "Features" "getInstance_0" #[]) "isFeature_1" #[(<- JR.getField (<- JR.callStatic "GameFeatureFactory" "getInstance_0" #[]) "HEALTH_BARS")]) then
        JR.setField this "healthBar" (<- JR.new "HealthBar" #[this, (<- JR.callInherited this "UnitLayer" "getHealthInterface_0" #[]), (<- JR.new "HealthBarTwodAnimation" #[this, (<- JR.getField (<- JR.callStatic "BasicHudFactory" "getInstance_0" #[]) "BOTTOMLEFT")]), (JV.int (-1))])
        pure ()
    else
        JR.setField this "healthBar" (<- JR.callStatic "NullPaintable" "getInstance_0" #[])
        pure ()
    JR.setField this "decalAnimation" (<- JR.call l_decalAnimationInterfaceFactoryInterface "getInstance_1" #[(JV.int 0)])
    JR.setField this "initResourceAnimation" (<- JR.call l_resourceAnimationInterfaceFactoryInterface "getInstance_1" #[(JV.int 0)])
    let _ := (<- JR.call (<- JR.getField this "initResourceAnimation") "setFrameByDirection_1" #[l_direction])
    let _ := (<- JR.call (<- JR.getField this "decalAnimation") "setFrameByDirection_1" #[l_direction])
    JR.setField this "rotationAnimationInterfaceP" (<- JR.getInherited this "UnitLayer" "indexedButShouldBeRotationAnimationInterface")
    let _ := (<- JR.call (<- JR.getField this "rotationAnimationInterfaceP") "setFrameByDirection_1" #[l_direction])
    let _ := (<- JR.callInherited this "UnitLayer" "setMaxLevel_1" #[(JV.int 12)])
    JR.setField this "vehicleProperties" l_vehicleProperties
    JR.setField this "trackingEvent" (<- JR.new "TrackingEvent" #[this])
    JR.setField this "initPathAnimation" (<- JR.new "PathAnimation" #[this, (<- JR.callStatic "LinePathRelativeAnimation" "getInstance_0" #[])])
    pure this

initialize JR.registerClass {
    name := "UnitLayer",
    javaName := "org.allbinary.game.layer.unit.UnitLayer",
    super := "AdvancedRTSGameLayer",
    interfaces := #["BuildingEventListenerInterface", "TrackingEventListenerInterface"],
    isInterface := false,
    fields := #[("basicColorFactory", JV.null), ("groupCommonFactory", JV.null), ("layerPartialCellPositionsUtil", JV.null), ("layerDistanceUtil_UnitLayer", JV.null), ("angleFactory", JV.null), ("cellPositionFactory", JV.null), ("maxResourceLoad", (JV.short 0)), ("vehicleProperties", JV.null), ("accelerationBasicDecimal", JV.null), ("decelerationBasicDecimal", JV.null), ("trackingEvent", JV.null), ("damageFloaters", JV.null), ("damageFloatersPaintableInterface", JV.null), ("healthBar", JV.null), ("moveSoundInterface", JV.null), ("initResourceAnimation", JV.null), ("resourceAnimation", JV.null), ("initPathAnimation", JV.null), ("pathAnimation", JV.null), ("captionAnimationHelper", JV.null), ("decalAnimation", JV.null), ("waypointLayerInterfaceFactoryInterface", JV.null), ("resourceLoad", (JV.int 0)), ("weaponRange", (JV.int 0)), ("rtsLogHelper", JV.null), ("rotationAnimationInterfaceP", JV.null), ("movementAngle", JV.null), ("steeringInsideGeographicMapCellPosition", JV.null), ("sensorGeographicMapCellPositionList", JV.null), ("CAPITAL_EVENT", JV.null)],
    statics := #[("partialPositionList", JV.null), ("SENSOR_RANGE_MULTIPLIER", (JR.asI (JV.int 6))), ("MOVE", (JV.str "Moving"))],
    methods := #[
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("updateWaypointBehavior_1", #["BasicGeographicMap"], false, m_updateWaypointBehavior_1), 
        ("construct_1", #["RTSPlayerLayerInterface"], false, m_construct_1), 
        ("updateSensorGeographicMapCellPositionList_0", #[], false, m_updateSensorGeographicMapCellPositionList_0), 
        ("getSensorGeographicMapCellPositionList_0", #[], false, m_getSensorGeographicMapCellPositionList_0), 
        ("select_0", #[], false, m_select_0), 
        ("deselect_0", #[], false, m_deselect_0), 
        ("setSelected_1", #["boolean"], false, m_setSelected_1), 
        ("setClosestGeographicMapCellHistory_1", #["BasicArrayList"], false, m_setClosestGeographicMapCellHistory_1), 
        ("init_2", #["GeographicMapCellHistory", "BasicArrayList"], false, m_init_2), 
        ("onMovement_1", #["TrackingEvent"], false, m_onMovement_1), 
        ("onMovementFound_1", #["TrackingEvent"], false, m_onMovementFound_1), 
        ("initRangeHack_0", #[], false, m_initRangeHack_0), 
        ("processBuiltTick_1", #["AllBinaryLayerManager"], false, m_processBuiltTick_1), 
        ("teleportTo_1", #["GeographicMapCellPosition"], false, m_teleportTo_1), 
        ("getCurrentGeographicMapCellPosition_0", #[], false, m_getCurrentGeographicMapCellPosition_0), 
        ("fire_2", #["AllBinaryLayerManager", "GameKeyEvent"], false, m_fire_2), 
        ("left_0", #[], false, m_left_0), 
        ("right_0", #[], false, m_right_0), 
        ("down_0", #[], false, m_down_0), 
        ("up_0", #[], false, m_up_0), 
        ("initInputProcessors_0", #[], false, m_initInputProcessors_0), 
        ("processInput_1", #["AllBinaryLayerManager"], false, m_processInput_1), 
        ("accelerate_1", #["BasicDecimal"], false, m_accelerate_1), 
        ("fireAll_1", #["AllBinaryLayerManager"], false, m_fireAll_1), 
        ("downgrade_0", #[], false, m_downgrade_0), 
        ("upgrade_0", #[], false, m_upgrade_0), 
        ("groundFriction_0", #[], false, m_groundFriction_0), 
        ("trackTo_1", #["String"], false, m_trackTo_1), 
        ("trackToDXY_2", #["int", "int"], false, m_trackToDXY_2), 
        ("turnTo_3", #["int", "int", "int"], false, m_turnTo_3), 
        ("handleDeltalX_2", #["int", "int"], false, m_handleDeltalX_2), 
        ("handleDeltalY_2", #["int", "int"], false, m_handleDeltalY_2), 
        ("trackToDXYTargetAngle_3", #["int", "int", "int"], false, m_trackToDXYTargetAngle_3), 
        ("fireOrMove_0", #[], false, m_fireOrMove_0), 
        ("move_0", #[], false, m_move_0), 
        ("allStop_0", #[], false, m_allStop_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("onBuildingEvent_1", #["RTSLayerEvent"], false, m_onBuildingEvent_1), 
        ("getVehicleProperties_0", #[], false, m_getVehicleProperties_0), 
        ("damage_2", #["int", "int"], false, m_damage_2), 
        ("getDamage_1", #["int"], false, m_getDamage_1), 
        ("setDestroyed_1", #["boolean"], false, m_setDestroyed_1), 
        ("getLoad_0", #[], false, m_getLoad_0), 
        ("clearResourceAnimation_0", #[], false, m_clearResourceAnimation_0), 
        ("setLoad_1", #["int"], false, m_setLoad_1), 
        ("addLoad_1", #["int"], false, m_addLoad_1), 
        ("handleCost_1", #["PathFindingLayerInterface"], false, m_handleCost_1), 
        ("createHudPaintable_0", #[], false, m_createHudPaintable_0), 
        ("getHudPaintable_0", #[], false, m_getHudPaintable_0), 
        ("getType_0", #[], false, m_getType_0), 
        ("getStaticType_0", #[], true, m_getStaticType_0), 
        ("getUnitWaypointBehavior_0", #[], false, m_getUnitWaypointBehavior_0), 
        ("getTrackingEvent_0", #[], false, m_getTrackingEvent_0), 
        ("getCaptionAnimationHelper_0", #[], false, m_getCaptionAnimationHelper_0), 
        ("isSelfUpgradeable_0", #[], false, m_isSelfUpgradeable_0), 
        ("getMaxResourceLoad_0", #[], false, m_getMaxResourceLoad_0), 
        ("getPartialpositionlist_0", #[], true, m_getPartialpositionlist_0), 
        ("jinit_25", #["RemoteInfo", "PathFindingLayerInterface", "AdvancedRTSProperties", "GroupArr", "String", "String", "VehicleProperties", "Health", "Integer", "Sound", "LayerInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "ProceduralAnimationInterfaceFactoryInterface", "Rectangle", "Direction", "int", "int", "int", "ViewPositionBase"], false, jinit_25)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UnitLayer


