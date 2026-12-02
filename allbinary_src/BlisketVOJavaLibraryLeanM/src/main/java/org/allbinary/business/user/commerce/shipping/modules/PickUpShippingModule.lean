-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.shipping.modules
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PickUpShippingModule

def jfields (this : JV) : JM JV := do
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "name" (JV.str "No Shipping (For Pickup Orders Only)")
    JR.setField this "description" (JV.str "This shipping method is for pickup orders only.")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getCost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_order : JV := (JR.arg jargs 0)
    return (<- JR.new "Money" #[])


def m_getDescription_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "description")


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PickUpShippingModule",
    javaName := "org.allbinary.business.user.commerce.shipping.modules.PickUpShippingModule",
    super := "Object",
    interfaces := #["ShippingInterface"],
    isInterface := false,
    fields := #[("commonStrings", JV.null), ("name", JV.null), ("description", JV.null)],
    statics := #[],
    methods := #[
        ("getCost_1", #["OrderInterface"], false, m_getCost_1), 
        ("getDescription_0", #[], false, m_getDescription_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PickUpShippingModule


