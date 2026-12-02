-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CollidableRTSBehavior

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isCollision_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collidableInterfaceCompositeInterface : JV := (JR.arg jargs 1)
    let mut l_collisionTypeFactory : JV := (<- JR.callStatic "CollisionTypeFactory" "getInstance_0" #[])
    let mut l_collisionType : JV := (<- JR.call (<- JR.call l_collidableInterfaceCompositeInterface "getCollidableInferface_0" #[]) "getCollisionTypeWith_1" #[l_ownerLayer])
    if JR.truth (<- JR.eq l_collisionType (<- JR.getField l_collisionTypeFactory "PICKUP")) then
        pure ()
    else
        if JR.truth (<- JR.eq l_collisionType (<- JR.getField l_collisionTypeFactory "COLLISION")) then
            return (<- JR.callSuper "CollidableDestroyableDamageableBehavior" this "isCollision_2" #[l_ownerLayer, l_collidableInterfaceCompositeInterface])
        else
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.le (<- JR.call l_collidableInterfaceCompositeInterface "getX2_0" #[]) (<- JR.call l_ownerLayer "getXP_0" #[])) (do pure (<- JR.le (<- JR.call l_collidableInterfaceCompositeInterface "getY2_0" #[]) (<- JR.call l_ownerLayer "getYP_0" #[])))) (do pure (<- JR.ge (<- JR.call l_collidableInterfaceCompositeInterface "getYP_0" #[]) (<- JR.call l_ownerLayer "getY2_0" #[])))) (do pure (<- JR.ge (<- JR.call l_collidableInterfaceCompositeInterface "getXP_0" #[]) (<- JR.call l_ownerLayer "getX2_0" #[])))) then
                return (JV.bool false)
            else
                return (JV.bool true)
            pure ()
    return (JV.bool false)


def m_collide_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collidableInterfaceCompositeInterface : JV := (JR.arg jargs 1)
    let mut l_collisionTypeFactory : JV := (<- JR.callStatic "CollisionTypeFactory" "getInstance_0" #[])
    let mut l_collisionType : JV := (<- JR.call (<- JR.call l_collidableInterfaceCompositeInterface "getCollidableInferface_0" #[]) "getCollisionTypeWith_1" #[l_ownerLayer])
    if JR.truth (<- JR.eq l_collisionType (<- JR.getField l_collisionTypeFactory "PICKUP")) then
        pure ()
    else
        if JR.truth (<- JR.eq l_collisionType (<- JR.getField l_collisionTypeFactory "COLLISION")) then
            let _ := (<- JR.callSuper "CollidableDestroyableDamageableBehavior" this "collide_2" #[l_ownerLayer, l_collidableInterfaceCompositeInterface])
            pure ()
        else
            let _ := (<- JR.call this "collideNone_2" #[l_ownerLayer, l_collidableInterfaceCompositeInterface])
            pure ()
    pure JV.null


def m_collideNone_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collidableInterface : JV := (JR.arg jargs 1)
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_collidable : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "CollidableDestroyableDamageableBehavior" this #[l_collidable]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CollidableRTSBehavior",
    javaName := "org.allbinary.game.layer.CollidableRTSBehavior",
    super := "CollidableDestroyableDamageableBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("isCollision_2", #["CollidableCompositeLayer", "CollidableCompositeLayer"], false, m_isCollision_2), 
        ("collide_2", #["CollidableCompositeLayer", "CollidableCompositeLayer"], false, m_collide_2), 
        ("collideNone_2", #["CollidableCompositeLayer", "CollidableCompositeLayer"], false, m_collideNone_2), 
        ("jinit_1", #["boolean"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CollidableRTSBehavior


