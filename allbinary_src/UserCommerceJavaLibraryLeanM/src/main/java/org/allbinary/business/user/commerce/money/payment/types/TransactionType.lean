-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.types
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransactionType

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isEqual_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transactionType : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.call (<- JR.call this "toString_0" #[]) "compareTo_1" #[(<- JR.call l_transactionType "toString_0" #[])]) (JV.int 0)) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    pure this

initialize JR.registerClass {
    name := "TransactionType",
    javaName := "org.allbinary.business.user.commerce.money.payment.types.TransactionType",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null)],
    statics := #[],
    methods := #[
        ("isEqual_1", #["TransactionType"], false, m_isEqual_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransactionType


