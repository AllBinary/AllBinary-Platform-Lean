-- Generated Code Do Not Modify
-- package org.allbinary.logic.java.anyType
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ParamsUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_viewParams_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_params : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne l_params JV.null) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_params))) then break
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.aget l_params l_index) "getName_0" #[])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    else
        return (JV.str "Params Null")
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ParamsUtil",
    javaName := "org.allbinary.logic.java.anyType.ParamsUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("viewParams_1", #["ClassArr"], true, m_viewParams_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ParamsUtil


