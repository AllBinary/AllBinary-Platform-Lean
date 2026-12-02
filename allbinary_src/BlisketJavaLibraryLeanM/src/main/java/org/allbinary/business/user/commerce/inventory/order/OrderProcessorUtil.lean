-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.order
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OrderProcessorUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "ORDER_PROCESSED" (JV.str "Order Processed")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OrderProcessorUtil" "instance" (<- JR.new "OrderProcessorUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OrderProcessorUtil" "instance")


def m_process_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_order : JV := (JR.arg jargs 1)
    let mut l_orderItems : JV := (<- JR.new "OrderItemsEntity" #[])
    let mut l_orderHistory : JV := (<- JR.new "OrderHistoryEntity" #[])
    let _ := (<- JR.call l_order "setId_1" #[(<- JR.call (<- JR.new "OrderIdGenerator" #[]) "getNext_0" #[])])
    let _ := (<- JR.call l_orderItems "insert_2" #[l_userName, l_order])
    let _ := (<- JR.call l_orderHistory "insert_2" #[l_userName, l_order])
    return (<- JR.getField this "ORDER_PROCESSED")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OrderProcessorUtil",
    javaName := "org.allbinary.business.user.commerce.inventory.order.OrderProcessorUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("ORDER_PROCESSED", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_2", #["String", "Order"], false, m_process_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OrderProcessorUtil


