-- Generated Code Do Not Modify
-- package org.allbinary.data.tables
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TableDataFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "INTEGER_MAX_VALUE_STRING" (<- JR.callStatic "Integer" "toString_1" #[(<- JR.getStatic "Integer" "MAX_VALUE")])
    JR.setField this "ZERO_STRING" (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TableDataFactory" "instance" (<- JR.new "TableDataFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TableDataFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TableDataFactory",
    javaName := "org.allbinary.data.tables.TableDataFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("INTEGER_MAX_VALUE_STRING", JV.null), ("ZERO_STRING", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TableDataFactory


