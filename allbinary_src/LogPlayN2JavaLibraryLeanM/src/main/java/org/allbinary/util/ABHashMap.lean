-- Generated Code Do Not Modify
-- package org.allbinary.util
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ABHashMap

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_size_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.callSuper "HashMap" this "size_0" #[]))


def m_isEmpty_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "HashMap" this "isEmpty_0" #[])


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "HashMap" this "get_1" #[l_key])


def m_containsKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "HashMap" this "containsKey_1" #[l_key])


def m_put_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    return (<- JR.callSuper "HashMap" this "put_2" #[l_key, l_value])


def m_putAll_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_map : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "HashMap" this "putAll_1" #[l_map])
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "HashMap" this "remove_1" #[l_key])


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "HashMap" this "clear_0" #[])
    pure JV.null


def m_containsValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "HashMap" this "containsValue_1" #[l_value])


def m_keySet_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "HashMap" this "keySet_0" #[])


def m_entrySet_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "HashMap" this "entrySet_0" #[])


def m_getOrDefault_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_defaultValue : JV := (JR.arg jargs 1)
    return (<- JR.callSuper "HashMap" this "getOrDefault_2" #[l_key, l_defaultValue])


def m_putIfAbsent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    return (<- JR.callSuper "HashMap" this "putIfAbsent_2" #[l_key, l_value])


def m_clone_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "HashMap" this "clone_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "HashMap" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ABHashMap",
    javaName := "org.allbinary.util.ABHashMap",
    super := "HashMap",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("size_0", #[], false, m_size_0), 
        ("isEmpty_0", #[], false, m_isEmpty_0), 
        ("get_1", #["Any"], false, m_get_1), 
        ("containsKey_1", #["Any"], false, m_containsKey_1), 
        ("put_2", #["K", "V"], false, m_put_2), 
        ("putAll_1", #["Map"], false, m_putAll_1), 
        ("remove_1", #["Any"], false, m_remove_1), 
        ("clear_0", #[], false, m_clear_0), 
        ("containsValue_1", #["Any"], false, m_containsValue_1), 
        ("keySet_0", #[], false, m_keySet_0), 
        ("entrySet_0", #[], false, m_entrySet_0), 
        ("getOrDefault_2", #["Any", "V"], false, m_getOrDefault_2), 
        ("putIfAbsent_2", #["K", "V"], false, m_putIfAbsent_2), 
        ("clone_0", #[], false, m_clone_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ABHashMap


