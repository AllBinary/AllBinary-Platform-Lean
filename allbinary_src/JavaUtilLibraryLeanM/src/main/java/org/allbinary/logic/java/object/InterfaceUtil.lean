-- Generated Code Do Not Modify
-- package org.allbinary.logic.java.anyType
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InterfaceUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_viewAll_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_myClass : JV := (JR.arg jargs 0)
    let mut l_lineBreak : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_interfaces : JV := (<- JR.call l_myClass "getInterfaces_0" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_lineBreak])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Interfaces: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_lineBreak])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_interfaces))) then break
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Interface: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.aget l_interfaces l_index) "getName_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_lineBreak])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_getClass_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_interfaceName : JV := (JR.arg jargs 0)
    let mut l_interfaces : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne l_interfaceName JV.null) (do pure (<- JR.ne l_interfaces JV.null))) (do pure (<- JR.gt (<- JR.alen l_interfaces) (JV.int 0)))) then
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_interfaces))) then break
                if JR.truth (<- JR.ge (<- JR.call (<- JR.call (<- JR.aget l_interfaces l_index) "getName_0" #[]) "indexOf_1" #[l_interfaceName]) (JV.int 0)) then
                    return (<- JR.aget l_interfaces l_index)
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    return JV.null


def m_isImplemented_2_Class_Any (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_clazz : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    let mut l_classes : JV := (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getInterfaces_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_classes))) then break
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_clazz "getName_0" #[]) "compareTo_1" #[(<- JR.call (<- JR.aget l_classes l_index) "getName_0" #[])]) (JV.int 0)) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def m_isImplemented_2_String_Any (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_className : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    let mut l_classes : JV := (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getInterfaces_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_classes))) then break
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.aget l_classes l_index) "getName_0" #[]) "indexOf_1" #[l_className]) (JV.int 0)) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def m_isImplementedView_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_clazz : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_classes : JV := (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getInterfaces_0" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "isImplementedView: \n")])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_classes))) then break
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_clazz "getName_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " should be = ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.aget l_classes l_index) "getName_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.aget l_classes l_index) "getName_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InterfaceUtil",
    javaName := "org.allbinary.logic.java.anyType.InterfaceUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("viewAll_2", #["Class", "String"], true, m_viewAll_2), 
        ("getClass_2", #["String", "ClassArr"], true, m_getClass_2), 
        ("isImplemented_2", #["Class", "Any"], true, m_isImplemented_2_Class_Any), 
        ("isImplemented_2", #["String", "Any"], true, m_isImplemented_2_String_Any), 
        ("isImplementedView_2", #["Class", "Any"], true, m_isImplementedView_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InterfaceUtil


