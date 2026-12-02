-- Generated Code Do Not Modify
-- package org.allbinary.logic.java.anyType
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MethodUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_viewAll_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_myClass : JV := (JR.arg jargs 0)
    let mut l_lineBreak : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_method : JV := (<- JR.call l_myClass "getMethods_0" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Methods: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_lineBreak])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_method))) then break
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.aget l_method l_index) "getReturnType_0" #[]) "getName_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.aget l_method l_index) "getName_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "(")])
            let _ := (<- JR.callStatic "ParamsUtil" "viewParams_1" #[(<- JR.call (<- JR.aget l_method l_index) "getParameterTypes_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ")")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_lineBreak])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MethodUtil",
    javaName := "org.allbinary.logic.java.anyType.MethodUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("viewAll_2", #["Class", "String"], true, m_viewAll_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MethodUtil


