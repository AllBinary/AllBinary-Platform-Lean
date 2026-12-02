-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericModuleConfigurationJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "newProfileJDialog" (<- JR.new "JDialog" #[])
    JR.setField this "okNewProfileJButton" (<- JR.new "JButton" #[])
    JR.setField this "newProfileNameJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "newProfileNameJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "buttonGroup2" (<- JR.new "ButtonGroup" #[])
    JR.setField this "genericJTabbedPane" (<- JR.new "JTabbedPane" #[])
    JR.setField this "genericProfilesJPanel" (<- JR.new "JPanel" #[])
    JR.setField this "genericProfilesJScrollPane" (<- JR.new "JScrollPane" #[])
    JR.setField this "genericProfilesJList" (<- JR.new "JList" #[])
    JR.setField this "newProfileJButton" (<- JR.new "JButton" #[])
    JR.setField this "deleteProfileJButton" (<- JR.new "JButton" #[])
    JR.setField this "jPanel1" (<- JR.new "JPanel" #[])
    JR.setField this "screenCaptureJRadioButton" (<- JR.new "JRadioButton" #[])
    JR.setField this "jLabel1" (<- JR.new "JLabel" #[])
    JR.setField this "jLabel2" (<- JR.new "JLabel" #[])
    JR.setField this "savedCaptureJRadioButton" (<- JR.new "JRadioButton" #[])
    JR.setField this "captureMotionAnalysisJCheckBox" (<- JR.new "JCheckBox" #[])
    JR.setField this "captureComparisonJCheckBox" (<- JR.new "JCheckBox" #[])
    JR.setField this "jLabel3" (<- JR.new "JLabel" #[])
    JR.setField this "blankGenericProfileActionsJPanel" (<- JR.new "JPanel" #[])
    let _ := (<- JR.call (<- JR.getField this "newProfileJDialog") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 250), (JV.int 150)])])
    let _ := (<- JR.call (<- JR.getField this "newProfileJDialog") "setResizable_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "okNewProfileJButton") "setText_1" #[(JV.str "Ok")])
    let _ := (<- JR.call (<- JR.getField this "okNewProfileJButton") "addActionListener_1" #[(<- JR.newWith "GenericModuleConfigurationJPanel_jAnon1" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "newProfileNameJLabel") "setText_1" #[(JV.str "New Profile Name")])
    let mut l_newProfileJDialogLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.call (<- JR.getField this "newProfileJDialog") "getContentPane_0" #[])])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "newProfileJDialog") "getContentPane_0" #[]) "setLayout_1" #[l_newProfileJDialogLayout])
    let _ := (<- JR.call l_newProfileJDialogLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_newProfileJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_newProfileJDialogLayout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_newProfileJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_newProfileJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 80), (JV.int 80), (JV.int 80)]) "addComponent_1" #[(<- JR.getField this "newProfileNameJLabel")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_newProfileJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 30), (JV.int 30), (JV.int 30)]) "addComponent_4" #[(<- JR.getField this "newProfileNameJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 180), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_newProfileJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 100), (JV.int 100), (JV.int 100)]) "addComponent_1" #[(<- JR.getField this "okNewProfileJButton")])])]) "addContainerGap_2" #[(JV.int 35), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_newProfileJDialogLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_newProfileJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_newProfileJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 10), (JV.int 10), (JV.int 10)]) "addComponent_1" #[(<- JR.getField this "newProfileNameJLabel")]) "addGap_3" #[(JV.int 16), (JV.int 16), (JV.int 16)]) "addComponent_4" #[(<- JR.getField this "newProfileNameJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addGap_3" #[(JV.int 20), (JV.int 20), (JV.int 20)]) "addComponent_1" #[(<- JR.getField this "okNewProfileJButton")])])])
    let _ := (<- JR.callInherited this "GenericModuleConfigurationJPanel" "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 0)])])
    let _ := (<- JR.callInherited this "GenericModuleConfigurationJPanel" "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 400), (JV.int 300)])])
    let _ := (<- JR.callInherited this "GenericModuleConfigurationJPanel" "setPreferredSize_1" #[(<- JR.new "Dimension" #[(JV.int 700), (JV.int 700)])])
    let _ := (<- JR.call (<- JR.getField this "genericJTabbedPane") "setToolTipText_1" #[(<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")])
    let _ := (<- JR.call (<- JR.getField this "genericJTabbedPane") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 800), (JV.int 600)])])
    let _ := (<- JR.call (<- JR.getField this "genericProfilesJPanel") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 400), (JV.int 300)])])
    let _ := (<- JR.call (<- JR.getField this "genericProfilesJPanel") "setPreferredSize_1" #[(<- JR.new "Dimension" #[(JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "genericProfilesJList") "addListSelectionListener_1" #[(<- JR.newWith "GenericModuleConfigurationJPanel_jAnon2" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "genericProfilesJScrollPane") "setViewportView_1" #[(<- JR.getField this "genericProfilesJList")])
    let _ := (<- JR.call (<- JR.getField this "newProfileJButton") "setText_1" #[(JV.str "New")])
    let _ := (<- JR.call (<- JR.getField this "newProfileJButton") "setToolTipText_1" #[(JV.str "Creates a new profile")])
    let _ := (<- JR.call (<- JR.getField this "newProfileJButton") "addActionListener_1" #[(<- JR.newWith "GenericModuleConfigurationJPanel_jAnon3" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "deleteProfileJButton") "setText_1" #[(JV.str "Delete")])
    let _ := (<- JR.call (<- JR.getField this "deleteProfileJButton") "setToolTipText_1" #[(JV.str "Deletes the selected profile")])
    let _ := (<- JR.call (<- JR.getField this "deleteProfileJButton") "addActionListener_1" #[(<- JR.newWith "GenericModuleConfigurationJPanel_jAnon4" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jPanel1") "setPreferredSize_1" #[(<- JR.new "Dimension" #[(JV.int 1000), (JV.int 100)])])
    let _ := (<- JR.call (<- JR.getField this "screenCaptureJRadioButton") "setText_1" #[(JV.str "Screen Captures")])
    let _ := (<- JR.call (<- JR.getField this "screenCaptureJRadioButton") "setToolTipText_1" #[(JV.str "Records the screen into memory for logical processing")])
    let _ := (<- JR.call (<- JR.getField this "screenCaptureJRadioButton") "setBorder_1" #[(<- JR.callStatic "BorderFactory" "createEmptyBorder_4" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "screenCaptureJRadioButton") "setMargin_1" #[(<- JR.new "Insets" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "screenCaptureJRadioButton") "addActionListener_1" #[(<- JR.newWith "GenericModuleConfigurationJPanel_jAnon5" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel1") "setText_1" #[(JV.str "Profile Options")])
    let _ := (<- JR.call (<- JR.getField this "jLabel2") "setText_1" #[(JV.str "Process From:")])
    let _ := (<- JR.call (<- JR.getField this "savedCaptureJRadioButton") "setText_1" #[(JV.str "Saved Images")])
    let _ := (<- JR.call (<- JR.getField this "savedCaptureJRadioButton") "setToolTipText_1" #[(JV.str "Loads images from files for logical processing.  Usually for debugging your profile actions")])
    let _ := (<- JR.call (<- JR.getField this "savedCaptureJRadioButton") "setBorder_1" #[(<- JR.callStatic "BorderFactory" "createEmptyBorder_4" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "savedCaptureJRadioButton") "setMargin_1" #[(<- JR.new "Insets" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "savedCaptureJRadioButton") "addActionListener_1" #[(<- JR.newWith "GenericModuleConfigurationJPanel_jAnon6" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "captureMotionAnalysisJCheckBox") "setText_1" #[(JV.str "Motion Analysis")])
    let _ := (<- JR.call (<- JR.getField this "captureMotionAnalysisJCheckBox") "setToolTipText_1" #[(JV.str "Uses image comparison and contraints to locate moving objects")])
    let _ := (<- JR.call (<- JR.getField this "captureMotionAnalysisJCheckBox") "setBorder_1" #[(<- JR.callStatic "BorderFactory" "createEmptyBorder_4" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "captureMotionAnalysisJCheckBox") "setMargin_1" #[(<- JR.new "Insets" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "captureMotionAnalysisJCheckBox") "addActionListener_1" #[(<- JR.newWith "GenericModuleConfigurationJPanel_jAnon7" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "captureComparisonJCheckBox") "setText_1" #[(JV.str "Comparison")])
    let _ := (<- JR.call (<- JR.getField this "captureComparisonJCheckBox") "setToolTipText_1" #[(JV.str "Compares the last two input images for multi image logic")])
    let _ := (<- JR.call (<- JR.getField this "captureComparisonJCheckBox") "setBorder_1" #[(<- JR.callStatic "BorderFactory" "createEmptyBorder_4" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "captureComparisonJCheckBox") "setMargin_1" #[(<- JR.new "Insets" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "captureComparisonJCheckBox") "addActionListener_1" #[(<- JR.newWith "GenericModuleConfigurationJPanel_jAnon8" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel3") "setText_1" #[(JV.str "Image Processing:")])
    let _ := (<- JR.call (<- JR.getField this "jLabel3") "setToolTipText_1" #[(JV.str "Turns on/off various extended image processing")])
    let mut l_jPanel1Layout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "jPanel1")])
    let _ := (<- JR.call (<- JR.getField this "jPanel1") "setLayout_1" #[l_jPanel1Layout])
    let _ := (<- JR.call l_jPanel1Layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_1" #[(<- JR.getField this "screenCaptureJRadioButton")]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addComponent_1" #[(<- JR.getField this "jLabel2")]) "addComponent_1" #[(<- JR.getField this "savedCaptureJRadioButton")]) "addComponent_1" #[(<- JR.getField this "captureMotionAnalysisJCheckBox")]) "addComponent_1" #[(<- JR.getField this "captureComparisonJCheckBox")]) "addComponent_1" #[(<- JR.getField this "jLabel3")])]) "addContainerGap_2" #[(JV.int 22), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_jPanel1Layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "jLabel2")]) "addGap_3" #[(JV.int 7), (JV.int 7), (JV.int 7)]) "addComponent_1" #[(<- JR.getField this "screenCaptureJRadioButton")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "savedCaptureJRadioButton")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "jLabel3")]) "addGap_3" #[(JV.int 7), (JV.int 7), (JV.int 7)]) "addComponent_1" #[(<- JR.getField this "captureComparisonJCheckBox")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "captureMotionAnalysisJCheckBox")]) "addContainerGap_2" #[(JV.int 106), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let mut l_genericProfilesJPanelLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "genericProfilesJPanel")])
    let _ := (<- JR.call (<- JR.getField this "genericProfilesJPanel") "setLayout_1" #[l_genericProfilesJPanelLayout])
    let _ := (<- JR.call l_genericProfilesJPanelLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_genericProfilesJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_genericProfilesJPanelLayout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_genericProfilesJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_genericProfilesJPanelLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "newProfileJButton")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "deleteProfileJButton")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_genericProfilesJPanelLayout "createSequentialGroup_0" #[]) "addComponent_4" #[(<- JR.getField this "genericProfilesJScrollPane"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "jPanel1"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 119), (<- JR.getStatic "Short" "MAX_VALUE")])])]) "addContainerGap_0" #[])])])
    let _ := (<- JR.call l_genericProfilesJPanelLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_genericProfilesJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_genericProfilesJPanelLayout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_genericProfilesJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "newProfileJButton")]) "addComponent_1" #[(<- JR.getField this "deleteProfileJButton")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_genericProfilesJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_4" #[(<- JR.getField this "jPanel1"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 246), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "genericProfilesJScrollPane"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 246), (<- JR.getStatic "Short" "MAX_VALUE")])])])])
    let _ := (<- JR.call (<- JR.getField this "genericJTabbedPane") "addTab_2" #[(JV.str "Profiles"), (<- JR.getField this "genericProfilesJPanel")])
    let mut l_blankGenericProfileActionsJPanelLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "blankGenericProfileActionsJPanel")])
    let _ := (<- JR.call (<- JR.getField this "blankGenericProfileActionsJPanel") "setLayout_1" #[l_blankGenericProfileActionsJPanelLayout])
    let _ := (<- JR.call l_blankGenericProfileActionsJPanelLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_blankGenericProfileActionsJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 395), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call l_blankGenericProfileActionsJPanelLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_blankGenericProfileActionsJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 275), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call (<- JR.getField this "genericJTabbedPane") "addTab_2" #[(JV.str "Actions"), (<- JR.getField this "blankGenericProfileActionsJPanel")])
    let _ := (<- JR.callInherited this "GenericModuleConfigurationJPanel" "add_1" #[(<- JR.getField this "genericJTabbedPane")])
    pure JV.null


def m_savedCaptureJRadioButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.call (<- JR.getField this "savedCaptureJRadioButton") "isSelected_0" #[]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Selected"), this, (JV.str "savedCaptureJRadioButtonActionPerformed")])
            let _ := (<- JR.call (<- JR.call this "getSelectedGenericProfile_0" #[]) "add_1" #[(<- JR.getStatic "GenericProfileDataWorkerType" "SAVED_CAPTURE")])
            let _ := (<- JR.call (<- JR.call this "getSelectedGenericProfile_0" #[]) "remove_1" #[(<- JR.getStatic "GenericProfileDataWorkerType" "SCREEN_CAPTURE")])
            let _ := (<- JR.call (<- JR.getField this "screenCaptureJRadioButton") "setSelected_1" #[(JV.bool false)])
            let _ := (<- JR.call (<- JR.call this "getGenericProfiles_0" #[]) "save_0" #[])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "savedCaptureJRadioButtonActionPerformed"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_screenCaptureJRadioButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.call (<- JR.getField this "screenCaptureJRadioButton") "isSelected_0" #[]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Selected"), this, (JV.str "screenCaptureJRadioButtonActionPerformed")])
            let _ := (<- JR.call (<- JR.call this "getSelectedGenericProfile_0" #[]) "add_1" #[(<- JR.getStatic "GenericProfileDataWorkerType" "SCREEN_CAPTURE")])
            let _ := (<- JR.call (<- JR.call this "getSelectedGenericProfile_0" #[]) "remove_1" #[(<- JR.getStatic "GenericProfileDataWorkerType" "SAVED_CAPTURE")])
            let _ := (<- JR.call (<- JR.getField this "savedCaptureJRadioButton") "setSelected_1" #[(JV.bool false)])
            let _ := (<- JR.call (<- JR.call this "getGenericProfiles_0" #[]) "save_0" #[])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "screenCaptureJRadioButtonActionPerformed"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_captureMotionAnalysisJCheckBoxActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.call (<- JR.getField this "captureMotionAnalysisJCheckBox") "isSelected_0" #[]) then
            let _ := (<- JR.call (<- JR.call this "getSelectedGenericProfile_0" #[]) "add_1" #[(<- JR.getStatic "GenericProfileDataWorkerType" "MOTION")])
            pure ()
        else
            let _ := (<- JR.call (<- JR.call this "getSelectedGenericProfile_0" #[]) "remove_1" #[(<- JR.getStatic "GenericProfileDataWorkerType" "MOTION")])
            pure ()
        let _ := (<- JR.call (<- JR.call this "getGenericProfiles_0" #[]) "save_0" #[])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "captureComparisonJCheckBoxActionPerformed"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_captureComparisonJCheckBoxActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.call (<- JR.getField this "captureComparisonJCheckBox") "isSelected_0" #[]) then
            let _ := (<- JR.call (<- JR.call this "getSelectedGenericProfile_0" #[]) "add_1" #[(<- JR.getStatic "GenericProfileDataWorkerType" "COMPARISON")])
            pure ()
        else
            let _ := (<- JR.call (<- JR.call this "getSelectedGenericProfile_0" #[]) "remove_1" #[(<- JR.getStatic "GenericProfileDataWorkerType" "COMPARISON")])
            pure ()
        let _ := (<- JR.call (<- JR.call this "getGenericProfiles_0" #[]) "save_0" #[])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "captureComparisonJCheckBoxActionPerformed"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def m_updateProfileUI_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_profileNameString : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getBlankGenericProfileActionsJPanel_0" #[]) "removeAll_0" #[])
    if JR.truth (<- JR.ne l_profileNameString JV.null) then
        let mut l_genericProfileActionsJPanel : JV := (<- JR.new "GenericProfileActionsJPanel" #[])
        let _ := (<- JR.call this "setSelectedGenericProfile_1" #[(<- JR.call (<- JR.call this "getGenericProfiles_0" #[]) "get_1" #[l_profileNameString])])
        let _ := (<- JR.call (<- JR.call this "getSelectedGenericProfile_0" #[]) "setGenericProfileActions_1" #[(<- JR.new "GenericProfileActions" #[l_genericProfileActionsJPanel, l_profileNameString])])
        let _ := (<- JR.call l_genericProfileActionsJPanel "setGenericProfileActions_1" #[(<- JR.call (<- JR.call this "getSelectedGenericProfile_0" #[]) "getGenericProfileActions_0" #[])])
        let _ := (<- JR.call l_genericProfileActionsJPanel "selectFirstElement_0" #[])
        let mut l_layout : JV := (<- JR.call (<- JR.call this "getBlankGenericProfileActionsJPanel_0" #[]) "getLayout_0" #[])
        let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 395), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[l_genericProfileActionsJPanel, (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])
        let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 256), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[l_genericProfileActionsJPanel, (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])
        let _ := (<- JR.call this "updateProfileOptions_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Setting Configuration Profile JPanel"), this, (JV.str "updateProfileUI")])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Null Configuration Profile"), this, (JV.str "updateProfileUI")])
        pure ()
    pure JV.null


def m_selectFirstElement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "genericProfilesJList") "setModel_1" #[(<- JR.call (<- JR.call (<- JR.call this "getGenericProfiles_0" #[]) "getDefaultListModelHelper_0" #[]) "getListModel_0" #[])])
    if JR.truth (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "genericProfilesJList") "getModel_0" #[]) "getSize_0" #[]) (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "genericProfilesJList") "setSelectedValue_2" #[(<- JR.call (<- JR.call (<- JR.getField this "genericProfilesJList") "getModel_0" #[]) "getElementAt_1" #[(JV.int 0)]), (JV.bool true)])
        let _ := (<- JR.call this "updateProfileUI_1" #[(<- JR.call (<- JR.call (<- JR.getField this "genericProfilesJList") "getModel_0" #[]) "getElementAt_1" #[(JV.int 0)])])
        pure ()
    pure JV.null


def m_updateProfileOptions_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "updateProfileOptions")])
    let mut l_genericProfile : JV := (<- JR.call this "getSelectedGenericProfile_0" #[])
    let mut l_vector : JV := (<- JR.call l_genericProfile "getGenericProfileDataWorkerTypeVector_0" #[])
    let _ := (<- JR.call (<- JR.getField this "screenCaptureJRadioButton") "setSelected_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "savedCaptureJRadioButton") "setSelected_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "captureComparisonJCheckBox") "setSelected_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "captureMotionAnalysisJCheckBox") "setSelected_1" #[(JV.bool false)])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_genericProfileDataWorkerType : JV := (<- JR.call l_vector "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.call l_genericProfile "getName_0" #[]) (JV.str " has GenericProfileDataWorkerType: ")) (<- JR.call l_genericProfileDataWorkerType "toString_0" #[])), this, (JV.str "updateProfileOptions")])
            if JR.truth (<- JR.eq l_genericProfileDataWorkerType (<- JR.getStatic "GenericProfileDataWorkerType" "SCREEN_CAPTURE")) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Screen Capture Selected"), this, (JV.str "updateProfileOptions")])
                let _ := (<- JR.call (<- JR.getField this "screenCaptureJRadioButton") "setSelected_1" #[(JV.bool true)])
                pure ()
            else
                if JR.truth (<- JR.eq l_genericProfileDataWorkerType (<- JR.getStatic "GenericProfileDataWorkerType" "SAVED_CAPTURE")) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Saved Capture Selected"), this, (JV.str "updateProfileOptions")])
                    let _ := (<- JR.call (<- JR.getField this "savedCaptureJRadioButton") "setSelected_1" #[(JV.bool true)])
                    pure ()
                else
                    if JR.truth (<- JR.eq l_genericProfileDataWorkerType (<- JR.getStatic "GenericProfileDataWorkerType" "COMPARISON")) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Checking Comparison Box"), this, (JV.str "updateProfileOptions")])
                        let _ := (<- JR.call (<- JR.getField this "captureComparisonJCheckBox") "setSelected_1" #[(JV.bool true)])
                        pure ()
                    else
                        if JR.truth (<- JR.eq l_genericProfileDataWorkerType (<- JR.getStatic "GenericProfileDataWorkerType" "MOTION")) then
                            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Checking Motion Box"), this, (JV.str "updateProfileOptions")])
                            let _ := (<- JR.call (<- JR.getField this "captureMotionAnalysisJCheckBox") "setSelected_1" #[(JV.bool true)])
                            pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.getField this "screenCaptureJRadioButton") "isSelected_0" #[])) (do pure (JR.not (<- JR.call (<- JR.getField this "savedCaptureJRadioButton") "isSelected_0" #[])))) then
        let _ := (<- JR.call (<- JR.getField this "screenCaptureJRadioButton") "setSelected_1" #[(JV.bool true)])
        let _ := (<- JR.call (<- JR.call this "getSelectedGenericProfile_0" #[]) "add_1" #[(<- JR.getStatic "GenericProfileDataWorkerType" "SCREEN_CAPTURE")])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "END"), this, (JV.str "updateProfileOptions")])
    pure JV.null


def m_getBlankGenericProfileActionsJPanel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "blankGenericProfileActionsJPanel")


def m_setBlankGenericProfileActionsJPanel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_blankGenericProfileActionsJPanel : JV := (JR.arg jargs 0)
    JR.setField this "blankGenericProfileActionsJPanel" l_blankGenericProfileActionsJPanel
    pure JV.null


def m_getGenericProfiles_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "genericProfiles")


def m_setGenericProfiles_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfiles : JV := (JR.arg jargs 0)
    JR.setField this "genericProfiles" l_genericProfiles
    pure JV.null


def m_getSelectedGenericProfile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "selectedGenericProfile")


def m_setSelectedGenericProfile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selectedGenericProfile : JV := (JR.arg jargs 0)
    JR.setField this "selectedGenericProfile" l_selectedGenericProfile
    pure JV.null


def m_genericProfilesJListValueChanged_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let mut l_profileNameString : JV := (<- JR.call (<- JR.getField this "genericProfilesJList") "getSelectedValue_0" #[])
        let _ := (<- JR.call this "updateProfileUI_1" #[l_profileNameString])
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "genericProfilesJListValueChanged"), l_e])
            pure ()
        else
            throw jex4
    pure JV.null


def m_deleteProfileJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.getField this "genericProfilesJList") "getSelectedValues_0" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_anyType))) then break
                let mut l_nextSelectedValueString : JV := (<- JR.aget l_anyType l_index)
                let _ := (<- JR.call (<- JR.call this "getGenericProfiles_0" #[]) "remove_1" #[l_nextSelectedValueString])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call this "selectFirstElement_0" #[])
        pure ()
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "deleteProfileJButtonActionPerformed"), l_e])
            pure ()
        else
            throw jex5
    pure JV.null


def m_okNewProfileJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let mut l_newProfileName : JV := (<- JR.call (<- JR.getField this "newProfileNameJTextField") "getText_0" #[])
        let _ := (<- JR.call (<- JR.call this "getGenericProfiles_0" #[]) "add_1" #[l_newProfileName])
        let _ := (<- JR.call (<- JR.getField this "genericProfilesJList") "setModel_1" #[(<- JR.call (<- JR.call (<- JR.call this "getGenericProfiles_0" #[]) "getDefaultListModelHelper_0" #[]) "getListModel_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "genericProfilesJList") "setSelectedValue_2" #[l_newProfileName, (JV.bool true)])
        let _ := (<- JR.call (<- JR.getField this "newProfileJDialog") "setVisible_1" #[(JV.bool false)])
        let _ := (<- JR.call this "updateProfileUI_1" #[l_newProfileName])
        pure ()
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "okNewProfileJButtonActionPerformed"), l_e])
            pure ()
        else
            throw jex6
    pure JV.null


def m_newProfileJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "newProfileJDialog") "setVisible_1" #[(JV.bool true)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    let _ := (<- JR.call this "setGenericProfiles_1" #[(<- JR.new "GenericProfiles" #[(<- JR.getStatic "GenericProfiles" "DEFAULT_FILE")])])
    let _ := (<- JR.call this "selectFirstElement_0" #[])
    pure this

initialize JR.registerClass {
    name := "GenericModuleConfigurationJPanel",
    javaName := "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel",
    super := "JPanel",
    interfaces := #["GenericModuleConfigurationInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("stringUtil", JV.null), ("commonStrings", JV.null), ("genericProfiles", JV.null), ("selectedGenericProfile", JV.null), ("blankGenericProfileActionsJPanel", JV.null), ("buttonGroup2", JV.null), ("captureComparisonJCheckBox", JV.null), ("captureMotionAnalysisJCheckBox", JV.null), ("deleteProfileJButton", JV.null), ("genericJTabbedPane", JV.null), ("genericProfilesJList", JV.null), ("genericProfilesJPanel", JV.null), ("genericProfilesJScrollPane", JV.null), ("jLabel1", JV.null), ("jLabel2", JV.null), ("jLabel3", JV.null), ("jPanel1", JV.null), ("newProfileJButton", JV.null), ("newProfileJDialog", JV.null), ("newProfileNameJLabel", JV.null), ("newProfileNameJTextField", JV.null), ("okNewProfileJButton", JV.null), ("savedCaptureJRadioButton", JV.null), ("screenCaptureJRadioButton", JV.null)],
    statics := #[],
    methods := #[
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("savedCaptureJRadioButtonActionPerformed_1", #["ActionEvent"], false, m_savedCaptureJRadioButtonActionPerformed_1), 
        ("screenCaptureJRadioButtonActionPerformed_1", #["ActionEvent"], false, m_screenCaptureJRadioButtonActionPerformed_1), 
        ("captureMotionAnalysisJCheckBoxActionPerformed_1", #["ActionEvent"], false, m_captureMotionAnalysisJCheckBoxActionPerformed_1), 
        ("captureComparisonJCheckBoxActionPerformed_1", #["ActionEvent"], false, m_captureComparisonJCheckBoxActionPerformed_1), 
        ("updateProfileUI_1", #["String"], false, m_updateProfileUI_1), 
        ("selectFirstElement_0", #[], false, m_selectFirstElement_0), 
        ("updateProfileOptions_0", #[], false, m_updateProfileOptions_0), 
        ("getBlankGenericProfileActionsJPanel_0", #[], false, m_getBlankGenericProfileActionsJPanel_0), 
        ("setBlankGenericProfileActionsJPanel_1", #["JPanel"], false, m_setBlankGenericProfileActionsJPanel_1), 
        ("getGenericProfiles_0", #[], false, m_getGenericProfiles_0), 
        ("setGenericProfiles_1", #["GenericProfiles"], false, m_setGenericProfiles_1), 
        ("getSelectedGenericProfile_0", #[], false, m_getSelectedGenericProfile_0), 
        ("setSelectedGenericProfile_1", #["GenericProfile"], false, m_setSelectedGenericProfile_1), 
        ("genericProfilesJListValueChanged_1", #["ListSelectionEvent"], false, m_genericProfilesJListValueChanged_1), 
        ("deleteProfileJButtonActionPerformed_1", #["ActionEvent"], false, m_deleteProfileJButtonActionPerformed_1), 
        ("okNewProfileJButtonActionPerformed_1", #["ActionEvent"], false, m_okNewProfileJButtonActionPerformed_1), 
        ("newProfileJButtonActionPerformed_1", #["ActionEvent"], false, m_newProfileJButtonActionPerformed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericModuleConfigurationJPanel


namespace jclass_GenericModuleConfigurationJPanel_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "okNewProfileJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericModuleConfigurationJPanel_jAnon1",
    javaName := "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$1",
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

end jclass_GenericModuleConfigurationJPanel_jAnon1


namespace jclass_GenericModuleConfigurationJPanel_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_valueChanged_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "genericProfilesJListValueChanged_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ListSelectionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericModuleConfigurationJPanel_jAnon2",
    javaName := "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$2",
    super := "ListSelectionListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("valueChanged_1", #["ListSelectionEvent"], false, m_valueChanged_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericModuleConfigurationJPanel_jAnon2


namespace jclass_GenericModuleConfigurationJPanel_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "newProfileJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericModuleConfigurationJPanel_jAnon3",
    javaName := "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$3",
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

end jclass_GenericModuleConfigurationJPanel_jAnon3


namespace jclass_GenericModuleConfigurationJPanel_jAnon4

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "deleteProfileJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericModuleConfigurationJPanel_jAnon4",
    javaName := "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$4",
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

end jclass_GenericModuleConfigurationJPanel_jAnon4


namespace jclass_GenericModuleConfigurationJPanel_jAnon5

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "screenCaptureJRadioButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericModuleConfigurationJPanel_jAnon5",
    javaName := "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$5",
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

end jclass_GenericModuleConfigurationJPanel_jAnon5


namespace jclass_GenericModuleConfigurationJPanel_jAnon6

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "savedCaptureJRadioButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericModuleConfigurationJPanel_jAnon6",
    javaName := "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$6",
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

end jclass_GenericModuleConfigurationJPanel_jAnon6


namespace jclass_GenericModuleConfigurationJPanel_jAnon7

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "captureMotionAnalysisJCheckBoxActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericModuleConfigurationJPanel_jAnon7",
    javaName := "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$7",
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

end jclass_GenericModuleConfigurationJPanel_jAnon7


namespace jclass_GenericModuleConfigurationJPanel_jAnon8

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "captureComparisonJCheckBoxActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericModuleConfigurationJPanel_jAnon8",
    javaName := "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel$8",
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

end jclass_GenericModuleConfigurationJPanel_jAnon8


