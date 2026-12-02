-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BlankModuleConfigurationJPanel

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "jLabel1" (<- JR.new "JLabel" #[])
    let _ := (<- JR.call (<- JR.getField this "jLabel1") "setText_1" #[(JV.str "No Configuration Available")])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "BlankModuleConfigurationJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addContainerGap_2" #[(JV.int 231), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addGap_3" #[(JV.int 225), (JV.int 225), (JV.int 225)])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addContainerGap_2" #[(JV.int 362), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    pure this

initialize JR.registerClass {
    name := "BlankModuleConfigurationJPanel",
    javaName := "org.allbinary.input.automation.module.configuration.BlankModuleConfigurationJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("jLabel1", JV.null)],
    statics := #[],
    methods := #[
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BlankModuleConfigurationJPanel


