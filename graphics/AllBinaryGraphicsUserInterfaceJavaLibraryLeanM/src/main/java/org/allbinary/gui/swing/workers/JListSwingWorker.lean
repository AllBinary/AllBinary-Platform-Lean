-- Generated Code Do Not Modify
-- package org.allbinary.gui.swing.workers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_JListSwingWorker

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_doInBackground_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_done_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.call this "getJList_0" #[]) "setModel_1" #[(<- JR.call this "getListModel_0" #[])])
    pure JV.null


def m_getJList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "jList")


def m_setJList_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jList : JV := (JR.arg jargs 0)
    JR.setField this "jList" l_jList
    pure JV.null


def m_getListModel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "listModel")


def m_setListModel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_listModel : JV := (JR.arg jargs 0)
    JR.setField this "listModel" l_listModel
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jList : JV := (JR.arg jargs 0)
    let mut l_listModel : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "SwingWorker" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setJList_1" #[l_jList])
    let _ := (<- JR.call this "setListModel_1" #[l_listModel])
    pure this

initialize JR.registerClass {
    name := "JListSwingWorker",
    javaName := "org.allbinary.gui.swing.workers.JListSwingWorker",
    super := "SwingWorker",
    interfaces := #[],
    isInterface := false,
    fields := #[("jList", JV.null), ("listModel", JV.null)],
    statics := #[],
    methods := #[
        ("doInBackground_0", #[], false, m_doInBackground_0), 
        ("done_0", #[], false, m_done_0), 
        ("getJList_0", #[], false, m_getJList_0), 
        ("setJList_1", #["JList"], false, m_setJList_1), 
        ("getListModel_0", #[], false, m_getListModel_0), 
        ("setListModel_1", #["ListModel"], false, m_setListModel_1), 
        ("jinit_2", #["JList", "ListModel"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_JListSwingWorker


