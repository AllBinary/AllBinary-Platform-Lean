-- Generated Code Do Not Modify
-- package org.allbinary.logic.java.number
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LongUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_fillIn_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_end : JV := (JR.arg jargs 0)
    let mut l_frameStringBuffer : JV := (<- JR.new "StringMaker" #[])
    if JR.truth (<- JR.lt (<- JR.call l_frameStringBuffer "length_0" #[]) (<- JR.getStatic "LongData" "MAX_LONG_LENGTH")) then
        let mut l_commonPhoneStrings : JV := (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.sub (<- JR.getStatic "LongData" "MAX_LONG_LENGTH") (<- JR.call l_frameStringBuffer "length_0" #[])))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let _ := (<- JR.call l_frameStringBuffer "append_1" #[(<- JR.getField l_commonPhoneStrings "ZERO")])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.call l_frameStringBuffer "append_1" #[l_end])
    return (<- JR.call l_frameStringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LongUtil",
    javaName := "org.allbinary.logic.java.number.LongUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("fillIn_1", #["String"], true, m_fillIn_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LongUtil


