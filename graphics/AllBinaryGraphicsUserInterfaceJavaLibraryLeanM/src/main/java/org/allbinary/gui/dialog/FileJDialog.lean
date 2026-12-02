-- Generated Code Do Not Modify
-- package org.allbinary.gui.dialog
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileJDialog

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addFinishedListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_finishedListenerInterface : JV := (JR.arg jargs 0)
    JR.setField this "finishedListenerInterface" l_finishedListenerInterface
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "jFileChooser1" (<- JR.new "JFileChooser" #[])
    let _ := (<- JR.callInherited this "FileJDialog" "setDefaultCloseOperation_1" #[(<- JR.getStatic "WindowConstants" "DISPOSE_ON_CLOSE")])
    let _ := (<- JR.call (<- JR.getField this "jFileChooser1") "addActionListener_1" #[(<- JR.newWith "FileJDialog_jAnon1" this #[] #[])])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[(<- JR.callInherited this "FileJDialog" "getContentPane_0" #[])])
    let _ := (<- JR.call (<- JR.callInherited this "FileJDialog" "getContentPane_0" #[]) "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "TRAILING"), (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addContainerGap_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "add_4" #[(<- JR.getField this "jFileChooser1"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE")]) "addContainerGap_0" #[])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "add_4" #[(<- JR.getField this "jFileChooser1"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE"), (JV.int 357), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE")]) "addContainerGap_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.callInherited this "FileJDialog" "pack_0" #[])
    pure JV.null


def m_jFileChooser1ActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Starting Action Command: ") (<- JR.call l_evt "getActionCommand_0" #[])), this, (JV.str "ActionPerformed")])
    let mut l_files : JV := (<- JR.call (<- JR.call this "getJFileChooser1_0" #[]) "getSelectedFiles_0" #[])
    if JR.truth (<- JR.eq (<- JR.call l_evt "getActionCommand_0" #[]) (<- JR.getField (<- JR.call this "getJFileChooser1_0" #[]) "CANCEL_SELECTION")) then
        let _ := (<- JR.callInherited this "FileJDialog" "setVisible_1" #[(JV.bool false)])
        pure ()
    if JR.truth (<- JR.eq (<- JR.call l_evt "getActionCommand_0" #[]) (<- JR.getField (<- JR.call this "getJFileChooser1_0" #[]) "APPROVE_SELECTION")) then
        if JR.truth (<- JR.cand (<- JR.ne l_files JV.null) (do pure (<- JR.gt (<- JR.alen l_files) (JV.int 0)))) then
            let _ := (<- JR.call (<- JR.getField this "finishedListenerInterface") "onFiles_1" #[l_files])
            pure ()
        pure ()
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "EventQueue" "invokeLater_1" #[(<- JR.newWith "FileJDialog_jAnon2" JV.null #[] #[])])
    pure JV.null


def m_getJFileChooser1_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "jFileChooser1")


def m_setJFileChooser1_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jFileChooser1 : JV := (JR.arg jargs 0)
    JR.setField this "jFileChooser1" l_jFileChooser1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JDialog" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    let _ := (<- JR.call (<- JR.call this "getJFileChooser1_0" #[]) "setMultiSelectionEnabled_1" #[(JV.bool true)])
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parent : JV := (JR.arg jargs 0)
    let mut l_modal : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "JDialog" this #[l_parent, l_modal]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    let _ := (<- JR.call (<- JR.call this "getJFileChooser1_0" #[]) "setMultiSelectionEnabled_1" #[(JV.bool true)])
    pure this

initialize JR.registerClass {
    name := "FileJDialog",
    javaName := "org.allbinary.gui.dialog.FileJDialog",
    super := "JDialog",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("finishedListenerInterface", JV.null), ("jFileChooser1", JV.null)],
    statics := #[],
    methods := #[
        ("addFinishedListener_1", #["FileJDialogListenerInterface"], false, m_addFinishedListener_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("jFileChooser1ActionPerformed_1", #["ActionEvent"], false, m_jFileChooser1ActionPerformed_1), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("getJFileChooser1_0", #[], false, m_getJFileChooser1_0), 
        ("setJFileChooser1_1", #["JFileChooser"], false, m_setJFileChooser1_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_2", #["Frame", "boolean"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileJDialog


namespace jclass_FileJDialog_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "jFileChooser1ActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FileJDialog_jAnon1",
    javaName := "org.allbinary.gui.dialog.FileJDialog$1",
    super := "ActionListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("actionPerformed_1", #["ActionEvent"], false, m_actionPerformed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileJDialog_jAnon1


namespace jclass_FileJDialog_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.new "FileJDialog" #[(<- JR.new "JFrame" #[]), (JV.bool true)]) "setVisible_1" #[(JV.bool true)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ARunnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FileJDialog_jAnon2",
    javaName := "org.allbinary.gui.dialog.FileJDialog$2",
    super := "ARunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileJDialog_jAnon2


