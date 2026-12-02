-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NullVehicleLayer

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NullVehicleLayer" "NULL_VEHICLE_LAYER" (<- JR.new "NullVehicleLayer" #[])
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getGroupInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_setPosition_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_z : JV := (JR.asI (JR.arg jargs 2))
    throw (<- JR.new "RuntimeException" #[])


def m_getHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getHalfHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getHalfWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getXP_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getYP_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getZP_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getX2_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getY2_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getZ2_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_isVisible_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_moveDXYZ_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dx : JV := (JR.asI (JR.arg jargs 0))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 1))
    let mut l_dz : JV := (JR.asI (JR.arg jargs 2))
    throw (<- JR.new "RuntimeException" #[])


def m_setVisible_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_visible : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_implmentsTickableInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_implmentsCollidableInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_implmentsGameInputInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_implmentsArtificialIntelligenceCompositeInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getType_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getVehicleProperties_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getGameKeyEventList_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getSpeedBasicDecimal_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_isReadyForExplosion_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getRotationAnimationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_setRotationAnimationInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationInterface : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_isDestroyed_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_isFinish_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getFinalPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_handleFinish_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getGeographicMapCellPositionTracking_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getGeographicMapCellHistoryArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_setGeographicMapCellHistoryArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellHistory : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    pure JV.null


def m_paintThreed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NullVehicleLayer",
    javaName := "org.allbinary.game.layer.NullVehicleLayer",
    super := "Object",
    interfaces := #["VehicleLayerInterface"],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_VEHICLE_LAYER", JV.null)],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("getGroupInterface_0", #[], false, m_getGroupInterface_0), 
        ("setPosition_3", #["int", "int", "int"], false, m_setPosition_3), 
        ("getHeight_0", #[], false, m_getHeight_0), 
        ("getWidth_0", #[], false, m_getWidth_0), 
        ("getHalfHeight_0", #[], false, m_getHalfHeight_0), 
        ("getHalfWidth_0", #[], false, m_getHalfWidth_0), 
        ("getXP_0", #[], false, m_getXP_0), 
        ("getYP_0", #[], false, m_getYP_0), 
        ("getZP_0", #[], false, m_getZP_0), 
        ("getX2_0", #[], false, m_getX2_0), 
        ("getY2_0", #[], false, m_getY2_0), 
        ("getZ2_0", #[], false, m_getZ2_0), 
        ("isVisible_0", #[], false, m_isVisible_0), 
        ("moveDXYZ_3", #["int", "int", "int"], false, m_moveDXYZ_3), 
        ("setVisible_1", #["boolean"], false, m_setVisible_1), 
        ("implmentsTickableInterface_0", #[], false, m_implmentsTickableInterface_0), 
        ("implmentsCollidableInterface_0", #[], false, m_implmentsCollidableInterface_0), 
        ("implmentsGameInputInterface_0", #[], false, m_implmentsGameInputInterface_0), 
        ("implmentsArtificialIntelligenceCompositeInterface_0", #[], false, m_implmentsArtificialIntelligenceCompositeInterface_0), 
        ("getType_0", #[], false, m_getType_0), 
        ("getVehicleProperties_0", #[], false, m_getVehicleProperties_0), 
        ("getGameKeyEventList_0", #[], false, m_getGameKeyEventList_0), 
        ("getSpeedBasicDecimal_0", #[], false, m_getSpeedBasicDecimal_0), 
        ("isReadyForExplosion_0", #[], false, m_isReadyForExplosion_0), 
        ("getRotationAnimationInterface_0", #[], false, m_getRotationAnimationInterface_0), 
        ("setRotationAnimationInterface_1", #["RotationAnimation"], false, m_setRotationAnimationInterface_1), 
        ("isDestroyed_0", #[], false, m_isDestroyed_0), 
        ("isFinish_0", #[], false, m_isFinish_0), 
        ("getFinalPosition_0", #[], false, m_getFinalPosition_0), 
        ("handleFinish_0", #[], false, m_handleFinish_0), 
        ("getGeographicMapCellPositionTracking_0", #[], false, m_getGeographicMapCellPositionTracking_0), 
        ("getGeographicMapCellHistoryArray_0", #[], false, m_getGeographicMapCellHistoryArray_0), 
        ("setGeographicMapCellHistoryArray_1", #["GeographicMapCellHistoryArr"], false, m_setGeographicMapCellHistoryArray_1), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("paintThreed_1", #["Graphics"], false, m_paintThreed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NullVehicleLayer


