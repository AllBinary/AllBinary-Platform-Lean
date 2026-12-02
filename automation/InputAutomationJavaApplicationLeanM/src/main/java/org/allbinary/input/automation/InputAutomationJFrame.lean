-- Generated Code Do Not Modify
-- package org.allbinary.input.automation
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationJFrame

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "inputAutomationModuleConfigurations" (<- JR.new "InputAutomationModuleConfigurations" #[])
    JR.setField this "uri" (<- JR.new "URI" #[(JV.str "http://geocities.com/allbinary/")])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_helpSetAdded_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_helpSetEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "helpSet") "add_1" #[(<- JR.call l_helpSetEvent "getHelpSet_0" #[])])
    pure JV.null


def m_helpSetRemoved_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_helpSetEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "helpSet") "remove_1" #[(<- JR.call l_helpSetEvent "getHelpSet_0" #[])])
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationConfigurationFactory : JV := (<- JR.callStatic "InputAutomationConfigurationFactory" "getInstance_0" #[])
    let _ := (<- JR.call l_inputAutomationConfigurationFactory "init_1" #[(<- JR.callStatic "InputAutomationClientInformationFactory" "getInstance_0" #[])])
    let mut l_inputAutomationModuleConfigurationList : JV := (<- JR.call (<- JR.getField l_inputAutomationConfigurationFactory "inputAutomationConfiguration") "getInputAutomationModuleConfigurationList_0" #[])
    if JR.truth (<- JR.eq l_inputAutomationModuleConfigurationList JV.null) then
        pure ()
    else
        JR.setField this "inputAutomationModuleConfigurations" (<- JR.new "InputAutomationModuleConfigurations" #[l_inputAutomationModuleConfigurationList])
        pure ()
    JR.setField this "inputAutomationModuleFactory" (<- JR.new "InputAutomationModuleFactoryFactory" #[(<- JR.getField this "inputAutomationModuleConfigurations"), this])
    let _ := (<- JR.call ((<- JR.new "JListSwingWorker" #[(<- JR.getField this "inputAutomationModuleJList"), (<- JR.call (<- JR.getField this "inputAutomationModuleFactory") "getListModel_0" #[])])) "execute_0" #[])
    let _ := (<- JR.call (<- JR.getField this "gameRobotJTabbedPane") "setEnabledAt_2" #[(JV.int 1), (JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "gameRobotJTabbedPane") "setSelectedIndex_1" #[(JV.int 0)])
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "noModuleSelectedJDialog" (<- JR.new "JDialog" #[])
    JR.setField this "noModuleSelectedJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "gameRobotJTabbedPane" (<- JR.new "JTabbedPane" #[])
    JR.setField this "inputAutomationModuleJPanel" (<- JR.new "JPanel" #[])
    JR.setField this "jScrollPane1" (<- JR.new "JScrollPane" #[])
    JR.setField this "inputAutomationModuleJList" (<- JR.new "JList" #[])
    JR.setField this "automationModuleConfigurationJPanel" (<- JR.new "JPanel" #[])
    JR.setField this "mainJMenuBar" (<- JR.new "JMenuBar" #[])
    JR.setField this "processingJMenu" (<- JR.new "JMenu" #[])
    JR.setField this "startJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "stopJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "optionsJMenu" (<- JR.new "JMenu" #[])
    JR.setField this "stopOnFocusJCheckBoxMenuItem" (<- JR.new "JCheckBoxMenuItem" #[])
    JR.setField this "toolsJMenu" (<- JR.new "JMenu" #[])
    JR.setField this "helpJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "updatesJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "subscriptionJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "modulesJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "aboutJMenuItem" (<- JR.new "JMenuItem" #[])
    let _ := (<- JR.call (<- JR.getField this "noModuleSelectedJDialog") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 200), (JV.int 100)])])
    let _ := (<- JR.call (<- JR.getField this "noModuleSelectedJLabel") "setText_1" #[(JV.str "Please Select A Module")])
    let mut l_noModuleSelectedJDialogLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.call (<- JR.getField this "noModuleSelectedJDialog") "getContentPane_0" #[])])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "noModuleSelectedJDialog") "getContentPane_0" #[]) "setLayout_1" #[l_noModuleSelectedJDialogLayout])
    let _ := (<- JR.call l_noModuleSelectedJDialogLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_noModuleSelectedJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_noModuleSelectedJDialogLayout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addComponent_1" #[(<- JR.getField this "noModuleSelectedJLabel")]) "addContainerGap_2" #[(<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_noModuleSelectedJDialogLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_noModuleSelectedJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_5" #[(<- JR.getField this "noModuleSelectedJLabel"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 48), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.callInherited this "InputAutomationJFrame" "setDefaultCloseOperation_1" #[(<- JR.getStatic "WindowConstants" "EXIT_ON_CLOSE")])
    let _ := (<- JR.callInherited this "InputAutomationJFrame" "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 325), (JV.int 215)])])
    let _ := (<- JR.callInherited this "InputAutomationJFrame" "setResizable_1" #[(JV.bool false)])
    let _ := (<- JR.callInherited this "InputAutomationJFrame" "addWindowFocusListener_1" #[(<- JR.newWith "InputAutomationJFrame_jAnon1" this #[] #[])])
    let _ := (<- JR.callInherited this "InputAutomationJFrame" "addFocusListener_1" #[(<- JR.newWith "InputAutomationJFrame_jAnon2" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "gameRobotJTabbedPane") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 320), (JV.int 200)])])
    let _ := (<- JR.call (<- JR.getField this "inputAutomationModuleJList") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 200), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "inputAutomationModuleJList") "addListSelectionListener_1" #[(<- JR.newWith "InputAutomationJFrame_jAnon3" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jScrollPane1") "setViewportView_1" #[(<- JR.getField this "inputAutomationModuleJList")])
    let mut l_inputAutomationModuleJPanelLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "inputAutomationModuleJPanel")])
    let _ := (<- JR.call (<- JR.getField this "inputAutomationModuleJPanel") "setLayout_1" #[l_inputAutomationModuleJPanelLayout])
    let _ := (<- JR.call l_inputAutomationModuleJPanelLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_inputAutomationModuleJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_inputAutomationModuleJPanelLayout "createSequentialGroup_0" #[]) "addComponent_4" #[(<- JR.getField this "jScrollPane1"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 199), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addContainerGap_2" #[(JV.int 367), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_inputAutomationModuleJPanelLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_inputAutomationModuleJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_inputAutomationModuleJPanelLayout "createSequentialGroup_0" #[]) "addComponent_4" #[(<- JR.getField this "jScrollPane1"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 330), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addContainerGap_2" #[(<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call (<- JR.getField this "gameRobotJTabbedPane") "addTab_2" #[(JV.str "Modules"), (<- JR.getField this "inputAutomationModuleJPanel")])
    let mut l_automationModuleConfigurationJPanelLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "automationModuleConfigurationJPanel")])
    let _ := (<- JR.call (<- JR.getField this "automationModuleConfigurationJPanel") "setLayout_1" #[l_automationModuleConfigurationJPanelLayout])
    let _ := (<- JR.call l_automationModuleConfigurationJPanelLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_automationModuleConfigurationJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 566), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call l_automationModuleConfigurationJPanelLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_automationModuleConfigurationJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 334), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call (<- JR.getField this "gameRobotJTabbedPane") "addTab_2" #[(JV.str "Configuration"), (<- JR.getField this "automationModuleConfigurationJPanel")])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "setText_1" #[(JV.str "Processing")])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "setToolTipText_1" #[(JV.str "Set module processing state")])
    let _ := (<- JR.call (<- JR.getField this "startJMenuItem") "setText_1" #[(<- JR.getField (<- JR.getField this "commonStrings") "START")])
    let _ := (<- JR.call (<- JR.getField this "startJMenuItem") "addActionListener_1" #[(<- JR.newWith "InputAutomationJFrame_jAnon4" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "add_1" #[(<- JR.getField this "startJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "stopJMenuItem") "setText_1" #[(JV.str "Stop")])
    let _ := (<- JR.call (<- JR.getField this "stopJMenuItem") "addActionListener_1" #[(<- JR.newWith "InputAutomationJFrame_jAnon5" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "add_1" #[(<- JR.getField this "stopJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "mainJMenuBar") "add_1" #[(<- JR.getField this "processingJMenu")])
    let _ := (<- JR.call (<- JR.getField this "optionsJMenu") "setText_1" #[(JV.str "Options")])
    let _ := (<- JR.call (<- JR.getField this "optionsJMenu") "addActionListener_1" #[(<- JR.newWith "InputAutomationJFrame_jAnon6" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "stopOnFocusJCheckBoxMenuItem") "setSelected_1" #[(JV.bool true)])
    let _ := (<- JR.call (<- JR.getField this "stopOnFocusJCheckBoxMenuItem") "setEnabled_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "stopOnFocusJCheckBoxMenuItem") "setLabel_1" #[(JV.str "Stop Module On Focus")])
    let _ := (<- JR.call (<- JR.getField this "stopOnFocusJCheckBoxMenuItem") "addActionListener_1" #[(<- JR.newWith "InputAutomationJFrame_jAnon7" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "optionsJMenu") "add_1" #[(<- JR.getField this "stopOnFocusJCheckBoxMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "mainJMenuBar") "add_1" #[(<- JR.getField this "optionsJMenu")])
    let _ := (<- JR.call (<- JR.getField this "toolsJMenu") "setText_1" #[(JV.str "Help")])
    let _ := (<- JR.call (<- JR.getField this "helpJMenuItem") "setText_1" #[(JV.str "Help")])
    let _ := (<- JR.call (<- JR.getField this "helpJMenuItem") "addActionListener_1" #[(<- JR.newWith "InputAutomationJFrame_jAnon8" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "toolsJMenu") "add_1" #[(<- JR.getField this "helpJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "updatesJMenuItem") "setText_1" #[(JV.str "Updates")])
    let _ := (<- JR.call (<- JR.getField this "updatesJMenuItem") "addActionListener_1" #[(<- JR.newWith "InputAutomationJFrame_jAnon9" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "toolsJMenu") "add_1" #[(<- JR.getField this "updatesJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "subscriptionJMenuItem") "setText_1" #[(JV.str "Subscription")])
    let _ := (<- JR.call (<- JR.getField this "subscriptionJMenuItem") "addActionListener_1" #[(<- JR.newWith "InputAutomationJFrame_jAnon10" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "toolsJMenu") "add_1" #[(<- JR.getField this "subscriptionJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "modulesJMenuItem") "setText_1" #[(JV.str "Module Manager")])
    let _ := (<- JR.call (<- JR.getField this "modulesJMenuItem") "addActionListener_1" #[(<- JR.newWith "InputAutomationJFrame_jAnon11" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "toolsJMenu") "add_1" #[(<- JR.getField this "modulesJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "aboutJMenuItem") "setText_1" #[(JV.str "About")])
    let _ := (<- JR.call (<- JR.getField this "aboutJMenuItem") "addActionListener_1" #[(<- JR.newWith "InputAutomationJFrame_jAnon12" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "toolsJMenu") "add_1" #[(<- JR.getField this "aboutJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "mainJMenuBar") "add_1" #[(<- JR.getField this "toolsJMenu")])
    let _ := (<- JR.callInherited this "InputAutomationJFrame" "setJMenuBar_1" #[(<- JR.getField this "mainJMenuBar")])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[(<- JR.callInherited this "InputAutomationJFrame" "getContentPane_0" #[])])
    let _ := (<- JR.call (<- JR.callInherited this "InputAutomationJFrame" "getContentPane_0" #[]) "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_5" #[(<- JR.getField this "gameRobotJTabbedPane"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 571), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_5" #[(<- JR.getField this "gameRobotJTabbedPane"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 359), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.callInherited this "InputAutomationJFrame" "pack_0" #[])
    pure JV.null


def m_subscriptionJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.callStatic "Desktop" "getDesktop_0" #[]) "browse_1" #[(<- JR.getField this "uri")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "subscriptionJMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_updatesJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.callStatic "Desktop" "getDesktop_0" #[]) "browse_1" #[(<- JR.getField this "uri")])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "updatesJMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_aboutJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let mut l_textJDialog : JV := (<- JR.new "BasicTextJDialog" #[(JV.str "Copyright (c) 2002-2007 AllBinary")])
    let _ := (<- JR.call l_textJDialog "setVisible_1" #[(JV.bool true)])
    let _ := (<- JR.call l_textJDialog "setLocationRelativeTo_1" #[this])
    pure JV.null


def m_modulesJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.new "DesktopBundle" #[]) "start_0" #[])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "modulesJMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_helpJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "JavaHelpUtil" "getInstance_0" #[]) "show_1" #[(<- JR.getField this "helpSet")])
    pure JV.null


def m_stopOnFocusJCheckBoxMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_optionsJMenuActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_formWindowLostFocus_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Nothing"), this, (JV.str "focusLost")])
    pure JV.null


def m_formWindowGainedFocus_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getField this "stopOnFocusJCheckBoxMenuItem") "isSelected_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Stopping"), this, (JV.str "focusGained")])
        if JR.truth (<- JR.ne (<- JR.getField this "runnableInterface") JV.null) then
            let _ := (<- JR.call (<- JR.getField this "runnableInterface") "setRunning_1" #[(JV.bool false)])
            pure ()
        pure ()
    pure JV.null


def m_formFocusLost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_formFocusGained_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_inputAutomationModuleJListValueChanged_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let mut l_gameAutomationRobotModuleNameString : JV := (<- JR.call (<- JR.getField this "inputAutomationModuleJList") "getSelectedValue_0" #[])
        if JR.truth (<- JR.ne l_gameAutomationRobotModuleNameString JV.null) then
            JR.setField this "inputAutomationModuleInterface" (<- JR.call (<- JR.getField this "inputAutomationModuleFactory") "getInstance_1" #[l_gameAutomationRobotModuleNameString])
            let _ := (<- JR.call (<- JR.call this "getAutomationModuleConfigurationJPanel_0" #[]) "removeAll_0" #[])
            let mut l_layout : JV := (<- JR.call (<- JR.call this "getAutomationModuleConfigurationJPanel_0" #[]) "getLayout_0" #[])
            let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 395), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.call (<- JR.getField this "inputAutomationModuleInterface") "getConfigurationJPanel_0" #[]), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])
            let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 256), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.call (<- JR.getField this "inputAutomationModuleInterface") "getConfigurationJPanel_0" #[]), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])
            let _ := (<- JR.call (<- JR.getField this "gameRobotJTabbedPane") "setEnabledAt_2" #[(JV.int 1), (JV.bool true)])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (JV.str "Setting Module: ") l_gameAutomationRobotModuleNameString) (JV.str " and Configuration JPanel")), this, (JV.str "gameAutomationRobotModuleJListValueChanged")])
            pure ()
        else
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Module name was null"), this, (JV.str "gameAutomationRobotModuleJListValueChanged")])
            let _ := (<- JR.call (<- JR.getField this "gameRobotJTabbedPane") "setEnabledAt_2" #[(JV.int 1), (JV.bool false)])
            pure ()
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "gameAutomationRobotModuleJListValueChanged"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def m_stopJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne (<- JR.getField this "runnableInterface") JV.null) then
        let _ := (<- JR.call (<- JR.getField this "runnableInterface") "setRunning_1" #[(JV.bool false)])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "noModuleSelectedJDialog") "setVisible_1" #[(JV.bool true)])
        let _ := (<- JR.call (<- JR.getField this "noModuleSelectedJDialog") "setLocationRelativeTo_1" #[this])
        pure ()
    pure JV.null


def m_startJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Starting"), this, (JV.str "startJMenuItemActionPerformed")])
        if JR.truth (<- JR.ne (<- JR.getField this "inputAutomationModuleInterface") JV.null) then
            JR.setField this "runnableInterface" (<- JR.call (<- JR.getField this "inputAutomationModuleInterface") "getInstance_0" #[])
            if JR.truth (<- JR.ne (<- JR.getField this "runnableInterface") JV.null) then
                JR.setField this "thread" (<- JR.new "Thread" #[(<- JR.getField this "runnableInterface")])
                let _ := (<- JR.call (<- JR.getField this "thread") "setPriority_1" #[(<- JR.add (<- JR.getStatic "Thread" "MIN_PRIORITY") (JV.int 1))])
                let _ := (<- JR.call (<- JR.getField this "thread") "start_0" #[])
                pure ()
            else
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Runnnable was null"), this, (JV.str "startJMenuItemActionPerformed")])
                let _ := (<- JR.call (<- JR.getField this "noModuleSelectedJDialog") "setVisible_1" #[(JV.bool true)])
                let _ := (<- JR.call (<- JR.getField this "noModuleSelectedJDialog") "setLocationRelativeTo_1" #[this])
                pure ()
            pure ()
        else
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "InputAutomationModuleInterface was null"), this, (JV.str "startJMenuItemActionPerformed")])
            let _ := (<- JR.call (<- JR.getField this "noModuleSelectedJDialog") "setVisible_1" #[(JV.bool true)])
            let _ := (<- JR.call (<- JR.getField this "noModuleSelectedJDialog") "setLocationRelativeTo_1" #[this])
            pure ()
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "startJMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex4
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "InputAutomationJFrame" "INPUTAUTOMATION_JFRAME")


def m_destroy_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getStatic "InputAutomationJFrame" "INPUTAUTOMATION_JFRAME") "setVisible_1" #[(JV.bool false)])
    pure JV.null


def m_create_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationBundleActivatorListenerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[])
    let mut l_appUrlGlobals : JV := (<- JR.new "AppUrlGlobals" #[])
    let _ := (<- JR.call l_appUrlGlobals "setWebappPath_1" #[(JV.str "G:/mnt/bc/mydev/work_automation/automation/run/")])
    let _ := (<- JR.callStatic "URLGLOBALS" "init_1" #[l_appUrlGlobals])
    let _ := (<- JR.callStatic "WebappClassLoaderInfo" "setLoader_1" #[(<- JR.call (<- JR.call l_appUrlGlobals "getClass_0" #[]) "getClassLoader_0" #[])])
    let _ := (<- JR.callStatic "EventQueue" "invokeLater_1" #[(<- JR.newWith "InputAutomationJFrame_jAnon13" JV.null #[("jc_inputAutomationBundleActivatorListenerInterface", l_inputAutomationBundleActivatorListenerInterface)] #[])])
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "InputAutomationJFrame" "create_1" #[JV.null])
    pure JV.null


def m_getAutomationModuleConfigurationJPanel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "automationModuleConfigurationJPanel")


def m_setAutomationModuleConfigurationJPanel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_automationModuleConfigurationJPanel : JV := (JR.arg jargs 0)
    JR.setField this "automationModuleConfigurationJPanel" l_automationModuleConfigurationJPanel
    pure JV.null


def m_onAdd_1_InputAutomationRobotChangeEvent (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationRobotChangeEvent : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "onAdd")])
        let _ := (<- JR.call (<- JR.callStatic "InputRobotFactory" "getInstance_0" #[]) "add_1" #[(<- JR.call (<- JR.call l_inputAutomationRobotChangeEvent "getInputAutomationRobotInterfaceWrapper_0" #[]) "getInputRobotInterface_0" #[])])
        pure ()
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "onAdd"), l_e])
            pure ()
        else
            throw jex6
    pure JV.null


def m_onRemove_1_InputAutomationRobotChangeEvent (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationRobotChangeEvent : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "onRemove")])
        let _ := (<- JR.call (<- JR.callStatic "InputRobotFactory" "getInstance_0" #[]) "add_1" #[(<- JR.call (<- JR.call l_inputAutomationRobotChangeEvent "getInputAutomationRobotInterfaceWrapper_0" #[]) "getInputRobotInterface_0" #[])])
        pure ()
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "onRemove"), l_e])
            pure ()
        else
            throw jex7
    pure JV.null


def m_onAdd_1_InputAutomationConfigurationModuleChangeEvent (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationConfigurationChangeEvent : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "onAdd")])
        let _ := (<- JR.call (<- JR.getField this "inputAutomationModuleConfigurations") "add_1" #[(<- JR.call l_inputAutomationConfigurationChangeEvent "getInputAutomationModuleConfiguration_0" #[])])
        let _ := (<- JR.call this "init_0" #[])
        pure ()
    catch jex8 =>
        if (<- JR.isInstanceOfAny jex8 #["Exception"]) then
            let mut l_e : JV := jex8
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "onAdd"), l_e])
            pure ()
        else
            throw jex8
    pure JV.null


def m_onRemove_1_InputAutomationConfigurationModuleChangeEvent (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationConfigurationChangeEvent : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "onRemove")])
        let mut l_inputAutomationConfiguration : JV := (<- JR.getField (<- JR.callStatic "InputAutomationConfigurationFactory" "getInstance_0" #[]) "inputAutomationConfiguration")
        let mut l_inputAutomationModuleConfigurationList : JV := (<- JR.call l_inputAutomationConfiguration "getInputAutomationModuleConfigurationList_0" #[])
        if JR.truth (<- JR.eq l_inputAutomationModuleConfigurationList JV.null) then
            let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.concat (JV.str "inputAutomationModuleConfigurationList: ") l_inputAutomationModuleConfigurationList), this, (<- JR.getField l_commonStrings "INIT")])
            throw (<- JR.new "Exception" #[])
        let mut l_inputAutomationModuleConfigurations : JV := (<- JR.new "InputAutomationModuleConfigurations" #[(<- JR.call l_inputAutomationConfiguration "getInputAutomationModuleConfigurationList_0" #[])])
        let _ := (<- JR.call l_inputAutomationModuleConfigurations "remove_1" #[(<- JR.call l_inputAutomationConfigurationChangeEvent "getInputAutomationModuleConfiguration_0" #[])])
        let _ := (<- JR.call this "init_0" #[])
        pure ()
    catch jex9 =>
        if (<- JR.isInstanceOfAny jex9 #["Exception"]) then
            let mut l_e : JV := jex9
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "onRemove"), l_e])
            pure ()
        else
            throw jex9
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JFrame" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    let mut l_url : JV := (<- JR.call (<- JR.callInherited this "InputAutomationJFrame" "getClass_0" #[]) "getResource_1" #[(JV.str "/help/Help.hs")])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "URL: ") l_url), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    JR.setField this "helpSet" (<- JR.call (<- JR.callStatic "JavaHelpUtil" "getInstance_0" #[]) "getHelpSet_1" #[l_url])
    l_url := (<- JR.call (<- JR.callInherited this "InputAutomationJFrame" "getClass_0" #[]) "getResource_1" #[(JV.str "/resources/allbinaryicon8bit.jpg")])
    let mut l_imageIcon : JV := (<- JR.new "ImageIcon" #[l_url])
    let _ := (<- JR.callInherited this "InputAutomationJFrame" "setIconImage_1" #[(<- JR.call l_imageIcon "getImage_0" #[])])
    let _ := (<- JR.call this "init_0" #[])
    pure this

initialize JR.registerClass {
    name := "InputAutomationJFrame",
    javaName := "org.allbinary.input.automation.InputAutomationJFrame",
    super := "JFrame",
    interfaces := #["InputAutomationConfigurationModuleChangeListener", "InputAutomationRobotChangeListener", "HelpSetListener"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("inputAutomationModuleConfigurations", JV.null), ("inputAutomationModuleFactory", JV.null), ("inputAutomationModuleInterface", JV.null), ("runnableInterface", JV.null), ("thread", JV.null), ("helpSet", JV.null), ("uri", JV.null), ("aboutJMenuItem", JV.null), ("automationModuleConfigurationJPanel", JV.null), ("gameRobotJTabbedPane", JV.null), ("helpJMenuItem", JV.null), ("inputAutomationModuleJList", JV.null), ("inputAutomationModuleJPanel", JV.null), ("jScrollPane1", JV.null), ("mainJMenuBar", JV.null), ("modulesJMenuItem", JV.null), ("noModuleSelectedJDialog", JV.null), ("noModuleSelectedJLabel", JV.null), ("optionsJMenu", JV.null), ("processingJMenu", JV.null), ("startJMenuItem", JV.null), ("stopJMenuItem", JV.null), ("stopOnFocusJCheckBoxMenuItem", JV.null), ("subscriptionJMenuItem", JV.null), ("toolsJMenu", JV.null), ("updatesJMenuItem", JV.null)],
    statics := #[("INPUTAUTOMATION_JFRAME", JV.null)],
    methods := #[
        ("helpSetAdded_1", #["HelpSetEvent"], false, m_helpSetAdded_1), 
        ("helpSetRemoved_1", #["HelpSetEvent"], false, m_helpSetRemoved_1), 
        ("init_0", #[], false, m_init_0), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("subscriptionJMenuItemActionPerformed_1", #["ActionEvent"], false, m_subscriptionJMenuItemActionPerformed_1), 
        ("updatesJMenuItemActionPerformed_1", #["ActionEvent"], false, m_updatesJMenuItemActionPerformed_1), 
        ("aboutJMenuItemActionPerformed_1", #["ActionEvent"], false, m_aboutJMenuItemActionPerformed_1), 
        ("modulesJMenuItemActionPerformed_1", #["ActionEvent"], false, m_modulesJMenuItemActionPerformed_1), 
        ("helpJMenuItemActionPerformed_1", #["ActionEvent"], false, m_helpJMenuItemActionPerformed_1), 
        ("stopOnFocusJCheckBoxMenuItemActionPerformed_1", #["ActionEvent"], false, m_stopOnFocusJCheckBoxMenuItemActionPerformed_1), 
        ("optionsJMenuActionPerformed_1", #["ActionEvent"], false, m_optionsJMenuActionPerformed_1), 
        ("formWindowLostFocus_1", #["WindowEvent"], false, m_formWindowLostFocus_1), 
        ("formWindowGainedFocus_1", #["WindowEvent"], false, m_formWindowGainedFocus_1), 
        ("formFocusLost_1", #["FocusEvent"], false, m_formFocusLost_1), 
        ("formFocusGained_1", #["FocusEvent"], false, m_formFocusGained_1), 
        ("inputAutomationModuleJListValueChanged_1", #["ListSelectionEvent"], false, m_inputAutomationModuleJListValueChanged_1), 
        ("stopJMenuItemActionPerformed_1", #["ActionEvent"], false, m_stopJMenuItemActionPerformed_1), 
        ("startJMenuItemActionPerformed_1", #["ActionEvent"], false, m_startJMenuItemActionPerformed_1), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("destroy_0", #[], true, m_destroy_0), 
        ("create_1", #["InputAutomationBundleActivatorListenerInterface"], true, m_create_1), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("getAutomationModuleConfigurationJPanel_0", #[], false, m_getAutomationModuleConfigurationJPanel_0), 
        ("setAutomationModuleConfigurationJPanel_1", #["JPanel"], false, m_setAutomationModuleConfigurationJPanel_1), 
        ("onAdd_1", #["InputAutomationRobotChangeEvent"], false, m_onAdd_1_InputAutomationRobotChangeEvent), 
        ("onRemove_1", #["InputAutomationRobotChangeEvent"], false, m_onRemove_1_InputAutomationRobotChangeEvent), 
        ("onAdd_1", #["InputAutomationConfigurationModuleChangeEvent"], false, m_onAdd_1_InputAutomationConfigurationModuleChangeEvent), 
        ("onRemove_1", #["InputAutomationConfigurationModuleChangeEvent"], false, m_onRemove_1_InputAutomationConfigurationModuleChangeEvent), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationJFrame


namespace jclass_InputAutomationJFrame_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_windowGainedFocus_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "formWindowGainedFocus_1" #[l_evt])
    pure JV.null


def m_windowLostFocus_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "formWindowLostFocus_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "WindowFocusListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationJFrame_jAnon1",
    javaName := "org.allbinary.input.automation.InputAutomationJFrame$1",
    super := "WindowFocusListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("windowGainedFocus_1", #["WindowEvent"], false, m_windowGainedFocus_1), 
        ("windowLostFocus_1", #["WindowEvent"], false, m_windowLostFocus_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationJFrame_jAnon1


namespace jclass_InputAutomationJFrame_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_focusGained_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "formFocusGained_1" #[l_evt])
    pure JV.null


def m_focusLost_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "formFocusLost_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "FocusAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationJFrame_jAnon2",
    javaName := "org.allbinary.input.automation.InputAutomationJFrame$2",
    super := "FocusAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("focusGained_1", #["FocusEvent"], false, m_focusGained_1), 
        ("focusLost_1", #["FocusEvent"], false, m_focusLost_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationJFrame_jAnon2


namespace jclass_InputAutomationJFrame_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_valueChanged_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "inputAutomationModuleJListValueChanged_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ListSelectionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationJFrame_jAnon3",
    javaName := "org.allbinary.input.automation.InputAutomationJFrame$3",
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

end jclass_InputAutomationJFrame_jAnon3


namespace jclass_InputAutomationJFrame_jAnon4

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "startJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationJFrame_jAnon4",
    javaName := "org.allbinary.input.automation.InputAutomationJFrame$4",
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

end jclass_InputAutomationJFrame_jAnon4


namespace jclass_InputAutomationJFrame_jAnon5

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "stopJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationJFrame_jAnon5",
    javaName := "org.allbinary.input.automation.InputAutomationJFrame$5",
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

end jclass_InputAutomationJFrame_jAnon5


namespace jclass_InputAutomationJFrame_jAnon6

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "optionsJMenuActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationJFrame_jAnon6",
    javaName := "org.allbinary.input.automation.InputAutomationJFrame$6",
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

end jclass_InputAutomationJFrame_jAnon6


namespace jclass_InputAutomationJFrame_jAnon7

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "stopOnFocusJCheckBoxMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationJFrame_jAnon7",
    javaName := "org.allbinary.input.automation.InputAutomationJFrame$7",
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

end jclass_InputAutomationJFrame_jAnon7


namespace jclass_InputAutomationJFrame_jAnon8

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "helpJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationJFrame_jAnon8",
    javaName := "org.allbinary.input.automation.InputAutomationJFrame$8",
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

end jclass_InputAutomationJFrame_jAnon8


namespace jclass_InputAutomationJFrame_jAnon9

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "updatesJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationJFrame_jAnon9",
    javaName := "org.allbinary.input.automation.InputAutomationJFrame$9",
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

end jclass_InputAutomationJFrame_jAnon9


namespace jclass_InputAutomationJFrame_jAnon10

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "subscriptionJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationJFrame_jAnon10",
    javaName := "org.allbinary.input.automation.InputAutomationJFrame$10",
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

end jclass_InputAutomationJFrame_jAnon10


namespace jclass_InputAutomationJFrame_jAnon11

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "modulesJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationJFrame_jAnon11",
    javaName := "org.allbinary.input.automation.InputAutomationJFrame$11",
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

end jclass_InputAutomationJFrame_jAnon11


namespace jclass_InputAutomationJFrame_jAnon12

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "aboutJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationJFrame_jAnon12",
    javaName := "org.allbinary.input.automation.InputAutomationJFrame$12",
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

end jclass_InputAutomationJFrame_jAnon12


namespace jclass_InputAutomationJFrame_jAnon13

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    try
        let _ := (<- JR.call l_logUtil "putF_3" #[(JV.str "Running"), this, (<- JR.getField l_commonStrings "RUN")])
        JR.setStatic "InputAutomationJFrame" "INPUTAUTOMATION_JFRAME" (<- JR.new "InputAutomationJFrame" #[])
        let _ := (<- JR.call (<- JR.callStatic "InputRobotFactory" "getInstance_0" #[]) "addListener_1" #[(<- JR.callStatic "InputAutomationJFrame" "getInstance_0" #[])])
        if JR.truth (<- JR.ne (<- JR.getField this "jc_inputAutomationBundleActivatorListenerInterface") JV.null) then
            let _ := (<- JR.call (<- JR.getField this "jc_inputAutomationBundleActivatorListenerInterface") "registerAsService_0" #[])
            let _ := (<- JR.call (<- JR.getField this "jc_inputAutomationBundleActivatorListenerInterface") "useServices_0" #[])
            pure ()
        let _ := (<- JR.call (<- JR.getStatic "InputAutomationJFrame" "INPUTAUTOMATION_JFRAME") "setVisible_1" #[(JV.bool true)])
        pure ()
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "RUN"), l_e])
            pure ()
        else
            throw jex5
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ARunnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InputAutomationJFrame_jAnon13",
    javaName := "org.allbinary.input.automation.InputAutomationJFrame$13",
    super := "ARunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_inputAutomationBundleActivatorListenerInterface", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationJFrame_jAnon13


