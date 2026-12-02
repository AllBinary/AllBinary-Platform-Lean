-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.contraints.size
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TwoDimensionalConstraint

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "heightSizeConstraintInterface")


def m_getWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "widthSizeConstraintInterface")


def m_setHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_heightSizeConstraintInterface : JV := (JR.arg jargs 0)
    JR.setField this "heightSizeConstraintInterface" l_heightSizeConstraintInterface
    pure JV.null


def m_setWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_widthSizeConstraintInterface : JV := (JR.arg jargs 0)
    JR.setField this "widthSizeConstraintInterface" l_widthSizeConstraintInterface
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TwoDimensionalConstraint",
    javaName := "org.allbinary.logic.control.contraints.size.TwoDimensionalConstraint",
    super := "Object",
    interfaces := #["TwoDimensionalConstraintInterface"],
    isInterface := false,
    fields := #[("widthSizeConstraintInterface", JV.null), ("heightSizeConstraintInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getHeight_0", #[], false, m_getHeight_0), 
        ("getWidth_0", #[], false, m_getWidth_0), 
        ("setHeight_1", #["SizeConstraintInterface"], false, m_setHeight_1), 
        ("setWidth_1", #["SizeConstraintInterface"], false, m_setWidth_1), 
        ("jinit_1", #["Node"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TwoDimensionalConstraint


