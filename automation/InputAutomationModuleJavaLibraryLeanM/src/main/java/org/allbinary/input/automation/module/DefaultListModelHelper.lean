-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DefaultListModelHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initDefaultModelList_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "defaultListModel" (<- JR.new "DefaultListModel" #[])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "vector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_moduleName : JV := (<- JR.call (<- JR.getField this "vector") "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "defaultListModel") "addElement_1" #[l_moduleName])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_getListModel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "defaultListModel")


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_string : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "vector") "add_1" #[l_string])
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_string : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "vector") "remove_1" #[l_string])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "vector" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "defaultListModel" (<- JR.new "DefaultListModel" #[])
    pure this

initialize JR.registerClass {
    name := "DefaultListModelHelper",
    javaName := "org.allbinary.input.automation.module.DefaultListModelHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("defaultListModel", JV.null), ("vector", JV.null)],
    statics := #[],
    methods := #[
        ("initDefaultModelList_0", #[], false, m_initDefaultModelList_0), 
        ("getListModel_0", #[], false, m_getListModel_0), 
        ("add_1", #["String"], false, m_add_1), 
        ("remove_1", #["String"], false, m_remove_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DefaultListModelHelper


