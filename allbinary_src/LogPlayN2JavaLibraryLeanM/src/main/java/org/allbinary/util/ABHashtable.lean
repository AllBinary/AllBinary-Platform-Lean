-- Generated Code Do Not Modify
-- package org.allbinary.util
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ABHashtable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_size_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.callSuper "Hashtable" this "size_0" #[]))


def m_isEmpty_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "Hashtable" this "isEmpty_0" #[])


def m_elements_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "Hashtable" this "elements_0" #[])


def m_contains_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "Hashtable" this "contains_1" #[l_value])


def m_containsValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "Hashtable" this "containsValue_1" #[l_value])


def m_containsKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "Hashtable" this "containsKey_1" #[l_key])


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "Hashtable" this "get_1" #[l_key])


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "Hashtable" this "clear_0" #[])
    pure JV.null


def m_clone_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "Hashtable" this "clone_0" #[])


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "Hashtable" this "toString_0" #[])


def m_equals_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_obj : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "Hashtable" this "equals_1" #[l_obj])


def m_hashCode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.callSuper "Hashtable" this "hashCode_0" #[]))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Hashtable" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ABHashtable",
    javaName := "org.allbinary.util.ABHashtable",
    super := "Hashtable",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("size_0", #[], false, m_size_0), 
        ("isEmpty_0", #[], false, m_isEmpty_0), 
        ("elements_0", #[], false, m_elements_0), 
        ("contains_1", #["Any"], false, m_contains_1), 
        ("containsValue_1", #["Any"], false, m_containsValue_1), 
        ("containsKey_1", #["Any"], false, m_containsKey_1), 
        ("get_1", #["Any"], false, m_get_1), 
        ("clear_0", #[], false, m_clear_0), 
        ("clone_0", #[], false, m_clone_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("equals_1", #["Any"], false, m_equals_1), 
        ("hashCode_0", #[], false, m_hashCode_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ABHashtable


