-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.dialog
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RotateJDialog

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "hashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "angleIncrementJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "jLabel1" (<- JR.new "JLabel" #[])
    JR.setField this "totalRotationJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "jLabel2" (<- JR.new "JLabel" #[])
    JR.setField this "jPanel1" (<- JR.new "JPanel" #[])
    JR.setField this "jButton1" (<- JR.new "JButton" #[])
    let _ := (<- JR.callInherited this "RotateJDialog" "setDefaultCloseOperation_1" #[(<- JR.getStatic "WindowConstants" "DISPOSE_ON_CLOSE")])
    let _ := (<- JR.call (<- JR.getField this "angleIncrementJTextField") "setText_1" #[(JV.str "36")])
    let _ := (<- JR.call (<- JR.getField this "jLabel1") "setText_1" #[(JV.str "Angle Increment:")])
    let _ := (<- JR.call (<- JR.getField this "totalRotationJTextField") "setText_1" #[(JV.str "360")])
    let _ := (<- JR.call (<- JR.getField this "jLabel2") "setText_1" #[(JV.str "Total Angular Rotation:")])
    let _ := (<- JR.call (<- JR.getField this "jButton1") "setText_1" #[(JV.str "OK")])
    let _ := (<- JR.call (<- JR.getField this "jButton1") "addActionListener_1" #[(<- JR.newWith "RotateJDialog_jAnon1" this #[] #[])])
    let mut l_jPanel1Layout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "jPanel1")])
    let _ := (<- JR.call (<- JR.getField this "jPanel1") "setLayout_1" #[l_jPanel1Layout])
    let _ := (<- JR.call l_jPanel1Layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 62), (JV.int 62), (JV.int 62)]) "addComponent_1" #[(<- JR.getField this "jButton1")]) "addContainerGap_2" #[(JV.int 62), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_jPanel1Layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_1" #[(<- JR.getField this "jButton1")])])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[(<- JR.callInherited this "RotateJDialog" "getContentPane_0" #[])])
    let _ := (<- JR.call (<- JR.callInherited this "RotateJDialog" "getContentPane_0" #[]) "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING")]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addComponent_1" #[(<- JR.getField this "jLabel2")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "UNRELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_5" #[(<- JR.getField this "totalRotationJTextField"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 31), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_5" #[(<- JR.getField this "angleIncrementJTextField"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 31), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addContainerGap_0" #[])]) "addComponent_5" #[(<- JR.getField this "jPanel1"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_4" #[(<- JR.getField this "angleIncrementJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "jLabel1")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_4" #[(<- JR.getField this "totalRotationJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "jLabel2")])]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (JV.int 16), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "jPanel1"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addContainerGap_0" #[])])])
    let _ := (<- JR.callInherited this "RotateJDialog" "pack_0" #[])
    pure JV.null


def m_jButton1ActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "hashMap") "put_2" #[(<- JR.callStatic "Integer" "valueOf_1" #[(JV.int 0)]), (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.getField this "angleIncrementJTextField") "getText_0" #[])])])
        let _ := (<- JR.call (<- JR.getField this "hashMap") "put_2" #[(<- JR.callStatic "Integer" "valueOf_1" #[(JV.int 1)]), (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.getField this "totalRotationJTextField") "getText_0" #[])])])
        let _ := (<- JR.call ((<- JR.callInherited this "RotateJDialog" "getParent_0" #[])) "onHashMap_1" #[(<- JR.getField this "hashMap")])
        let _ := (<- JR.callInherited this "RotateJDialog" "setVisible_1" #[(JV.bool false)])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "jButton1ActionPerformed")])
            pure ()
        else
            throw jex0
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "EventQueue" "invokeLater_1" #[(<- JR.newWith "RotateJDialog_jAnon2" JV.null #[] #[])])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parent : JV := (JR.arg jargs 0)
    let mut l_modal : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "JDialog" this #[l_parent, l_modal]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    pure this

initialize JR.registerClass {
    name := "RotateJDialog",
    javaName := "org.allbinary.graphics.j2me.dialog.RotateJDialog",
    super := "JDialog",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("hashMap", JV.null), ("angleIncrementJTextField", JV.null), ("jButton1", JV.null), ("jLabel1", JV.null), ("jLabel2", JV.null), ("jPanel1", JV.null), ("totalRotationJTextField", JV.null)],
    statics := #[],
    methods := #[
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("jButton1ActionPerformed_1", #["ActionEvent"], false, m_jButton1ActionPerformed_1), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_2", #["Frame", "boolean"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RotateJDialog


namespace jclass_RotateJDialog_jAnon1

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
    name := "RotateJDialog_jAnon1",
    javaName := "org.allbinary.graphics.j2me.dialog.RotateJDialog$1",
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

end jclass_RotateJDialog_jAnon1


namespace jclass_RotateJDialog_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dialog : JV := (<- JR.new "RotateJDialog" #[(<- JR.new "JFrame" #[]), (JV.bool true)])
    let _ := (<- JR.call l_dialog "addWindowListener_1" #[(<- JR.newWith "RotateJDialog_jAnon3" this #[] #[])])
    let _ := (<- JR.call l_dialog "setVisible_1" #[(JV.bool true)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ARunnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RotateJDialog_jAnon2",
    javaName := "org.allbinary.graphics.j2me.dialog.RotateJDialog$2",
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

end jclass_RotateJDialog_jAnon2


namespace jclass_RotateJDialog_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_windowClosing_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_e : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "System" "exit_1" #[(JV.int 0)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "WindowAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RotateJDialog_jAnon3",
    javaName := "org.allbinary.graphics.j2me.dialog.RotateJDialog$3",
    super := "WindowAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("windowClosing_1", #["WindowEvent"], false, m_windowClosing_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RotateJDialog_jAnon3


