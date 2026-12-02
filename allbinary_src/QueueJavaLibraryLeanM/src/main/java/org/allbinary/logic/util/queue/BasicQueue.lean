-- Generated Code Do Not Modify
-- package org.allbinary.logic.util.queue
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicQueue

def jfields (this : JV) : JM JV := do
    JR.setField this "queueVector" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_offer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "queueVector") "add_1" #[l_anyType])
    return (JV.bool true)


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "queueVector") "remove_1" #[l_anyType])
    pure JV.null


def m_removeLast_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (<- JR.call (<- JR.getField this "queueVector") "get_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "queueVector") "size_0" #[]) (JV.int 1))])
    let _ := (<- JR.call (<- JR.getField this "queueVector") "remove_1" #[l_anyType])
    return l_anyType


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicQueue",
    javaName := "org.allbinary.logic.util.queue.BasicQueue",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("queueVector", JV.null)],
    statics := #[],
    methods := #[
        ("offer_1", #["Any"], false, m_offer_1), 
        ("remove_1", #["Any"], false, m_remove_1), 
        ("removeLast_0", #[], false, m_removeLast_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicQueue


