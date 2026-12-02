-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.shipping.modules
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicWeightShippingModule

def jfields (this : JV) : JM JV := do
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "name" (JV.str "Basic Shipping (5 to 7 working days)")
    JR.setField this "description" (JV.str "We will soon provide a variety of shipping methods.")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getCost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_order : JV := (JR.arg jargs 0)
    let mut l_basket : JV := (<- JR.call l_order "getBasket_0" #[])
    let mut l_money : JV := (<- JR.new "Money" #[])
    let _ := (<- JR.call l_money "add_1" #[(<- JR.call l_basket "getTotalWeight_0" #[])])
    let _ := (<- JR.call l_money "multiply_1" #[(JV.int 1)])
    let _ := (<- JR.call l_money "add_1" #[(JV.str "3.50")])
    return l_money


def m_getDescription_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "description")


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicWeightShippingModule",
    javaName := "org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModule",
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

end jclass_BasicWeightShippingModule


