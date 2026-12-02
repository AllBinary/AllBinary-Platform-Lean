-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.unit
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CollidableUnitBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "layerPartialCellPositionsUtil" (<- JR.callStatic "LayerPartialCellPositionsUtil" "getInstance_0" #[])
    JR.setField this "simpleSteeringVisitor" (<- JR.newWith "CollidableUnitBehavior_SimpleSteeringVisitor" this #[] #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_collideNone_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collidableInterfaceCompositeInterface : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "chase_2" #[l_ownerLayer, l_collidableInterfaceCompositeInterface])
    let mut l_rtsLayer : JV := l_collidableInterfaceCompositeInterface
    if JR.truth (<- JR.eq (<- JR.call l_rtsLayer "getType_0" #[]) (<- JR.callStatic "UnitLayer" "getStaticType_0" #[])) then
        let _ := (<- JR.call this "collideUnit_2" #[l_ownerLayer, l_rtsLayer])
        pure ()
    pure JV.null


def m_steer_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collidableInterfaceCompositeInterface : JV := (JR.arg jargs 1)
    let mut l_ownerUnitLayer : JV := l_ownerLayer
    let mut l_unitLayer : JV := l_collidableInterfaceCompositeInterface
    let mut l_angleInfo2 : JV := (<- JR.call (<- JR.call l_unitLayer "getRotationAnimationInterface_0" #[]) "getAngleInfoP_0" #[])
    let mut l_angleInfo : JV := (<- JR.call (<- JR.call l_ownerUnitLayer "getRotationAnimationInterface_0" #[]) "getAngleInfoP_0" #[])
    let mut l_angle : JV := (JR.asI (<- JR.sub (<- JR.call l_angleInfo "getAngle_0" #[]) (<- JR.call l_angleInfo2 "getAngle_0" #[])))
    if JR.truth (<- JR.cor (<- JR.lt l_angle (JV.int 90)) (do pure (<- JR.gt l_angle (JV.int 270)))) then
        return (JV.bool true)
    else
        if JR.truth (<- JR.cor (<- JR.ge l_angle (JV.int 90)) (do pure (<- JR.le l_angle (JV.int 270)))) then
            let _ := (<- JR.call (<- JR.call l_ownerUnitLayer "getGameKeyEventList_0" #[]) "add_1" #[(<- JR.call (<- JR.callStatic "GameKeyEventFactory" "getInstance_0" #[]) "getInstanceForKey_2" #[l_ownerUnitLayer, (<- JR.getStatic "Canvas" "RIGHT")])])
            return (JV.bool false)
    throw (<- JR.new "Exception" #[(JV.str "Error")])


def m_chase_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collidableInterfaceCompositeInterface : JV := (JR.arg jargs 1)
    let mut l_rtsLayer : JV := l_collidableInterfaceCompositeInterface
    if JR.truth (<- JR.eq (<- JR.call l_rtsLayer "getType_0" #[]) (<- JR.callStatic "UnitLayer" "getStaticType_0" #[])) then
        if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.getField this "simpleSteeringVisitor") "getList_0" #[]) "contains_1" #[l_collidableInterfaceCompositeInterface])) then
            let _ := (<- JR.call (<- JR.call (<- JR.getField this "simpleSteeringVisitor") "getList_0" #[]) "add_1" #[l_collidableInterfaceCompositeInterface])
            pure ()
        let mut l_ownerUnitLayer : JV := l_ownerLayer
        let mut l_list : JV := (<- JR.call (<- JR.call l_ownerUnitLayer "getUnitWaypointBehavior_0" #[]) "getSteeringVisitorList_0" #[])
        if JR.truth (JR.not (<- JR.call l_list "contains_1" #[(<- JR.getField this "simpleSteeringVisitor")])) then
            let _ := (<- JR.call l_list "add_1" #[(<- JR.getField this "simpleSteeringVisitor")])
            pure ()
        pure ()
    pure JV.null


def m_collideUnit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_unitLayer : JV := (JR.arg jargs 1)
    let mut l_ownerUnitLayer : JV := l_ownerLayer
    let mut l_partialPositionList : JV := (<- JR.callStatic "UnitLayer" "getPartialpositionlist_0" #[])
    let mut l_geographicMapCompositeInterface : JV := (<- JR.getField l_ownerUnitLayer "allBinaryGameLayerManagerP")
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let mut l_basicGeographicMap : JV := l_geographicMapInterface
    let mut l_dropCellPositionHistory : JV := (<- JR.callStatic "DropCellPositionHistory" "getInstance_0" #[])
    let mut l_tiledLayerUtil : JV := (<- JR.callStatic "TiledLayerUtil" "getInstance_0" #[])
    let mut l_tiledLayer : JV := (<- JR.call l_basicGeographicMap "getAllBinaryTiledLayer_0" #[])
    if JR.truth (<- JR.cand (<- JR.lt (<- JR.call l_ownerLayer "getXP_0" #[]) (<- JR.call l_unitLayer "getXP_0" #[])) (do pure (<- JR.gt (<- JR.call l_ownerLayer "getX2_0" #[]) (<- JR.call l_unitLayer "getXP_0" #[])))) then
        let mut l_diff : JV := (JR.asI (<- JR.add (<- JR.call l_ownerLayer "getWidth_0" #[]) (JV.int 1)))
        let _ := (<- JR.call (<- JR.getField this "layerPartialCellPositionsUtil") "getAllDXY_5" #[l_basicGeographicMap, l_ownerLayer, (JR.neg l_diff), (JV.int 0), l_partialPositionList])
        if JR.truth (JR.not (<- JR.call l_dropCellPositionHistory "anyCellPositionWithDrop_1" #[l_partialPositionList])) then
            let mut l_x : JV := (JR.asI (<- JR.sub (<- JR.call l_unitLayer "getXP_0" #[]) l_diff))
            let mut l_y : JV := (JR.asI (<- JR.call l_ownerLayer "getYP_0" #[]))
            l_x := (JR.asI (<- JR.call l_tiledLayerUtil "keepOnMapX_3" #[l_tiledLayer, l_x, (<- JR.call l_ownerLayer "getWidth_0" #[])]))
            l_y := (JR.asI (<- JR.call l_tiledLayerUtil "keepOnMapY_3" #[l_tiledLayer, l_y, (<- JR.call l_ownerLayer "getHeight_0" #[])]))
            let _ := (<- JR.call l_ownerLayer "setPosition_3" #[l_x, l_y, (<- JR.call l_ownerLayer "getZP_0" #[])])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "layerPartialCellPositionsUtil") "getAllDXY_5" #[l_basicGeographicMap, l_unitLayer, l_diff, (JV.int 0), l_partialPositionList])
        if JR.truth (JR.not (<- JR.call l_dropCellPositionHistory "anyCellPositionWithDrop_1" #[l_partialPositionList])) then
            let mut l_x : JV := (JR.asI (<- JR.add (<- JR.call l_unitLayer "getXP_0" #[]) l_diff))
            let mut l_y : JV := (JR.asI (<- JR.call l_unitLayer "getYP_0" #[]))
            l_x := (JR.asI (<- JR.call l_tiledLayerUtil "keepOnMapX_3" #[l_tiledLayer, l_x, (<- JR.call l_unitLayer "getWidth_0" #[])]))
            l_y := (JR.asI (<- JR.call l_tiledLayerUtil "keepOnMapY_3" #[l_tiledLayer, l_y, (<- JR.call l_unitLayer "getHeight_0" #[])]))
            let _ := (<- JR.call l_unitLayer "setPosition_3" #[l_x, l_y, (<- JR.call l_unitLayer "getZP_0" #[])])
            pure ()
        pure ()
    if JR.truth (<- JR.cand (<- JR.lt (<- JR.call l_ownerLayer "getYP_0" #[]) (<- JR.call l_unitLayer "getYP_0" #[])) (do pure (<- JR.gt (<- JR.call l_ownerLayer "getY2_0" #[]) (<- JR.call l_unitLayer "getYP_0" #[])))) then
        let mut l_diff : JV := (JR.asI (<- JR.add (<- JR.call l_ownerLayer "getHeight_0" #[]) (JV.int 1)))
        let _ := (<- JR.call (<- JR.getField this "layerPartialCellPositionsUtil") "getAllDXY_5" #[l_basicGeographicMap, l_ownerLayer, (JV.int 0), (JR.neg l_diff), l_partialPositionList])
        if JR.truth (JR.not (<- JR.call l_dropCellPositionHistory "anyCellPositionWithDrop_1" #[l_partialPositionList])) then
            let mut l_x : JV := (JR.asI (<- JR.call l_ownerLayer "getXP_0" #[]))
            let mut l_y : JV := (JR.asI (<- JR.sub (<- JR.call l_unitLayer "getYP_0" #[]) l_diff))
            l_x := (JR.asI (<- JR.call l_tiledLayerUtil "keepOnMapX_3" #[l_tiledLayer, l_x, (<- JR.call l_ownerLayer "getWidth_0" #[])]))
            l_y := (JR.asI (<- JR.call l_tiledLayerUtil "keepOnMapY_3" #[l_tiledLayer, l_y, (<- JR.call l_ownerLayer "getHeight_0" #[])]))
            let _ := (<- JR.call l_ownerLayer "setPosition_3" #[l_x, l_y, (<- JR.call l_ownerLayer "getZP_0" #[])])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "layerPartialCellPositionsUtil") "getAllDXY_5" #[l_basicGeographicMap, l_unitLayer, (JV.int 0), l_diff, l_partialPositionList])
        if JR.truth (JR.not (<- JR.call l_dropCellPositionHistory "anyCellPositionWithDrop_1" #[l_partialPositionList])) then
            let mut l_x : JV := (JR.asI (<- JR.call l_unitLayer "getXP_0" #[]))
            let mut l_y : JV := (JR.asI (<- JR.add (<- JR.call l_unitLayer "getYP_0" #[]) l_diff))
            l_x := (JR.asI (<- JR.call l_tiledLayerUtil "keepOnMapX_3" #[l_tiledLayer, l_x, (<- JR.call l_unitLayer "getWidth_0" #[])]))
            l_y := (JR.asI (<- JR.call l_tiledLayerUtil "keepOnMapY_3" #[l_tiledLayer, l_y, (<- JR.call l_unitLayer "getHeight_0" #[])]))
            let _ := (<- JR.call l_unitLayer "setPosition_3" #[l_x, l_y, (<- JR.call l_unitLayer "getZP_0" #[])])
            pure ()
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_collidable : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "CollidableRTSBehavior" this #[l_collidable]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CollidableUnitBehavior",
    javaName := "org.allbinary.game.layer.unit.CollidableUnitBehavior",
    super := "CollidableRTSBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[("layerPartialCellPositionsUtil", JV.null), ("simpleSteeringVisitor", JV.null)],
    statics := #[],
    methods := #[
        ("collideNone_2", #["CollidableCompositeLayer", "CollidableCompositeLayer"], false, m_collideNone_2), 
        ("steer_2", #["CollidableCompositeLayer", "CollidableCompositeLayer"], false, m_steer_2), 
        ("chase_2", #["CollidableCompositeLayer", "CollidableCompositeLayer"], false, m_chase_2), 
        ("collideUnit_2", #["CollidableCompositeLayer", "UnitLayer"], false, m_collideUnit_2), 
        ("jinit_1", #["boolean"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CollidableUnitBehavior


namespace jclass_CollidableUnitBehavior_SimpleSteeringVisitor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let mut l_ownerLayer : JV := l_anyType
        if JR.truth (<- JR.gt (<- JR.call (<- JR.callInherited this "CollidableUnitBehavior_SimpleSteeringVisitor" "getList_0" #[]) "size_0" #[]) (JV.int 0)) then
            let mut l_allbinaryLayer : JV := (<- JR.call (<- JR.callInherited this "CollidableUnitBehavior_SimpleSteeringVisitor" "getList_0" #[]) "get_1" #[(JV.int 0)])
            let mut l_clear : JV := (<- JR.call (<- JR.outer this 1) "steer_2" #[l_ownerLayer, l_allbinaryLayer])
            if JR.truth l_clear then
                let _ := (<- JR.call (<- JR.callInherited this "CollidableUnitBehavior_SimpleSteeringVisitor" "getList_0" #[]) "clear_0" #[])
                return (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
            return (<- JR.getField (<- JR.callStatic "BooleanFactory" "getInstance_0" #[]) "TRUE")
        return (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "visit"), l_e])
            return (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "SteeringVisitor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CollidableUnitBehavior_SimpleSteeringVisitor",
    javaName := "org.allbinary.game.layer.unit.CollidableUnitBehavior$SimpleSteeringVisitor",
    super := "SteeringVisitor",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("visit_1", #["Any"], false, m_visit_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CollidableUnitBehavior_SimpleSteeringVisitor


