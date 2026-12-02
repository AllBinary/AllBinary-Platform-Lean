-- Generated Code Do Not Modify
-- package org.allbinary.logic.java.anyType.clazz
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ClassUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_viewAll_2_Any_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_lineBreak : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.ne l_anyType JV.null) then
        return (<- JR.callStatic "ClassUtil" "viewAll_2" #[(<- JR.call l_anyType "getClass_0" #[]), l_lineBreak])
    else
        return (JV.str "Object Null")
    pure JV.null


def m_viewAll_2_Class_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_myClass : JV := (JR.arg jargs 0)
    let mut l_lineBreak : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.ne l_myClass JV.null) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let mut l_classes : JV := (<- JR.call l_myClass "getClasses_0" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_lineBreak])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Class: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_myClass "getName_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " uses ")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.alen l_classes)])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " other classes")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_lineBreak])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_lineBreak])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Classes: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_lineBreak])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_classes))) then break
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Class: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.aget l_classes l_index) "getName_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_lineBreak])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "InterfaceUtil" "viewAll_2" #[l_myClass, l_lineBreak])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_lineBreak])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "ConstructorUtil" "viewAll_2" #[l_myClass, l_lineBreak])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_lineBreak])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "MethodUtil" "viewAll_2" #[l_myClass, l_lineBreak])])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    else
        return (JV.str "Class Null")
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ClassUtil",
    javaName := "org.allbinary.logic.java.anyType.clazz.ClassUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("viewAll_2", #["Any", "String"], true, m_viewAll_2_Any_String), 
        ("viewAll_2", #["Class", "String"], true, m_viewAll_2_Class_String), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ClassUtil


