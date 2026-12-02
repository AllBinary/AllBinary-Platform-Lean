-- Generated Code Do Not Modify
-- package org.allbinary.business.advertisement.area
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvertisementAreaConstraints

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setDisplayInBrowserContraints_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_displayInBrowserContraintsInterface : JV := (JR.arg jargs 0)
    JR.setField this "displayInBrowserContraintsInterface" l_displayInBrowserContraintsInterface
    pure JV.null


def m_getTwoDimensionContraints_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_twoDimensionConstraintsInterface : JV := (JR.arg jargs 0)
    JR.setField this "twoDimensionConstraintsInterface" l_twoDimensionConstraintsInterface
    pure JV.null


def m_getDisplayInBrowserContraints_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "displayInBrowserContraintsInterface")


def m_getTwoDimensionContraints_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "twoDimensionConstraintsInterface")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_node : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "AdvertisementAreaData" "getInstance_0" #[]) "NAME"), (<- JR.call l_document "getChildNodes_0" #[])])
    JR.setField this "displayInBrowserContraintsInterface" (<- JR.new "DisplayInBrowserContraints" #[l_node])
    JR.setField this "twoDimensionConstraintsInterface" (<- JR.new "TwoDimensionalConstraint" #[l_node])
    pure this

initialize JR.registerClass {
    name := "AdvertisementAreaConstraints",
    javaName := "org.allbinary.business.advertisement.area.AdvertisementAreaConstraints",
    super := "Object",
    interfaces := #["AdvertisementAreaConstraintsInterface"],
    isInterface := false,
    fields := #[("displayInBrowserContraintsInterface", JV.null), ("twoDimensionConstraintsInterface", JV.null)],
    statics := #[],
    methods := #[
        ("setDisplayInBrowserContraints_1", #["DisplayInBrowserContraintsInterface"], false, m_setDisplayInBrowserContraints_1), 
        ("getTwoDimensionContraints_1", #["TwoDimensionalConstraintInterface"], false, m_getTwoDimensionContraints_1), 
        ("getDisplayInBrowserContraints_0", #[], false, m_getDisplayInBrowserContraints_0), 
        ("getTwoDimensionContraints_0", #[], false, m_getTwoDimensionContraints_0), 
        ("jinit_1", #["Document"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvertisementAreaConstraints


