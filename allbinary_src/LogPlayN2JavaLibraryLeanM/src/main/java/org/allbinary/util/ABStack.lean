-- Generated Code Do Not Modify
-- package org.allbinary.util
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ABStack

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_push_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_item : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "Stack" this "push_1" #[l_item])


def m_pop_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "Stack" this "pop_0" #[])


def m_peek_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "Stack" this "peek_0" #[])


def m_empty_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "Stack" this "empty_0" #[])


def m_search_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_obj : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.callSuper "Stack" this "search_1" #[l_obj]))


def m_removeElement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_obj : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "Stack" this "removeElement_1" #[l_obj])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Stack" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ABStack",
    javaName := "org.allbinary.util.ABStack",
    super := "Stack",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("push_1", #["E"], false, m_push_1), 
        ("pop_0", #[], false, m_pop_0), 
        ("peek_0", #[], false, m_peek_0), 
        ("empty_0", #[], false, m_empty_0), 
        ("search_1", #["Any"], false, m_search_1), 
        ("removeElement_1", #["Any"], false, m_removeElement_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ABStack


