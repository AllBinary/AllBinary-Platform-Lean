-- Generated Code Do Not Modify
-- package org.allbinary.gui.dialog
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicTextJDialog

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setText_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_text : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "textJLabel") "setText_1" #[l_text])
    pure JV.null


def m_addCloseListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_closeListenerInterface : JV := (JR.arg jargs 0)
    JR.setField this "closeListenerInterface" l_closeListenerInterface
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "jButton1" (<- JR.new "JButton" #[])
    JR.setField this "textJLabel" (<- JR.new "JLabel" #[])
    let _ := (<- JR.callInherited this "BasicTextJDialog" "setDefaultCloseOperation_1" #[(<- JR.getStatic "WindowConstants" "DISPOSE_ON_CLOSE")])
    let _ := (<- JR.call (<- JR.getField this "jButton1") "setText_1" #[(JV.str "OK")])
    let _ := (<- JR.call (<- JR.getField this "jButton1") "addActionListener_1" #[(<- JR.newWith "BasicTextJDialog_jAnon1" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "textJLabel") "setText_1" #[(JV.str "No Text Set")])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[(<- JR.callInherited this "BasicTextJDialog" "getContentPane_0" #[])])
    let _ := (<- JR.call (<- JR.callInherited this "BasicTextJDialog" "getContentPane_0" #[]) "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 80), (JV.int 80), (JV.int 80)]) "addComponent_1" #[(<- JR.getField this "jButton1")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addComponent_4" #[(<- JR.getField this "textJLabel"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 184), (<- JR.getStatic "Short" "MAX_VALUE")])])]) "addContainerGap_0" #[])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 20), (JV.int 20), (JV.int 20)]) "addComponent_4" #[(<- JR.getField this "textJLabel"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 20), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addGap_3" #[(JV.int 30), (JV.int 30), (JV.int 30)]) "addComponent_1" #[(<- JR.getField this "jButton1")])])])
    let _ := (<- JR.callInherited this "BasicTextJDialog" "pack_0" #[])
    pure JV.null


def m_jButton1ActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.callInherited this "BasicTextJDialog" "setVisible_1" #[(JV.bool false)])
    if JR.truth (<- JR.ne (<- JR.getField this "closeListenerInterface") JV.null) then
        let _ := (<- JR.call (<- JR.getField this "closeListenerInterface") "onClose_0" #[])
        pure ()
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "EventQueue" "invokeLater_1" #[(<- JR.newWith "BasicTextJDialog_jAnon2" JV.null #[] #[])])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parent : JV := (JR.arg jargs 0)
    let mut l_modal : JV := (JR.arg jargs 1)
    let mut l_text : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "JDialog" this #[l_parent, l_modal]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    let _ := (<- JR.call this "setText_1" #[l_text])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_text : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "JDialog" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    let _ := (<- JR.call (<- JR.getField this "textJLabel") "setText_1" #[l_text])
    pure this

initialize JR.registerClass {
    name := "BasicTextJDialog",
    javaName := "org.allbinary.gui.dialog.BasicTextJDialog",
    super := "JDialog",
    interfaces := #[],
    isInterface := false,
    fields := #[("closeListenerInterface", JV.null), ("jButton1", JV.null), ("textJLabel", JV.null)],
    statics := #[],
    methods := #[
        ("setText_1", #["String"], false, m_setText_1), 
        ("addCloseListener_1", #["CloseJDialogListenerInterface"], false, m_addCloseListener_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("jButton1ActionPerformed_1", #["ActionEvent"], false, m_jButton1ActionPerformed_1), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_3", #["Frame", "boolean", "String"], false, jinit_3), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicTextJDialog


namespace jclass_BasicTextJDialog_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "jButton1ActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicTextJDialog_jAnon1",
    javaName := "org.allbinary.gui.dialog.BasicTextJDialog$1",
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

end jclass_BasicTextJDialog_jAnon1


namespace jclass_BasicTextJDialog_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.new "BasicTextJDialog" #[(<- JR.new "JFrame" #[]), (JV.bool true), (JV.str "Test")]) "setVisible_1" #[(JV.bool true)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ARunnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicTextJDialog_jAnon2",
    javaName := "org.allbinary.gui.dialog.BasicTextJDialog$2",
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

end jclass_BasicTextJDialog_jAnon2


