-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.dialog
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NewWorkAreaJDialog

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_disposeNewDialog_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_canvasWidth : JV := (<- JR.new "Integer" #[(<- JR.call (<- JR.getField this "xSizeJTextField") "getText_0" #[])])
        let mut l_canvasHeight : JV := (<- JR.new "Integer" #[(<- JR.call (<- JR.getField this "ySizeJTextField") "getText_0" #[])])
        let mut l_newName : JV := (<- JR.call (<- JR.getField this "nameJTextField") "getText_0" #[])
        if JR.truth (<- JR.eq l_newName JV.null) then
            throw (<- JR.new "GraphicsException" #[(JV.str "No Name"), this, (JV.str "disposeNewDialog")])
        let mut l_workAreaJPanel : JV := (<- JR.new "WorkAreaJPanel" #[l_newName, (<- JR.getField this "dimension"), (<- JR.call l_canvasWidth "intValue_0" #[]), (<- JR.call l_canvasHeight "intValue_0" #[])])
        let _ := (<- JR.call l_workAreaJPanel "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 1)])])
        let _ := (<- JR.call (<- JR.getField this "parent") "add_1" #[l_workAreaJPanel])
        let _ := (<- JR.callInherited this "NewWorkAreaJDialog" "dispose_0" #[])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            throw l_e
        else
            throw jex2
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "NewWorkAreaJDialog" "addWindowListener_1" #[(<- JR.newWith "NewWorkAreaJDialog_jAnon2" this #[] #[])])
    let _ := (<- JR.callInherited this "NewWorkAreaJDialog" "pack_0" #[])
    pure JV.null


def m_closeDialog_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.callInherited this "NewWorkAreaJDialog" "setVisible_1" #[(JV.bool false)])
    let _ := (<- JR.callInherited this "NewWorkAreaJDialog" "dispose_0" #[])
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.new "NewWorkAreaJDialog" #[(<- JR.new "MyFrame" #[]), (JV.bool true), (<- JR.new "Dimension" #[(JV.int 100), (JV.int 100)]), (JV.str "testing")]) "show_0" #[])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            pure ()
        else
            throw jex3
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parent : JV := (JR.arg jargs 0)
    let mut l_modal : JV := (JR.arg jargs 1)
    let mut l_dimension : JV := (JR.arg jargs 2)
    let mut l_newName : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "JDialog" this #[l_parent, l_modal]
    let _ <- jfields this
    try
        let _ := (<- JR.call this "initComponents_0" #[])
        JR.setField this "parent" l_parent
        JR.setField this "xSizeJTextField" (<- JR.new "JTextField" #[(JV.str "12")])
        JR.setField this "ySizeJTextField" (<- JR.new "JTextField" #[(JV.str "12")])
        JR.setField this "nameJTextField" (<- JR.new "JTextField" #[l_newName])
        JR.setField this "dimension" l_dimension
        let mut l_submitButton : JV := (<- JR.new "JButton" #[(JV.str "Ok")])
        let _ := (<- JR.call l_submitButton "addActionListener_1" #[(<- JR.newWith "NewWorkAreaJDialog_jAnon1" this #[] #[])])
        let _ := (<- JR.callInherited this "NewWorkAreaJDialog" "setSize_2" #[(JV.int 150), (JV.int 100)])
        let _ := (<- JR.call (<- JR.callInherited this "NewWorkAreaJDialog" "getContentPane_0" #[]) "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 5), (JV.int 2)])])
        let _ := (<- JR.call (<- JR.callInherited this "NewWorkAreaJDialog" "getContentPane_0" #[]) "add_1" #[(<- JR.new "JLabel" #[(JV.str "Please enter")])])
        let _ := (<- JR.call (<- JR.callInherited this "NewWorkAreaJDialog" "getContentPane_0" #[]) "add_1" #[(<- JR.new "JLabel" #[(JV.str " the size.")])])
        let _ := (<- JR.call (<- JR.callInherited this "NewWorkAreaJDialog" "getContentPane_0" #[]) "add_1" #[(<- JR.new "JLabel" #[(JV.str "Name:")])])
        let _ := (<- JR.call (<- JR.callInherited this "NewWorkAreaJDialog" "getContentPane_0" #[]) "add_1" #[(<- JR.getField this "nameJTextField")])
        let _ := (<- JR.call (<- JR.callInherited this "NewWorkAreaJDialog" "getContentPane_0" #[]) "add_1" #[(<- JR.new "JLabel" #[(JV.str "X: ")])])
        let _ := (<- JR.call (<- JR.callInherited this "NewWorkAreaJDialog" "getContentPane_0" #[]) "add_1" #[(<- JR.getField this "xSizeJTextField")])
        let _ := (<- JR.call (<- JR.callInherited this "NewWorkAreaJDialog" "getContentPane_0" #[]) "add_1" #[(<- JR.new "JLabel" #[(JV.str "Y: ")])])
        let _ := (<- JR.call (<- JR.callInherited this "NewWorkAreaJDialog" "getContentPane_0" #[]) "add_1" #[(<- JR.getField this "ySizeJTextField")])
        let _ := (<- JR.call (<- JR.callInherited this "NewWorkAreaJDialog" "getContentPane_0" #[]) "add_1" #[l_submitButton])
        let _ := (<- JR.callInherited this "NewWorkAreaJDialog" "show_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            throw l_e
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "NewWorkAreaJDialog",
    javaName := "org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog",
    super := "JDialog",
    interfaces := #[],
    isInterface := false,
    fields := #[("parent", JV.null), ("dimension", JV.null), ("xSizeJTextField", JV.null), ("ySizeJTextField", JV.null), ("nameJTextField", JV.null)],
    statics := #[],
    methods := #[
        ("disposeNewDialog_0", #[], false, m_disposeNewDialog_0), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("closeDialog_1", #["WindowEvent"], false, m_closeDialog_1), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_4", #["MyFrame", "boolean", "Dimension", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NewWorkAreaJDialog


namespace jclass_NewWorkAreaJDialog_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.outer this 1) "disposeNewDialog_0" #[])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            pure ()
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NewWorkAreaJDialog_jAnon1",
    javaName := "org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog$1",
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

end jclass_NewWorkAreaJDialog_jAnon1


namespace jclass_NewWorkAreaJDialog_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_windowClosing_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "closeDialog_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "WindowAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NewWorkAreaJDialog_jAnon2",
    javaName := "org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog$2",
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

end jclass_NewWorkAreaJDialog_jAnon2


