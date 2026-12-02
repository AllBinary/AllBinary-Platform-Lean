-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CollidableVehicleBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "totalImpactVelocity" (JR.asJ (JV.long 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_collide_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collidableInterfaceCompositeInterface : JV := (JR.arg jargs 1)
    let mut l_collisionTypeFactory : JV := (<- JR.callStatic "CollisionTypeFactory" "getInstance_0" #[])
    let mut l_collisionType : JV := (<- JR.call (<- JR.call l_collidableInterfaceCompositeInterface "getCollidableInferface_0" #[]) "getCollisionTypeWith_1" #[l_ownerLayer])
    if JR.truth (<- JR.eq l_collisionType (<- JR.getField l_collisionTypeFactory "PICKUP")) then
        let mut l_collidableDestroyableDamageableLayer : JV := (l_ownerLayer)
        let _ := (<- JR.call (<- JR.call l_collidableDestroyableDamageableLayer "getPickupBehavior_0" #[]) "doPickupLayer_1" #[l_collidableInterfaceCompositeInterface])
        pure ()
    else
        if JR.truth (<- JR.eq l_collisionType (<- JR.getField l_collisionTypeFactory "COLLISION")) then
            let _ := (<- JR.callSuper "CollidableDestroyableDamageableBehavior" this "collide_2" #[l_ownerLayer, l_collidableInterfaceCompositeInterface])
            pure ()
        else
            let _ := (<- JR.call this "collideVehicle_2" #[l_ownerLayer, l_collidableInterfaceCompositeInterface])
            pure ()
    pure JV.null


def m_collideInterface_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_collidableInterfaceCompositeInterface : JV := (JR.arg jargs 1)
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(JV.str "Don't Use Interface Version It Is Slower"), this])
    pure JV.null


def m_collideVehicle_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let mut l_vehiclePropertiesCompositeInterface : JV := (JR.arg jargs 1)
    let mut l_ownerVehicleLayerInterface : JV := (l_ownerLayer)
    let mut l_ownerVehicleProperties : JV := (<- JR.call l_ownerVehicleLayerInterface "getVehicleProperties_0" #[])
    let mut l_vehicleProperties : JV := (<- JR.call l_vehiclePropertiesCompositeInterface "getVehicleProperties_0" #[])
    let mut l_impactVelocityX : JV := (JR.asJ (<- JR.sub (<- JR.call (<- JR.call (<- JR.call l_ownerVehicleProperties "getVelocityProperties_0" #[]) "getVelocityXBasicDecimalP_0" #[]) "getUnscaled_0" #[]) (<- JR.call (<- JR.call (<- JR.call l_vehicleProperties "getVelocityProperties_0" #[]) "getVelocityXBasicDecimalP_0" #[]) "getUnscaled_0" #[])))
    let mut l_impactVelocityY : JV := (JR.asJ (<- JR.sub (<- JR.call (<- JR.call (<- JR.call l_ownerVehicleProperties "getVelocityProperties_0" #[]) "getVelocityYBasicDecimalP_0" #[]) "getUnscaled_0" #[]) (<- JR.call (<- JR.call (<- JR.call l_vehicleProperties "getVelocityProperties_0" #[]) "getVelocityYBasicDecimalP_0" #[]) "getUnscaled_0" #[])))
    if JR.truth (<- JR.ne l_impactVelocityX (JV.long 0)) then
        JR.setField this "halfImpactVelocityX" (JR.asJ ((<- JR.shr l_impactVelocityX (JV.int 1))))
        let _ := (<- JR.call (<- JR.call (<- JR.call l_ownerVehicleProperties "getVelocityProperties_0" #[]) "getVelocityXBasicDecimalP_0" #[]) "addlong_1" #[(<- JR.getField this "halfImpactVelocityX")])
        let _ := (<- JR.call (<- JR.call (<- JR.call l_vehicleProperties "getVelocityProperties_0" #[]) "getVelocityXBasicDecimalP_0" #[]) "addlong_1" #[(<- JR.getField this "halfImpactVelocityX")])
        pure ()
    else
        pure ()
    if JR.truth (<- JR.ne l_impactVelocityY (JV.long 0)) then
        JR.setField this "halfImpactVelocityY" (JR.asJ ((<- JR.shr l_impactVelocityY (JV.int 1))))
        let _ := (<- JR.call (<- JR.call (<- JR.call l_ownerVehicleProperties "getVelocityProperties_0" #[]) "getVelocityYBasicDecimalP_0" #[]) "addlong_1" #[(<- JR.getField this "halfImpactVelocityY")])
        let _ := (<- JR.call (<- JR.call (<- JR.call l_vehicleProperties "getVelocityProperties_0" #[]) "getVelocityXBasicDecimalP_0" #[]) "addlong_1" #[(<- JR.getField this "halfImpactVelocityY")])
        pure ()
    else
        pure ()
    let _ := (<- JR.call this "collideFriction_1" #[l_ownerVehicleLayerInterface])
    let _ := (<- JR.call this "collideFriction_1" #[l_vehiclePropertiesCompositeInterface])
    JR.setField this "totalImpactVelocity" (JR.asJ (<- JR.add l_impactVelocityX l_impactVelocityY))
    pure JV.null


def m_collideFriction_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vehiclePropertiesCompositeInterface : JV := (JR.arg jargs 0)
    let mut l_vehicleFrictionProperties : JV := (<- JR.call (<- JR.call l_vehiclePropertiesCompositeInterface "getVehicleProperties_0" #[]) "getVehicleFrictionProperties_0" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.call l_vehiclePropertiesCompositeInterface "getVehicleProperties_0" #[]) "getVehicleFrictionProperties_0" #[]) "friction_2" #[(<- JR.call (<- JR.call l_vehiclePropertiesCompositeInterface "getVehicleProperties_0" #[]) "getVelocityProperties_0" #[]), (<- JR.call l_vehicleFrictionProperties "getCrashFrictionNominator_0" #[])])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_collidable : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "CollidableDestroyableDamageableBehavior" this #[l_collidable]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CollidableVehicleBehavior",
    javaName := "org.allbinary.game.layer.CollidableVehicleBehavior",
    super := "CollidableDestroyableDamageableBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[("totalImpactVelocity", (JV.long 0)), ("halfImpactVelocityX", (JV.long 0)), ("halfImpactVelocityY", (JV.long 0))],
    statics := #[],
    methods := #[
        ("collide_2", #["CollidableCompositeLayer", "CollidableCompositeLayer"], false, m_collide_2), 
        ("collideInterface_2", #["CollidableCompositeLayer", "CollidableInterfaceCompositeInterface"], false, m_collideInterface_2), 
        ("collideVehicle_2", #["CollidableCompositeLayer", "VehiclePropertiesCompositeInterface"], false, m_collideVehicle_2), 
        ("collideFriction_1", #["VehiclePropertiesCompositeInterface"], false, m_collideFriction_1), 
        ("jinit_1", #["boolean"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CollidableVehicleBehavior


