-- Generated Code Do Not Modify
-- package org.allbinary.game.input.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WaypointRTSFormInput

def jfields (this : JV) : JM JV := do
    JR.setField this "WAYPOINT_EVENT" (<- JR.new "RTSLayerEvent" #[(<- JR.getStatic "NullRTSLayer" "NULL_RTS_LAYER")])
    JR.setField this "stickyAssociatedRtsLayer" (<- JR.getStatic "NullPathFindingLayer" "NULL_PATH_FINDING_LAYER")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "RTSFormInput" this "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
    let mut l_geographicMapCompositeInterface : JV := l_allBinaryGameLayerManager
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let _ := (<- JR.call (<- JR.getField this "dragToSpotGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "spotTakenGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "buildingCollisionGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "roadCollisionGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "newWaypointGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "noMoneyGameNotificationEvent") "setBasicColorP_1" #[(<- JR.call l_geographicMapInterface "getForegroundBasicColor_0" #[])])
    pure JV.null


def m_processAtPoint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedRtsLayer : JV := (JR.arg jargs 0)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 1)
    let mut l_layerManager : JV := (JR.arg jargs 2)
    let mut l_point : JV := (JR.arg jargs 3)
    let _ := (<- JR.callSuper "RTSFormInput" this "process_1" #[l_layerManager])
    if JR.truth (<- JR.cor (<- JR.callInherited this "WaypointRTSFormInput" "isStickyItemSelected_0" #[]) (do pure (<- JR.eq l_associatedRtsLayer (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])))) then
        if JR.truth (<- JR.cand (<- JR.callInherited this "WaypointRTSFormInput" "isStickyItemSelected_0" #[]) (do pure (<- JR.eq l_associatedRtsLayer (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])))) then
            let mut l_geographicMapCompositeInterface : JV := l_layerManager
            let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
            let mut l_allBinaryTiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
            let mut l_x : JV := (JR.asI (<- JR.add (<- JR.call l_point "getX_0" #[]) (<- JR.call l_allBinaryTiledLayer "getXP_0" #[])))
            let mut l_y : JV := (JR.asI (<- JR.add (<- JR.call l_point "getY_0" #[]) (<- JR.call l_allBinaryTiledLayer "getYP_0" #[])))
            let mut l_geographicMapCellPosition : JV := (<- JR.call l_geographicMapInterface "getCellPositionAtXY_2" #[l_x, l_y])
            let _ := (<- JR.call this "processCellPosition_3" #[l_rtsPlayerLayerInterface, l_layerManager, l_geographicMapCellPosition])
            pure ()
        else
            if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
                let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "dragToSpotGameNotificationEvent")])
                pure ()
            pure ()
        pure ()
    else
        if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
            let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "spotTakenGameNotificationEvent")])
            pure ()
        pure ()
    pure JV.null


def m_processCellPosition_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let mut l_layerManager : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 2)
    let mut l_itemIndex : JV := (JR.asI (<- JR.callInherited this "WaypointRTSFormInput" "getSelectedStickyItemIndex_0" #[]))
    if JR.truth (<- JR.eq (<- JR.aget (<- JR.getInherited this "WaypointRTSFormInput" "newUnconstructedRTSLayerInterfaceArray") l_itemIndex) (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])) then
        JR.aset (<- JR.getInherited this "WaypointRTSFormInput" "newUnconstructedRTSLayerInterfaceArray") l_itemIndex (<- JR.callInherited this "WaypointRTSFormInput" "getInstance_3" #[l_layerManager, (<- JR.callInherited this "WaypointRTSFormInput" "getSelectedStickyItem_0" #[]), l_geographicMapCellPosition])
        pure ()
    else
        let mut l_cellPoint : JV := (<- JR.call l_geographicMapCellPosition "getPoint_0" #[])
        let mut l_rtsLayer : JV := (<- JR.aget (<- JR.getInherited this "WaypointRTSFormInput" "newUnconstructedRTSLayerInterfaceArray") l_itemIndex)
        let _ := (<- JR.call l_rtsLayer "setPosition_3" #[(<- JR.call l_cellPoint "getX_0" #[]), (<- JR.call l_cellPoint "getY_0" #[]), (<- JR.call l_rtsLayer "getZP_0" #[])])
        let mut l_geographicMapCompositeInterface : JV := (<- JR.getField l_rtsLayer "allBinaryGameLayerManagerP")
        let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
        let _ := (<- JR.call (<- JR.getField l_rtsLayer "geographicMapCellPositionAreaBase") "update_1" #[l_geographicMapInterface])
        pure ()
    let _ := (<- JR.call this "attemptBuild_4" #[l_rtsPlayerLayerInterface, l_layerManager, (<- JR.aget (<- JR.getInherited this "WaypointRTSFormInput" "newUnconstructedRTSLayerInterfaceArray") l_itemIndex), l_itemIndex])
    pure JV.null


def m_processStickyGameSpecific_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedRtsLayer : JV := (JR.arg jargs 0)
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 1)
    let mut l_layerManager : JV := (JR.arg jargs 2)
    let mut l_item : JV := (JR.arg jargs 3)
    let mut l_index : JV := (JR.asI (JR.arg jargs 4))
    let _ := (<- JR.call (<- JR.getInherited this "WaypointRTSFormInput" "logUtil") "putF_3" #[(<- JR.concat (JV.str "Set Sticking Item: ") l_item), this, (JV.str "processSticky")])
    let _ := (<- JR.callInherited this "WaypointRTSFormInput" "setSelectedStickyItem_1" #[l_item])
    let _ := (<- JR.callInherited this "WaypointRTSFormInput" "setSelectedStickyItemIndex_1" #[l_index])
    let _ := (<- JR.callInherited this "WaypointRTSFormInput" "setStickyItemSelected_1" #[(JV.bool true)])
    JR.setField this "stickyAssociatedRtsLayer" l_associatedRtsLayer
    let _ := (<- JR.call (<- JR.callInherited this "WaypointRTSFormInput" "getHashtable_0" #[]) "put_2" #[(<- JR.getStatic "Layer" "ID"), l_associatedRtsLayer])
    pure JV.null


def m_attemptBuild_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    let mut l_layerManager : JV := (JR.arg jargs 1)
    let mut l_layerInterface : JV := (JR.arg jargs 2)
    let mut l_itemIndex : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getInherited this "WaypointRTSFormInput" "logUtil") "putF_3" #[(<- JR.concat (JV.str "Layer: ") l_layerInterface), this, (JV.str "attemptBuild")])
    if JR.truth (<- JR.eq l_layerInterface JV.null) then
        let _ := (<- JR.call (<- JR.getInherited this "WaypointRTSFormInput" "logUtil") "put_4" #[(JV.str "Layer was null"), this, (JV.str "attemptBuild"), (<- JR.new "Exception" #[])])
        return (JV.bool false)
    let mut l_geographicMapCellPositionArea : JV := (<- JR.getField l_layerInterface "geographicMapCellPositionAreaBase")
    let mut l_list : JV := (<- JR.call l_geographicMapCellPositionArea "getOccupyingGeographicMapCellPositionList_0" #[])
    if JR.truth (<- JR.cor (<- JR.call (<- JR.callStatic "DropCellPositionHistory" "getInstance_0" #[]) "anyCellPositionWithDrop_1" #[l_list]) (do pure (<- JR.call (<- JR.callStatic "WaypointCellPositionHistory" "getInstance_0" #[]) "anyCellPositionWithDrop_1" #[l_list]))) then
        let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
        if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
            let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "buildingCollisionGameNotificationEvent")])
            pure ()
        return (JV.bool false)
    let mut l_geographicMapCompositeInterface : JV := l_layerManager
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let mut l_raceTrackGeographicMapCellTypeFactory : JV := (<- JR.call l_geographicMapInterface "getGeographicMapCellTypeFactory_0" #[])
    let mut l_geographicMapCellType : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
        repeat
            let jtemp20 : JV := (JR.dec l_index)
            l_index := jtemp20
            
            if !(JR.truth (<- JR.ge jtemp20 (JV.int 0))) then break
            l_geographicMapCellType := (<- JR.call l_geographicMapInterface "getCellTypeAt_1" #[(<- JR.call l_list "get_1" #[l_index])])
            if JR.truth (<- JR.call l_raceTrackGeographicMapCellTypeFactory "isPath_1" #[l_geographicMapCellType]) then
                let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
                if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
                    let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "roadCollisionGameNotificationEvent")])
                    pure ()
                return (JV.bool false)
            pure ()
        pure ()
    let mut l_cost : JV := (JR.asI (<- JR.call l_layerInterface "getCost_0" #[]))
    let mut l_capital : JV := (<- JR.call l_rtsPlayerLayerInterface "getCapital_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Trying to Build: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_layerInterface "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " for: $")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_cost])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " with ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_capital "getTotalMoney_0" #[])])
    let _ := (<- JR.call (<- JR.getInherited this "WaypointRTSFormInput" "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "attemptBuild")])
    if JR.truth (<- JR.le l_cost (<- JR.call l_capital "getTotalMoney_0" #[])) then
        let _ := (<- JR.call l_layerInterface "construct_1" #[l_rtsPlayerLayerInterface])
        JR.aset (<- JR.getInherited this "WaypointRTSFormInput" "newUnconstructedRTSLayerInterfaceArray") l_itemIndex (<- JR.callStatic "CollidableDestroyableDamageableLayer" "getNullInstance_0" #[])
        let _ := (<- JR.call l_capital "removeMoney_1" #[l_cost])
        let _ := (<- JR.call (<- JR.callStatic "WaypointCellPositionHistory" "getInstance_0" #[]) "addList_2" #[l_list, l_layerInterface])
        let mut l_geographicMapCellPosition : JV := (<- JR.call l_geographicMapInterface "getCellPositionAtXY_2" #[(<- JR.call l_layerInterface "getXP_0" #[]), (<- JR.call l_layerInterface "getYP_0" #[])])
        let mut l_waypointLayer : JV := l_layerInterface
        let _ := (<- JR.call this "addWayPoint_1" #[l_waypointLayer])
        let mut l_rtsPlayerGameInput : JV := (<- JR.call l_rtsPlayerLayerInterface "getPlayerGameInput_0" #[])
        let _ := (<- JR.call l_rtsPlayerGameInput "setSelectedRTSLayer_2" #[l_layerInterface, l_geographicMapCellPosition])
        let mut l_advancedRTSPlayerLayerInterface : JV := l_rtsPlayerLayerInterface
        let _ := (<- JR.call (<- JR.call l_advancedRTSPlayerLayerInterface "getAdvancedPlayerOwnedRTSLayers_0" #[]) "addWaypoint_1" #[l_layerInterface])
        let _ := (<- JR.call l_layerManager "append_1" #[l_layerInterface])
        let mut l_waypointAvancedRTSGameLayer : JV := l_waypointLayer
        let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_waypointAvancedRTSGameLayer "getWaypointBehavior_0" #[]) "getWaypoint_0" #[]) "getSound_0" #[])])
        if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
            let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "newWaypointGameNotificationEvent")])
            pure ()
        return (JV.bool true)
    else
        let _ := (<- JR.call l_rtsPlayerLayerInterface "add_1" #[(<- JR.callStatic "ErrorSound" "getInstance_0" #[])])
        if JR.truth (JR.not (<- JR.call l_rtsPlayerLayerInterface "implmentsArtificialIntelligenceCompositeInterface_0" #[])) then
            let _ := (<- JR.call (<- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.getField this "noMoneyGameNotificationEvent")])
            pure ()
        return (JV.bool false)
    pure JV.null


def m_addWayPoint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let mut l_stickyAssociatedAdvandedRtsLayer : JV := (<- JR.getField this "stickyAssociatedRtsLayer")
    let mut l_list : JV := (<- JR.call (<- JR.call l_stickyAssociatedAdvandedRtsLayer "getWaypointBehavior_0" #[]) "getOwnedWaypointList_0" #[])
    let _ := (<- JR.call (<- JR.callStatic "RTSLayerUtil" "getInstance_0" #[]) "destroyAndClear_1" #[l_list])
    let _ := (<- JR.call l_list "add_1" #[l_layerInterface])
    if JR.truth (<- JR.getField this "isPrimaryWaypointCreator") then
        let _ := (<- JR.call (<- JR.callStatic "PrimaryWaypointHelper" "getInstance_0" #[]) "setWaypointLayer_1" #[l_layerInterface])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "WAYPOINT_EVENT") "setRtsLayer_1" #[l_layerInterface])
    let _ := (<- JR.call (<- JR.callStatic "WaypointEventHandlerFactory" "getInstance_1" #[(<- JR.aget (<- JR.call l_layerInterface "getGroupInterface_0" #[]) (JV.int 0))]) "fireEvent_1" #[(<- JR.getField this "WAYPOINT_EVENT")])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_groupInterface : JV := (JR.arg jargs 0)
    let mut l_isPrimaryWaypointCreator : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "RTSFormInput" this #[l_groupInterface]
    let _ <- jfields this
    JR.setField this "isPrimaryWaypointCreator" l_isPrimaryWaypointCreator
    let mut l_smallIntegerSingletonFactory : JV := (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    let mut l_basicColorFactory : JV := (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[])
    JR.setField this "dragToSpotGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "DRAG_TO_SPOT"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "WHITE"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "spotTakenGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "SPOT_TAKEN"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "WHITE"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "buildingCollisionGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "BUILDING_COLLISION"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "WHITE"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "roadCollisionGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "ROAD_COLLISION"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "WHITE"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "newWaypointGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "NEW_WAYPOINT"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "WHITE"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    JR.setField this "noMoneyGameNotificationEvent" (<- JR.new "GameNotificationEvent" #[this, (<- JR.getField (<- JR.callStatic "RTSGameStrings" "getInstance_0" #[]) "NO_MONEY"), (<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 2)]), (<- JR.getField l_basicColorFactory "WHITE"), (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "FALSE")])
    pure this

initialize JR.registerClass {
    name := "WaypointRTSFormInput",
    javaName := "org.allbinary.game.input.form.WaypointRTSFormInput",
    super := "RTSFormInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("WAYPOINT_EVENT", JV.null), ("dragToSpotGameNotificationEvent", JV.null), ("spotTakenGameNotificationEvent", JV.null), ("buildingCollisionGameNotificationEvent", JV.null), ("roadCollisionGameNotificationEvent", JV.null), ("newWaypointGameNotificationEvent", JV.null), ("noMoneyGameNotificationEvent", JV.null), ("isPrimaryWaypointCreator", (JV.bool false)), ("stickyAssociatedRtsLayer", JV.null)],
    statics := #[],
    methods := #[
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("processAtPoint_4", #["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "GPoint"], false, m_processAtPoint_4), 
        ("processCellPosition_3", #["RTSPlayerLayerInterface", "AllBinaryLayerManager", "GeographicMapCellPosition"], false, m_processCellPosition_3), 
        ("processStickyGameSpecific_5", #["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], false, m_processStickyGameSpecific_5), 
        ("attemptBuild_4", #["RTSPlayerLayerInterface", "AllBinaryLayerManager", "RTSLayer", "int"], false, m_attemptBuild_4), 
        ("addWayPoint_1", #["WaypointLayer"], false, m_addWayPoint_1), 
        ("jinit_2", #["GroupArr", "boolean"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WaypointRTSFormInput


