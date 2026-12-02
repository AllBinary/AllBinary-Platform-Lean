-- Generated Code Do Not Modify
-- package org.allbinary.logic.java.anyType
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ConstructorUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_viewAll_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_myClass : JV := (JR.arg jargs 0)
    let mut l_lineBreak : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_constructor : JV := (<- JR.call l_myClass "getConstructors_0" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Constructors: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_lineBreak])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_constructor))) then break
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "ConstructorUtil" "view_2" #[(<- JR.aget l_constructor l_index), l_lineBreak])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_view_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_constructor : JV := (JR.arg jargs 0)
    let mut l_lineBreak : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.ne l_constructor JV.null) then
        let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_constructor "getName_0" #[])])
        let mut l_classes : JV := (<- JR.call l_constructor "getParameterTypes_0" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_classes))) then break
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "SPACE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.aget l_classes l_index) "getName_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "COLON")])
                let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_index])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_lineBreak])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    else
        return (JV.str "Constructor Null")
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ConstructorUtil",
    javaName := "org.allbinary.logic.java.anyType.ConstructorUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("viewAll_2", #["Class", "String"], true, m_viewAll_2), 
        ("view_2", #["Constructor", "String"], true, m_view_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ConstructorUtil


