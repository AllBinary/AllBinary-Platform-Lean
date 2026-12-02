-- Generated Code Do Not Modify
-- package org.allbinary.logic.java.array
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_IntArrayUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toString_1_intArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_array))) then break
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.aget l_array l_index)])
            if JR.truth (<- JR.lt l_index (<- JR.alen l_array)) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ", ")])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_toString_1_intArrArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_array))) then break
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "{")])
            if true then
                let mut l_index2 : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index2 (<- JR.alen (<- JR.aget l_array l_index)))) then break
                    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(JR.toI (<- JR.aget (<- JR.aget l_array l_index) l_index2))])
                    if JR.truth (<- JR.lt l_index2 (<- JR.sub (<- JR.alen (<- JR.aget l_array l_index)) (JV.int 1))) then
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ", ")])
                        pure ()
                    l_index2 := (JR.inc l_index2)
                    pure ()
                pure ()
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "}")])
            if JR.truth (<- JR.lt l_index (<- JR.sub (<- JR.alen l_array) (JV.int 1))) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ", \n")])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_toString_1_intArrArrArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_array))) then break
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "{")])
            if true then
                let mut l_index2 : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index2 (<- JR.alen (<- JR.aget l_array l_index)))) then break
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "{")])
                    if true then
                        let mut l_index3 : JV := (JR.asI (JV.int 0))
                        repeat
                            if !(JR.truth (<- JR.lt l_index3 (<- JR.alen (<- JR.aget (<- JR.aget l_array l_index) l_index2)))) then break
                            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(JR.toI (<- JR.aget (<- JR.aget (<- JR.aget l_array l_index) l_index2) l_index3))])
                            if JR.truth (<- JR.lt l_index3 (<- JR.sub (<- JR.alen (<- JR.aget (<- JR.aget l_array l_index) l_index2)) (JV.int 1))) then
                                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ", ")])
                                pure ()
                            l_index3 := (JR.inc l_index3)
                            pure ()
                        pure ()
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "}")])
                    if JR.truth (<- JR.lt l_index2 (<- JR.sub (<- JR.alen (<- JR.aget l_array l_index)) (JV.int 1))) then
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ", ")])
                        pure ()
                    l_index2 := (JR.inc l_index2)
                    pure ()
                pure ()
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "}")])
            if JR.truth (<- JR.lt l_index (<- JR.sub (<- JR.alen l_array) (JV.int 1))) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ", \n")])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "IntArrayUtil",
    javaName := "org.allbinary.logic.java.array.IntArrayUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("toString_1", #["intArr"], true, m_toString_1_intArr), 
        ("toString_1", #["intArrArr"], true, m_toString_1_intArrArr), 
        ("toString_1", #["intArrArrArr"], true, m_toString_1_intArrArrArr), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_IntArrayUtil


