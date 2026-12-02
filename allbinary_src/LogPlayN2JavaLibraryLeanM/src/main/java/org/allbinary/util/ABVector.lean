-- Generated Code Do Not Modify
-- package org.allbinary.util
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ABVector

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_ensureCapacity_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_minCapacity : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.callSuper "Vector" this "ensureCapacity_1" #[l_minCapacity])
    pure JV.null


def m_capacity_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.callSuper "Vector" this "capacity_0" #[]))


def m_size_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.callSuper "Vector" this "size_0" #[]))


def m_isEmpty_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "Vector" this "isEmpty_0" #[])


def m_contains_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_obj : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "Vector" this "contains_1" #[l_obj])


def m_indexOf_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_obj : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.callSuper "Vector" this "indexOf_1" #[l_obj]))


def m_lastIndexOf_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_obj : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.callSuper "Vector" this "lastIndexOf_1" #[l_obj]))


def m_elementAt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.callSuper "Vector" this "elementAt_1" #[l_index])


def m_firstElement_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "Vector" this "firstElement_0" #[])


def m_lastElement_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "Vector" this "lastElement_0" #[])


def m_setElementAt_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_obj : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.callSuper "Vector" this "setElementAt_2" #[l_obj, l_index])
    pure JV.null


def m_removeElementAt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.callSuper "Vector" this "removeElementAt_1" #[l_index])
    pure JV.null


def m_addElement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_obj : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "Vector" this "addElement_1" #[l_obj])
    pure JV.null


def m_insertElementAt_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_obj : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.callSuper "Vector" this "insertElementAt_2" #[l_obj, l_index])
    pure JV.null


def m_removeElement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_obj : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "Vector" this "removeElement_1" #[l_obj])


def m_removeAllElements_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "Vector" this "removeAllElements_0" #[])
    pure JV.null


def m_clone_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "Vector" this "clone_0" #[])


def m_toArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "Vector" this "toArray_0" #[])


def m_set_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_element : JV := (JR.arg jargs 1)
    return (<- JR.callSuper "Vector" this "set_2" #[l_index, l_element])


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_element : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "Vector" this "add_1" #[l_element])


def m_remove_1_Any (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_obj : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "Vector" this "remove_1" #[l_obj])


def m_add_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_element : JV := (JR.arg jargs 1)
    let _ := (<- JR.callSuper "Vector" this "add_2" #[l_index, l_element])
    pure JV.null


def m_remove_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.callSuper "Vector" this "remove_1" #[l_index])


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "Vector" this "clear_0" #[])
    pure JV.null


def m_equals_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_obj : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "Vector" this "equals_1" #[l_obj])


def m_hashCode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.callSuper "Vector" this "hashCode_0" #[]))


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "Vector" this "toString_0" #[])


def m_removeRange_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromIndex : JV := (JR.asI (JR.arg jargs 0))
    let mut l_toIndex : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.callSuper "Vector" this "removeRange_2" #[l_fromIndex, l_toIndex])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Vector" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ABVector",
    javaName := "org.allbinary.util.ABVector",
    super := "Vector",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("ensureCapacity_1", #["int"], false, m_ensureCapacity_1), 
        ("capacity_0", #[], false, m_capacity_0), 
        ("size_0", #[], false, m_size_0), 
        ("isEmpty_0", #[], false, m_isEmpty_0), 
        ("contains_1", #["Any"], false, m_contains_1), 
        ("indexOf_1", #["Any"], false, m_indexOf_1), 
        ("lastIndexOf_1", #["Any"], false, m_lastIndexOf_1), 
        ("elementAt_1", #["int"], false, m_elementAt_1), 
        ("firstElement_0", #[], false, m_firstElement_0), 
        ("lastElement_0", #[], false, m_lastElement_0), 
        ("setElementAt_2", #["E", "int"], false, m_setElementAt_2), 
        ("removeElementAt_1", #["int"], false, m_removeElementAt_1), 
        ("addElement_1", #["E"], false, m_addElement_1), 
        ("insertElementAt_2", #["E", "int"], false, m_insertElementAt_2), 
        ("removeElement_1", #["Any"], false, m_removeElement_1), 
        ("removeAllElements_0", #[], false, m_removeAllElements_0), 
        ("clone_0", #[], false, m_clone_0), 
        ("toArray_0", #[], false, m_toArray_0), 
        ("set_2", #["int", "E"], false, m_set_2), 
        ("add_1", #["E"], false, m_add_1), 
        ("remove_1", #["Any"], false, m_remove_1_Any), 
        ("add_2", #["int", "E"], false, m_add_2), 
        ("remove_1", #["int"], false, m_remove_1_int), 
        ("clear_0", #[], false, m_clear_0), 
        ("equals_1", #["Any"], false, m_equals_1), 
        ("hashCode_0", #[], false, m_hashCode_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("removeRange_2", #["int", "int"], false, m_removeRange_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ABVector


