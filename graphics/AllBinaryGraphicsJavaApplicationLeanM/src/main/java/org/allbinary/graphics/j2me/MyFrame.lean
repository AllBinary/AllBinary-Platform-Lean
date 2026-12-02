-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MyFrame

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "guiLog" (<- JR.callStatic "GuiLog" "getInstance_0" #[])
    JR.setField this "xslHelper" (<- JR.callStatic "XslHelper" "getInstance_0" #[])
    JR.setField this "JAVA_TEMPLATE" (JV.str "svgExport.xsl")
    JR.setField this "SAVEEXTENSION" (JV.str ".gxml")
    JR.setField this "JAVAEXTENSION" (JV.str ".javax")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "MyFrame" "SAVE_PATH" (<- JR.concat (<- JR.getStatic "MyFrame" "PATH") (JV.str "/save"))
    JR.setStatic "MyFrame" "TEMPLATE_EXPORT_PATH" (<- JR.concat (<- JR.getStatic "MyFrame" "PATH") (JV.str "/templates/export"))
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "jToolBar1" (<- JR.new "JToolBar" #[])
    JR.setField this "jButton2" (<- JR.new "JButton" #[])
    JR.setField this "saveJButton" (<- JR.new "JButton" #[])
    JR.setField this "jButton1" (<- JR.new "JButton" #[])
    JR.setField this "openJButton" (<- JR.new "JButton" #[])
    JR.setField this "jButton3" (<- JR.new "JButton" #[])
    JR.setField this "jButton4" (<- JR.new "JButton" #[])
    JR.setField this "jButton41" (<- JR.new "JButton" #[])
    JR.setField this "jButton5" (<- JR.new "JButton" #[])
    JR.setField this "animateJButton" (<- JR.new "JButton" #[])
    JR.setField this "playJButton" (<- JR.new "JButton" #[])
    JR.setField this "stopJjButton" (<- JR.new "JButton" #[])
    JR.setField this "jPanel1" (<- JR.new "JPanel" #[])
    JR.setField this "mainJPanel" (<- JR.new "JPanel" #[])
    JR.setField this "jTabbedPane" (<- JR.new "JTabbedPane" #[])
    JR.setField this "statusJPanel" (<- JR.new "JPanel" #[])
    JR.setStatic "MyFrame" "statusJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "menuJMenuBar" (<- JR.new "JMenuBar" #[])
    JR.setField this "fileJMenu" (<- JR.new "JMenu" #[])
    JR.setField this "newJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "openJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "saveJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "saveAsJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "exportJMenuItem1" (<- JR.new "JMenuItem" #[])
    JR.setField this "exitJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "viewJMenu" (<- JR.new "JMenu" #[])
    JR.setField this "zoomInJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "zoomOutJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "objectJMenu" (<- JR.new "JMenu" #[])
    JR.setField this "explodeAllJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "frameJMenu" (<- JR.new "JMenu" #[])
    JR.setField this "previousFrameJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "nextFrameJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "removeJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "copyJMenuItem1" (<- JR.new "JMenuItem" #[])
    JR.setField this "insertAfterJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "insertBeforeJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "generateJMenu" (<- JR.new "JMenu" #[])
    JR.setField this "centerJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "autoDamageJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "autoExplodeJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "autoGrowJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "jMenuItem1" (<- JR.new "JMenuItem" #[])
    JR.setField this "autoRotateGenerationJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "autoSheildMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "autoShrinkJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "jMenu1" (<- JR.new "JMenu" #[])
    let _ := (<- JR.callInherited this "MyFrame" "addWindowListener_1" #[(<- JR.newWith "MyFrame_jAnon1" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jButton2") "setText_1" #[(JV.str "New")])
    let _ := (<- JR.call (<- JR.getField this "jButton2") "addActionListener_1" #[(<- JR.newWith "MyFrame_jAnon2" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jToolBar1") "add_1" #[(<- JR.getField this "jButton2")])
    let _ := (<- JR.call (<- JR.getField this "saveJButton") "setText_1" #[(JV.str "Save")])
    let _ := (<- JR.call (<- JR.getField this "saveJButton") "addActionListener_1" #[(<- JR.newWith "MyFrame_jAnon3" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jToolBar1") "add_1" #[(<- JR.getField this "saveJButton")])
    let _ := (<- JR.call (<- JR.getField this "jButton1") "setText_1" #[(JV.str "Export")])
    let _ := (<- JR.call (<- JR.getField this "jButton1") "addActionListener_1" #[(<- JR.newWith "MyFrame_jAnon4" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jToolBar1") "add_1" #[(<- JR.getField this "jButton1")])
    let _ := (<- JR.call (<- JR.getField this "openJButton") "setText_1" #[(JV.str "Open")])
    let _ := (<- JR.call (<- JR.getField this "openJButton") "addActionListener_1" #[(<- JR.newWith "MyFrame_jAnon5" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jToolBar1") "add_1" #[(<- JR.getField this "openJButton")])
    let _ := (<- JR.call (<- JR.getField this "jButton3") "setText_1" #[(JV.str "Copy")])
    let _ := (<- JR.call (<- JR.getField this "jToolBar1") "add_1" #[(<- JR.getField this "jButton3")])
    let _ := (<- JR.call (<- JR.getField this "jButton4") "setText_1" #[(JV.str "Insert Before")])
    let _ := (<- JR.call (<- JR.getField this "jToolBar1") "add_1" #[(<- JR.getField this "jButton4")])
    let _ := (<- JR.call (<- JR.getField this "jButton41") "setText_1" #[(JV.str "Insert After")])
    let _ := (<- JR.call (<- JR.getField this "jToolBar1") "add_1" #[(<- JR.getField this "jButton41")])
    let _ := (<- JR.call (<- JR.getField this "jButton5") "setText_1" #[(JV.str "Delete")])
    let _ := (<- JR.call (<- JR.getField this "jToolBar1") "add_1" #[(<- JR.getField this "jButton5")])
    let _ := (<- JR.call (<- JR.getField this "animateJButton") "setText_1" #[(JV.str "AnimateEdit")])
    let _ := (<- JR.call (<- JR.getField this "jToolBar1") "add_1" #[(<- JR.getField this "animateJButton")])
    let _ := (<- JR.call (<- JR.getField this "playJButton") "setText_1" #[(JV.str "Play")])
    let _ := (<- JR.call (<- JR.getField this "playJButton") "addMouseListener_1" #[(<- JR.newWith "MyFrame_jAnon6" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jToolBar1") "add_1" #[(<- JR.getField this "playJButton")])
    let _ := (<- JR.call (<- JR.getField this "stopJjButton") "setText_1" #[(JV.str "Stop")])
    let _ := (<- JR.call (<- JR.getField this "stopJjButton") "addMouseListener_1" #[(<- JR.newWith "MyFrame_jAnon7" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jToolBar1") "add_1" #[(<- JR.getField this "stopJjButton")])
    let _ := (<- JR.call (<- JR.callInherited this "MyFrame" "getContentPane_0" #[]) "add_2" #[(<- JR.getField this "jToolBar1"), (<- JR.getStatic "BorderLayout" "NORTH")])
    let _ := (<- JR.call (<- JR.getField this "jPanel1") "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "mainJPanel") "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "jTabbedPane") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 550), (JV.int 400)])])
    let _ := (<- JR.call (<- JR.getField this "jTabbedPane") "addChangeListener_1" #[(<- JR.newWith "MyFrame_jAnon8" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "mainJPanel") "add_1" #[(<- JR.getField this "jTabbedPane")])
    let _ := (<- JR.call (<- JR.getField this "jPanel1") "add_1" #[(<- JR.getField this "mainJPanel")])
    let _ := (<- JR.call (<- JR.callInherited this "MyFrame" "getContentPane_0" #[]) "add_2" #[(<- JR.getField this "jPanel1"), (<- JR.getStatic "BorderLayout" "CENTER")])
    let _ := (<- JR.call (<- JR.getField this "statusJPanel") "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getStatic "MyFrame" "statusJLabel") "setText_1" #[(JV.str "Status Bar")])
    let _ := (<- JR.call (<- JR.getField this "statusJPanel") "add_1" #[(<- JR.getStatic "MyFrame" "statusJLabel")])
    let _ := (<- JR.call (<- JR.callInherited this "MyFrame" "getContentPane_0" #[]) "add_2" #[(<- JR.getField this "statusJPanel"), (<- JR.getStatic "BorderLayout" "SOUTH")])
    let _ := (<- JR.call (<- JR.getField this "fileJMenu") "setText_1" #[(JV.str "File")])
    let _ := (<- JR.call (<- JR.getField this "fileJMenu") "addActionListener_1" #[(<- JR.newWith "MyFrame_jAnon9" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "newJMenuItem") "setText_1" #[(JV.str "New")])
    let _ := (<- JR.call (<- JR.getField this "newJMenuItem") "addActionListener_1" #[(<- JR.newWith "MyFrame_jAnon10" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "fileJMenu") "add_1" #[(<- JR.getField this "newJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "openJMenuItem") "setText_1" #[(JV.str "Open")])
    let _ := (<- JR.call (<- JR.getField this "openJMenuItem") "addActionListener_1" #[(<- JR.newWith "MyFrame_jAnon11" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "fileJMenu") "add_1" #[(<- JR.getField this "openJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "saveJMenuItem") "setText_1" #[(JV.str "Save")])
    let _ := (<- JR.call (<- JR.getField this "saveJMenuItem") "addMouseListener_1" #[(<- JR.newWith "MyFrame_jAnon12" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "fileJMenu") "add_1" #[(<- JR.getField this "saveJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "saveAsJMenuItem") "setText_1" #[(JV.str "SaveAs")])
    let _ := (<- JR.call (<- JR.getField this "fileJMenu") "add_1" #[(<- JR.getField this "saveAsJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "exportJMenuItem1") "setText_1" #[(JV.str "Export")])
    let _ := (<- JR.call (<- JR.getField this "exportJMenuItem1") "addActionListener_1" #[(<- JR.newWith "MyFrame_jAnon13" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "fileJMenu") "add_1" #[(<- JR.getField this "exportJMenuItem1")])
    let _ := (<- JR.call (<- JR.getField this "exitJMenuItem") "setText_1" #[(JV.str "Exit")])
    let _ := (<- JR.call (<- JR.getField this "exitJMenuItem") "addActionListener_1" #[(<- JR.newWith "MyFrame_jAnon14" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "fileJMenu") "add_1" #[(<- JR.getField this "exitJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "menuJMenuBar") "add_1" #[(<- JR.getField this "fileJMenu")])
    let _ := (<- JR.call (<- JR.getField this "viewJMenu") "setText_1" #[(JV.str "View")])
    let _ := (<- JR.call (<- JR.getField this "zoomInJMenuItem") "setText_1" #[(JV.str "Zoom In")])
    let _ := (<- JR.call (<- JR.getField this "zoomInJMenuItem") "addMouseListener_1" #[(<- JR.newWith "MyFrame_jAnon15" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "viewJMenu") "add_1" #[(<- JR.getField this "zoomInJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "zoomOutJMenuItem") "setText_1" #[(JV.str "Zoom Out")])
    let _ := (<- JR.call (<- JR.getField this "zoomOutJMenuItem") "addMouseListener_1" #[(<- JR.newWith "MyFrame_jAnon16" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "viewJMenu") "add_1" #[(<- JR.getField this "zoomOutJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "menuJMenuBar") "add_1" #[(<- JR.getField this "viewJMenu")])
    let _ := (<- JR.call (<- JR.getField this "objectJMenu") "setText_1" #[(JV.str "Objects")])
    let _ := (<- JR.call (<- JR.getField this "explodeAllJMenuItem") "setText_1" #[(JV.str "Explode All")])
    let _ := (<- JR.call (<- JR.getField this "explodeAllJMenuItem") "addMouseListener_1" #[(<- JR.newWith "MyFrame_jAnon17" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "objectJMenu") "add_1" #[(<- JR.getField this "explodeAllJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "menuJMenuBar") "add_1" #[(<- JR.getField this "objectJMenu")])
    let _ := (<- JR.call (<- JR.getField this "frameJMenu") "setText_1" #[(JV.str "Frame")])
    let _ := (<- JR.call (<- JR.getField this "frameJMenu") "addActionListener_1" #[(<- JR.newWith "MyFrame_jAnon18" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "previousFrameJMenuItem") "setText_1" #[(JV.str "Previous")])
    let _ := (<- JR.call (<- JR.getField this "frameJMenu") "add_1" #[(<- JR.getField this "previousFrameJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "nextFrameJMenuItem") "setText_1" #[(<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "NEXT")])
    let _ := (<- JR.call (<- JR.getField this "frameJMenu") "add_1" #[(<- JR.getField this "nextFrameJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "removeJMenuItem") "setText_1" #[(JV.str "Remove")])
    let _ := (<- JR.call (<- JR.getField this "frameJMenu") "add_1" #[(<- JR.getField this "removeJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "copyJMenuItem1") "setText_1" #[(JV.str "Copy")])
    let _ := (<- JR.call (<- JR.getField this "frameJMenu") "add_1" #[(<- JR.getField this "copyJMenuItem1")])
    let _ := (<- JR.call (<- JR.getField this "insertAfterJMenuItem") "setText_1" #[(JV.str "Ins After")])
    let _ := (<- JR.call (<- JR.getField this "frameJMenu") "add_1" #[(<- JR.getField this "insertAfterJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "insertBeforeJMenuItem") "setText_1" #[(JV.str "Ins Before")])
    let _ := (<- JR.call (<- JR.getField this "frameJMenu") "add_1" #[(<- JR.getField this "insertBeforeJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "menuJMenuBar") "add_1" #[(<- JR.getField this "frameJMenu")])
    let _ := (<- JR.call (<- JR.getField this "generateJMenu") "setText_1" #[(JV.str "Generate")])
    let _ := (<- JR.call (<- JR.getField this "centerJMenuItem") "setText_1" #[(JV.str "Center")])
    let _ := (<- JR.call (<- JR.getField this "centerJMenuItem") "addActionListener_1" #[(<- JR.newWith "MyFrame_jAnon19" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "generateJMenu") "add_1" #[(<- JR.getField this "centerJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "autoDamageJMenuItem") "setText_1" #[(JV.str "Damage")])
    let _ := (<- JR.call (<- JR.getField this "generateJMenu") "add_1" #[(<- JR.getField this "autoDamageJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "autoExplodeJMenuItem") "setText_1" #[(JV.str "Explode")])
    let _ := (<- JR.call (<- JR.getField this "autoExplodeJMenuItem") "addMouseListener_1" #[(<- JR.newWith "MyFrame_jAnon20" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "generateJMenu") "add_1" #[(<- JR.getField this "autoExplodeJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "autoGrowJMenuItem") "setText_1" #[(JV.str "Grow")])
    let _ := (<- JR.call (<- JR.getField this "generateJMenu") "add_1" #[(<- JR.getField this "autoGrowJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "jMenuItem1") "setText_1" #[(JV.str "Mirror")])
    let _ := (<- JR.call (<- JR.getField this "jMenuItem1") "addActionListener_1" #[(<- JR.newWith "MyFrame_jAnon21" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "generateJMenu") "add_1" #[(<- JR.getField this "jMenuItem1")])
    let _ := (<- JR.call (<- JR.getField this "autoRotateGenerationJMenuItem") "setText_1" #[(JV.str "Rotate")])
    let _ := (<- JR.call (<- JR.getField this "autoRotateGenerationJMenuItem") "addMouseListener_1" #[(<- JR.newWith "MyFrame_jAnon22" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "generateJMenu") "add_1" #[(<- JR.getField this "autoRotateGenerationJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "autoSheildMenuItem") "setText_1" #[(JV.str "Shield")])
    let _ := (<- JR.call (<- JR.getField this "generateJMenu") "add_1" #[(<- JR.getField this "autoSheildMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "autoShrinkJMenuItem") "setText_1" #[(JV.str "Shrink")])
    let _ := (<- JR.call (<- JR.getField this "generateJMenu") "add_1" #[(<- JR.getField this "autoShrinkJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "menuJMenuBar") "add_1" #[(<- JR.getField this "generateJMenu")])
    let _ := (<- JR.call (<- JR.getField this "jMenu1") "setText_1" #[(JV.str "Help")])
    let _ := (<- JR.call (<- JR.getField this "menuJMenuBar") "add_1" #[(<- JR.getField this "jMenu1")])
    let _ := (<- JR.callInherited this "MyFrame" "setJMenuBar_1" #[(<- JR.getField this "menuJMenuBar")])
    let _ := (<- JR.callInherited this "MyFrame" "pack_0" #[])
    pure JV.null


def m_explodeAllJMenuItemMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callStatic "MyCanvasEventService" "fire_1" #[(<- JR.new "MyCanvasEvent" #[(<- JR.new "MyCanvasEventSource" #[(<- JR.getStatic "MyCanvasEventService" "EXPLODE"), JV.null])])])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "explodeAllJMenuItemMousePressed"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_autoExplodeJMenuItemMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callStatic "MyCanvasEventService" "fire_1" #[(<- JR.new "MyCanvasEvent" #[(<- JR.new "MyCanvasEventSource" #[(<- JR.getStatic "MyCanvasEventService" "AUTOEXPLODE"), JV.null])])])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "autoExplodeJMenuItemMousePressed"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_stopJjButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getSelectedWorkArea_0" #[]) "stop_0" #[])
    pure JV.null


def m_playJButtonMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getSelectedWorkArea_0" #[]) "play_0" #[])
    pure JV.null


def m_autoRotateGenerationJMenuItemMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "rotateJDialog") "setVisible_1" #[(JV.bool true)])
    pure JV.null


def m_zoomOutJMenuItemMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getSelectedWorkArea_0" #[]) "changeZoom_1" #[(JV.int (-1))])
    pure JV.null


def m_zoomInJMenuItemMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getSelectedWorkArea_0" #[]) "changeZoom_1" #[(JV.int 1)])
    pure JV.null


def m_openJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "openGraphics_0" #[])
    pure JV.null


def m_exportJMenuItem1ActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "export_0" #[])
    pure JV.null


def m_saveJMenuItemMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "save_0" #[])
    pure JV.null


def m_jTabbedPaneStateChanged_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "updateSelectedWorkArea_0" #[])
    pure JV.null


def m_frameJMenuActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_exitJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "System" "exit_1" #[(JV.int 0)])
    pure JV.null


def m_newJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "newGraphics_0" #[])
    pure JV.null


def m_fileJMenuActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_exitForm_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "System" "exit_1" #[(JV.int 0)])
    pure JV.null


def m_openJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "openGraphics_0" #[])
    pure JV.null


def m_jButton2ActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "newGraphics_0" #[])
    pure JV.null


def m_centerJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callStatic "MyCanvasEventService" "fire_1" #[(<- JR.new "MyCanvasEvent" #[(<- JR.new "MyCanvasEventSource" #[(<- JR.getStatic "MyCanvasEventService" "CENTER"), JV.null])])])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "centerJMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_saveJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "save_0" #[])
    pure JV.null


def m_jButton1ActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "export_0" #[])
    pure JV.null


def m_jMenuItem1ActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.call this "getSelectedWorkArea_0" #[]) "autoMirror_0" #[])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "centerJMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def m_onFiles_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_files : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Reading: ") l_files), this, (JV.str "onFiles")])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_files))) then break
                let mut l_document : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "createDocument_1" #[(<- JR.aget l_files l_index)])
                let mut l_workAreaJPanel : JV := (<- JR.new "WorkAreaJPanel" #[(<- JR.new "WorkAreaDom" #[l_document]), (<- JR.callInherited this "MyFrame" "getSize_0" #[])])
                let _ := (<- JR.call l_workAreaJPanel "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 1)])])
                let _ := (<- JR.call this "add_1" #[l_workAreaJPanel])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.getField this "fileJDialog") "setVisible_1" #[(JV.bool false)])
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "onFiles"), l_e])
            pure ()
        else
            throw jex4
    pure JV.null


def m_newGraphics_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_newName : JV := (<- JR.concat (JV.str "graphic") (<- JR.getStatic "MyFrame" "numberOfWorkAreas"))
        let mut l_dim : JV := (<- JR.callInherited this "MyFrame" "getSize_0" #[])
        let mut l_newDialog : JV := (<- JR.new "NewWorkAreaJDialog" #[this, (JV.bool false), l_dim, l_newName])
        pure ()
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            if JR.truth (<- JR.callStatic "LOGGING" "contains_1" #[(<- JR.getStatic "LOGGING" "MENUEVENT")]) then
                let _ := (<- JR.call (<- JR.getField this "guiLog") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "newJMenuItemActionPerformed"), l_e])
                pure ()
            pure ()
        else
            throw jex5
    pure JV.null


def m_openGraphics_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Starting"), this, (JV.str "openImageJMenuItemActionPerformed")])
        let _ := (<- JR.call (<- JR.getField this "fileJDialog") "setVisible_1" #[(JV.bool true)])
        pure ()
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            if JR.truth (<- JR.callStatic "LOGGING" "contains_1" #[(<- JR.getStatic "LOGGING" "MENUEVENT")]) then
                let _ := (<- JR.call (<- JR.getField this "guiLog") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "open"), l_e])
                pure ()
            pure ()
        else
            throw jex6
    pure JV.null


def m_export_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_workAreaJPanel : JV := (<- JR.call (<- JR.getField this "jTabbedPane") "getSelectedComponent_0" #[])
        let mut l_file : JV := (<- JR.new "File" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.getStatic "MyFrame" "SAVE_PATH") (JV.str "/")) (<- JR.call l_workAreaJPanel "getName_0" #[])) (<- JR.getField this "JAVAEXTENSION"))])
        let mut l_document : JV := (<- JR.call l_workAreaJPanel "toDocument_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Export: ") (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "toString_1" #[l_document])), this, (JV.str "exportJMenuItem1ActionPerformed")])
        let _ := (<- JR.call (<- JR.getField this "xslHelper") "export_3" #[l_file, (<- JR.concat (<- JR.concat (<- JR.getStatic "MyFrame" "TEMPLATE_EXPORT_PATH") (JV.str "/")) (<- JR.getField this "JAVA_TEMPLATE")), l_document])
        pure ()
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            if JR.truth (<- JR.callStatic "LOGGING" "contains_1" #[(<- JR.getStatic "LOGGING" "MENUEVENT")]) then
                let _ := (<- JR.call (<- JR.getField this "guiLog") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "export"), l_e])
                pure ()
            pure ()
        else
            throw jex7
    pure JV.null


def m_save_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_workAreaJPanel : JV := (<- JR.call (<- JR.getField this "jTabbedPane") "getSelectedComponent_0" #[])
        let _ := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "save_2" #[(<- JR.new "File" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.getStatic "MyFrame" "SAVE_PATH") (JV.str "/")) (<- JR.call l_workAreaJPanel "getName_0" #[])) (<- JR.getField this "SAVEEXTENSION"))]), (<- JR.call l_workAreaJPanel "toDocument_0" #[])])
        pure ()
    catch jex8 =>
        if (<- JR.isInstanceOfAny jex8 #["Exception"]) then
            let mut l_e : JV := jex8
            if JR.truth (<- JR.callStatic "LOGGING" "contains_1" #[(<- JR.getStatic "LOGGING" "MENUEVENT")]) then
                let _ := (<- JR.call (<- JR.getField this "guiLog") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "SAVE"), l_e])
                pure ()
            pure ()
        else
            throw jex8
    pure JV.null


def m_onHashMap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_angleIncrementInteger : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.callStatic "Integer" "valueOf_1" #[(JV.int 0)])])
    let mut l_totalRotationInteger : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.callStatic "Integer" "valueOf_1" #[(JV.int 1)])])
    let _ := (<- JR.call (<- JR.call this "getSelectedWorkArea_0" #[]) "autoRotate_2" #[(<- JR.call l_angleIncrementInteger "intValue_0" #[]), (<- JR.call l_totalRotationInteger "intValue_0" #[])])
    pure JV.null


def m_getSelectedWorkArea_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "jTabbedPane") "getSelectedComponent_0" #[])


def m_updateSelectedWorkArea_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_numberOfTabs : JV := (JR.asI (<- JR.call (<- JR.getField this "jTabbedPane") "getTabCount_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_numberOfTabs)) then break
            let mut l_workAreaJPanel : JV := (<- JR.call (<- JR.getField this "jTabbedPane") "getComponentAt_1" #[l_index])
            let _ := (<- JR.call l_workAreaJPanel "deselect_0" #[])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_workAreaJPanel : JV := (<- JR.call (<- JR.getField this "jTabbedPane") "getSelectedComponent_0" #[])
    if JR.truth (<- JR.ne l_workAreaJPanel JV.null) then
        let _ := (<- JR.call l_workAreaJPanel "select_0" #[])
        pure ()
    pure JV.null


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_newCanvasInterface : JV := (JR.arg jargs 0)
    try
        JR.setStatic "MyFrame" "numberOfWorkAreas" (JR.inc (<- JR.getStatic "MyFrame" "numberOfWorkAreas"))
        if JR.truth (<- JR.eq (<- JR.getStatic "MyFrame" "numberOfWorkAreas") (<- JR.getStatic "MyFrame" "MAXWORKAREAS")) then
            throw (<- JR.new "Exception" #[])
        let _ := (<- JR.call (<- JR.getField this "jTabbedPane") "addTab_2" #[(<- JR.call l_newCanvasInterface "getName_0" #[]), l_newCanvasInterface])
        let _ := (<- JR.call (<- JR.getField this "jTabbedPane") "setSelectedComponent_1" #[l_newCanvasInterface])
        let mut l_animationThread : JV := (<- JR.new "Thread" #[l_newCanvasInterface])
        let _ := (<- JR.call l_animationThread "start_0" #[])
        let _ := (<- JR.call this "updateSelectedWorkArea_0" #[])
        pure ()
    catch jex9 =>
        if (<- JR.isInstanceOfAny jex9 #["Exception"]) then
            let mut l_e : JV := jex9
            if JR.truth (<- JR.callStatic "LOGGING" "contains_1" #[(<- JR.getStatic "LOGGING" "GRAPHICSCREATION")]) then
                let _ := (<- JR.call (<- JR.getField this "guiLog") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "addNewCanvas"), l_e])
                pure ()
            pure ()
        else
            throw jex9
    pure JV.null


def m_keyPressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getSelectedWorkArea_0" #[]) "keyPressed_1" #[l_keyEvent])
    pure JV.null


def m_keyReleased_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_keyTyped_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callStatic "AngleFactory" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "init_0" #[])
        let _ := (<- JR.call (<- JR.new "MyFrame" #[]) "show_0" #[])
        pure ()
    catch jex10 =>
        if (<- JR.isInstanceOfAny jex10 #["Exception"]) then
            let mut l_e : JV := jex10
            let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField (<- JR.callStatic "CommonStrings" "getInstance_0" #[]) "EXCEPTION"), JV.null, (JV.str "main"), l_e])
            pure ()
        else
            throw jex10
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JFrame" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    let _ := (<- JR.callInherited this "MyFrame" "setSize_1" #[(<- JR.new "Dimension" #[(JV.int 550), (JV.int 400)])])
    let _ := (<- JR.call (<- JR.getField this "mainJPanel") "setSize_1" #[(<- JR.new "Dimension" #[(JV.int 550), (JV.int 400)])])
    let _ := (<- JR.call (<- JR.getField this "jTabbedPane") "setSize_1" #[(<- JR.new "Dimension" #[(JV.int 550), (JV.int 400)])])
    JR.setField this "fileJDialog" (<- JR.new "FileJDialog" #[])
    let _ := (<- JR.call (<- JR.getField this "fileJDialog") "addFinishedListener_1" #[this])
    JR.setField this "rotateJDialog" (<- JR.new "RotateJDialog" #[this, (JV.bool false)])
    pure this

initialize JR.registerClass {
    name := "MyFrame",
    javaName := "org.allbinary.graphics.j2me.MyFrame",
    super := "JFrame",
    interfaces := #["FileJDialogListenerInterface", "HashMapJDialogListenerInterface", "KeyListener"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("guiLog", JV.null), ("xslHelper", JV.null), ("JAVA_TEMPLATE", JV.null), ("SAVEEXTENSION", JV.null), ("JAVAEXTENSION", JV.null), ("fileJDialog", JV.null), ("rotateJDialog", JV.null), ("animateJButton", JV.null), ("autoDamageJMenuItem", JV.null), ("autoExplodeJMenuItem", JV.null), ("autoGrowJMenuItem", JV.null), ("autoRotateGenerationJMenuItem", JV.null), ("autoSheildMenuItem", JV.null), ("autoShrinkJMenuItem", JV.null), ("centerJMenuItem", JV.null), ("copyJMenuItem1", JV.null), ("exitJMenuItem", JV.null), ("explodeAllJMenuItem", JV.null), ("exportJMenuItem1", JV.null), ("fileJMenu", JV.null), ("frameJMenu", JV.null), ("generateJMenu", JV.null), ("insertAfterJMenuItem", JV.null), ("insertBeforeJMenuItem", JV.null), ("jButton1", JV.null), ("jButton2", JV.null), ("jButton3", JV.null), ("jButton4", JV.null), ("jButton41", JV.null), ("jButton5", JV.null), ("jMenu1", JV.null), ("jMenuItem1", JV.null), ("jPanel1", JV.null), ("jTabbedPane", JV.null), ("jToolBar1", JV.null), ("mainJPanel", JV.null), ("menuJMenuBar", JV.null), ("newJMenuItem", JV.null), ("nextFrameJMenuItem", JV.null), ("objectJMenu", JV.null), ("openJButton", JV.null), ("openJMenuItem", JV.null), ("playJButton", JV.null), ("previousFrameJMenuItem", JV.null), ("removeJMenuItem", JV.null), ("saveAsJMenuItem", JV.null), ("saveJButton", JV.null), ("saveJMenuItem", JV.null), ("statusJPanel", JV.null), ("stopJjButton", JV.null), ("viewJMenu", JV.null), ("zoomInJMenuItem", JV.null), ("zoomOutJMenuItem", JV.null)],
    statics := #[("MAXWORKAREAS", (JR.asI (JV.int 10))), ("numberOfWorkAreas", (JR.asI (JV.int 0))), ("PATH", (JV.str "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication")), ("SAVE_PATH", JV.null), ("TEMPLATE_EXPORT_PATH", JV.null), ("statusJLabel", JV.null)],
    methods := #[
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("explodeAllJMenuItemMousePressed_1", #["MouseEvent"], false, m_explodeAllJMenuItemMousePressed_1), 
        ("autoExplodeJMenuItemMousePressed_1", #["MouseEvent"], false, m_autoExplodeJMenuItemMousePressed_1), 
        ("stopJjButtonMousePressed_1", #["MouseEvent"], false, m_stopJjButtonMousePressed_1), 
        ("playJButtonMousePressed_1", #["MouseEvent"], false, m_playJButtonMousePressed_1), 
        ("autoRotateGenerationJMenuItemMousePressed_1", #["MouseEvent"], false, m_autoRotateGenerationJMenuItemMousePressed_1), 
        ("zoomOutJMenuItemMousePressed_1", #["MouseEvent"], false, m_zoomOutJMenuItemMousePressed_1), 
        ("zoomInJMenuItemMousePressed_1", #["MouseEvent"], false, m_zoomInJMenuItemMousePressed_1), 
        ("openJMenuItemActionPerformed_1", #["ActionEvent"], false, m_openJMenuItemActionPerformed_1), 
        ("exportJMenuItem1ActionPerformed_1", #["ActionEvent"], false, m_exportJMenuItem1ActionPerformed_1), 
        ("saveJMenuItemMousePressed_1", #["MouseEvent"], false, m_saveJMenuItemMousePressed_1), 
        ("jTabbedPaneStateChanged_1", #["ChangeEvent"], false, m_jTabbedPaneStateChanged_1), 
        ("frameJMenuActionPerformed_1", #["ActionEvent"], false, m_frameJMenuActionPerformed_1), 
        ("exitJMenuItemActionPerformed_1", #["ActionEvent"], false, m_exitJMenuItemActionPerformed_1), 
        ("newJMenuItemActionPerformed_1", #["ActionEvent"], false, m_newJMenuItemActionPerformed_1), 
        ("fileJMenuActionPerformed_1", #["ActionEvent"], false, m_fileJMenuActionPerformed_1), 
        ("exitForm_1", #["WindowEvent"], false, m_exitForm_1), 
        ("openJButtonActionPerformed_1", #["ActionEvent"], false, m_openJButtonActionPerformed_1), 
        ("jButton2ActionPerformed_1", #["ActionEvent"], false, m_jButton2ActionPerformed_1), 
        ("centerJMenuItemActionPerformed_1", #["ActionEvent"], false, m_centerJMenuItemActionPerformed_1), 
        ("saveJButtonActionPerformed_1", #["ActionEvent"], false, m_saveJButtonActionPerformed_1), 
        ("jButton1ActionPerformed_1", #["ActionEvent"], false, m_jButton1ActionPerformed_1), 
        ("jMenuItem1ActionPerformed_1", #["ActionEvent"], false, m_jMenuItem1ActionPerformed_1), 
        ("onFiles_1", #["FileArr"], false, m_onFiles_1), 
        ("newGraphics_0", #[], false, m_newGraphics_0), 
        ("openGraphics_0", #[], false, m_openGraphics_0), 
        ("export_0", #[], false, m_export_0), 
        ("save_0", #[], false, m_save_0), 
        ("onHashMap_1", #["HashMap"], false, m_onHashMap_1), 
        ("getSelectedWorkArea_0", #[], false, m_getSelectedWorkArea_0), 
        ("updateSelectedWorkArea_0", #[], false, m_updateSelectedWorkArea_0), 
        ("add_1", #["WorkAreaJPanelInterface"], false, m_add_1), 
        ("keyPressed_1", #["KeyEvent"], false, m_keyPressed_1), 
        ("keyReleased_1", #["KeyEvent"], false, m_keyReleased_1), 
        ("keyTyped_1", #["KeyEvent"], false, m_keyTyped_1), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MyFrame


namespace jclass_MyFrame_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_windowClosing_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "exitForm_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "WindowAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon1",
    javaName := "org.allbinary.graphics.j2me.MyFrame$1",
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

end jclass_MyFrame_jAnon1


namespace jclass_MyFrame_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "jButton2ActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon2",
    javaName := "org.allbinary.graphics.j2me.MyFrame$2",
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

end jclass_MyFrame_jAnon2


namespace jclass_MyFrame_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "saveJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon3",
    javaName := "org.allbinary.graphics.j2me.MyFrame$3",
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

end jclass_MyFrame_jAnon3


namespace jclass_MyFrame_jAnon4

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
    name := "MyFrame_jAnon4",
    javaName := "org.allbinary.graphics.j2me.MyFrame$4",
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

end jclass_MyFrame_jAnon4


namespace jclass_MyFrame_jAnon5

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "openJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon5",
    javaName := "org.allbinary.graphics.j2me.MyFrame$5",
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

end jclass_MyFrame_jAnon5


namespace jclass_MyFrame_jAnon6

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "playJButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon6",
    javaName := "org.allbinary.graphics.j2me.MyFrame$6",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MyFrame_jAnon6


namespace jclass_MyFrame_jAnon7

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "stopJjButtonMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon7",
    javaName := "org.allbinary.graphics.j2me.MyFrame$7",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MyFrame_jAnon7


namespace jclass_MyFrame_jAnon8

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_stateChanged_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "jTabbedPaneStateChanged_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ChangeListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon8",
    javaName := "org.allbinary.graphics.j2me.MyFrame$8",
    super := "ChangeListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("stateChanged_1", #["ChangeEvent"], false, m_stateChanged_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MyFrame_jAnon8


namespace jclass_MyFrame_jAnon9

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "fileJMenuActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon9",
    javaName := "org.allbinary.graphics.j2me.MyFrame$9",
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

end jclass_MyFrame_jAnon9


namespace jclass_MyFrame_jAnon10

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "newJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon10",
    javaName := "org.allbinary.graphics.j2me.MyFrame$10",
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

end jclass_MyFrame_jAnon10


namespace jclass_MyFrame_jAnon11

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "openJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon11",
    javaName := "org.allbinary.graphics.j2me.MyFrame$11",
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

end jclass_MyFrame_jAnon11


namespace jclass_MyFrame_jAnon12

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "saveJMenuItemMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon12",
    javaName := "org.allbinary.graphics.j2me.MyFrame$12",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MyFrame_jAnon12


namespace jclass_MyFrame_jAnon13

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "exportJMenuItem1ActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon13",
    javaName := "org.allbinary.graphics.j2me.MyFrame$13",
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

end jclass_MyFrame_jAnon13


namespace jclass_MyFrame_jAnon14

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "exitJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon14",
    javaName := "org.allbinary.graphics.j2me.MyFrame$14",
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

end jclass_MyFrame_jAnon14


namespace jclass_MyFrame_jAnon15

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "zoomInJMenuItemMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon15",
    javaName := "org.allbinary.graphics.j2me.MyFrame$15",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MyFrame_jAnon15


namespace jclass_MyFrame_jAnon16

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "zoomOutJMenuItemMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon16",
    javaName := "org.allbinary.graphics.j2me.MyFrame$16",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MyFrame_jAnon16


namespace jclass_MyFrame_jAnon17

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "explodeAllJMenuItemMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon17",
    javaName := "org.allbinary.graphics.j2me.MyFrame$17",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MyFrame_jAnon17


namespace jclass_MyFrame_jAnon18

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "frameJMenuActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon18",
    javaName := "org.allbinary.graphics.j2me.MyFrame$18",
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

end jclass_MyFrame_jAnon18


namespace jclass_MyFrame_jAnon19

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "centerJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon19",
    javaName := "org.allbinary.graphics.j2me.MyFrame$19",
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

end jclass_MyFrame_jAnon19


namespace jclass_MyFrame_jAnon20

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "autoExplodeJMenuItemMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon20",
    javaName := "org.allbinary.graphics.j2me.MyFrame$20",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MyFrame_jAnon20


namespace jclass_MyFrame_jAnon21

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "jMenuItem1ActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon21",
    javaName := "org.allbinary.graphics.j2me.MyFrame$21",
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

end jclass_MyFrame_jAnon21


namespace jclass_MyFrame_jAnon22

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "autoRotateGenerationJMenuItemMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyFrame_jAnon22",
    javaName := "org.allbinary.graphics.j2me.MyFrame$22",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MyFrame_jAnon22


