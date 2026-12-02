-- Generated Code Do Not Modify
-- package org.allbinary.image.gui
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageToolJFrame

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "analysisActionJDialog" (<- JR.new "JDialog" #[])
    JR.setField this "titleJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "colorRangeJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "redJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "minJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "maxJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "greenJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "blueJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "minRedJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "maxRedJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "maxGreenJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "minBlueJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "maxBlueJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "okJButton" (<- JR.new "JButton" #[])
    JR.setField this "minGreenJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "jPanel1" (<- JR.new "JPanel" #[])
    JR.setField this "mainJMenuBar" (<- JR.new "JMenuBar" #[])
    JR.setField this "fileJMenu" (<- JR.new "JMenu" #[])
    JR.setField this "openImageJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "processingJMenu" (<- JR.new "JMenu" #[])
    JR.setField this "analyzeJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "generateSpriteSplitterMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "generateRotationMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "generateMirrorSpriteMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "generateRotationSpriteJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "createStripImageJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "mirrorJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "scaleImagesJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "canvasImagesJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "createIconImagesJMenuItem" (<- JR.new "JMenuItem" #[])
    let _ := (<- JR.call (<- JR.getField this "analysisActionJDialog") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 350), (JV.int 250)])])
    let _ := (<- JR.call (<- JR.getField this "titleJLabel") "setText_1" #[(JV.str "              Color At Action Options            ")])
    let _ := (<- JR.call (<- JR.getField this "colorRangeJLabel") "setText_1" #[(JV.str "Color Range")])
    let _ := (<- JR.call (<- JR.getField this "redJLabel") "setText_1" #[(JV.str "Red:")])
    let _ := (<- JR.call (<- JR.getField this "minJLabel") "setText_1" #[(JV.str "Minimum")])
    let _ := (<- JR.call (<- JR.getField this "maxJLabel") "setText_1" #[(JV.str "Maximum")])
    let _ := (<- JR.call (<- JR.getField this "greenJLabel") "setText_1" #[(JV.str "Green:")])
    let _ := (<- JR.call (<- JR.getField this "blueJLabel") "setText_1" #[(JV.str "Blue:")])
    let _ := (<- JR.call (<- JR.getField this "okJButton") "setText_1" #[(JV.str "OK")])
    let _ := (<- JR.call (<- JR.getField this "okJButton") "addActionListener_1" #[(<- JR.newWith "ImageToolJFrame_jAnon1" this #[] #[])])
    let mut l_analysisActionJDialogLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.call (<- JR.getField this "analysisActionJDialog") "getContentPane_0" #[])])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "analysisActionJDialog") "getContentPane_0" #[]) "setLayout_1" #[l_analysisActionJDialogLayout])
    let _ := (<- JR.call l_analysisActionJDialogLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createSequentialGroup_0" #[]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_1" #[(<- JR.getField this "blueJLabel")]) "add_1" #[(<- JR.getField this "greenJLabel")]) "add_1" #[(<- JR.getField this "redJLabel")]) "add_1" #[(<- JR.getField this "colorRangeJLabel")])]) "add_3" #[(JV.int 29), (JV.int 29), (JV.int 29)]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_5" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "TRAILING"), (<- JR.getField this "minJLabel"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (JV.int 58), (<- JR.getStatic "Short" "MAX_VALUE")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "TRAILING"), (JV.bool false)]) "add_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING"), (<- JR.getField this "minBlueJTextField")]) "add_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING"), (<- JR.getField this "minGreenJTextField")]) "add_5" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING"), (<- JR.getField this "minRedJTextField"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (JV.int 42), (<- JR.getStatic "Short" "MAX_VALUE")]) "add_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING"), (<- JR.getField this "okJButton")])])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "LayoutStyle") "RELATED")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "TRAILING")]) "add_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING"), (<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createSequentialGroup_0" #[]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "TRAILING"), (JV.bool false)]) "add_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING"), (<- JR.getField this "maxRedJTextField")]) "add_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING"), (<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createSequentialGroup_0" #[]) "add_3" #[(JV.int 1), (JV.int 1), (JV.int 1)]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_1" #[(<- JR.getField this "maxBlueJTextField")]) "add_4" #[(<- JR.getField this "maxGreenJTextField"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE"), (JV.int 43), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE")])])])]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "LayoutStyle") "RELATED"), (JV.int 17), (<- JR.getStatic "Short" "MAX_VALUE")])]) "add_5" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING"), (<- JR.getField this "maxJLabel"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (JV.int 61), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addContainerGap_0" #[])]) "add_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "TRAILING"), (<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createSequentialGroup_0" #[]) "add_1" #[(<- JR.getField this "titleJLabel")]) "add_3" #[(JV.int 25), (JV.int 25), (JV.int 25)])])])])])
    let _ := (<- JR.call l_analysisActionJDialogLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createSequentialGroup_0" #[]) "add_1" #[(<- JR.getField this "titleJLabel")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "LayoutStyle") "RELATED")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "BASELINE")]) "add_1" #[(<- JR.getField this "minJLabel")]) "add_1" #[(<- JR.getField this "colorRangeJLabel")]) "add_1" #[(<- JR.getField this "maxJLabel")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "LayoutStyle") "RELATED")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "TRAILING")]) "add_1" #[(<- JR.getField this "redJLabel")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "BASELINE")]) "add_4" #[(<- JR.getField this "minRedJTextField"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE")]) "add_4" #[(<- JR.getField this "maxRedJTextField"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE")])])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "LayoutStyle") "RELATED")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "TRAILING")]) "add_1" #[(<- JR.getField this "greenJLabel")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "BASELINE")]) "add_4" #[(<- JR.getField this "minGreenJTextField"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE")]) "add_4" #[(<- JR.getField this "maxGreenJTextField"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE")])])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "LayoutStyle") "RELATED")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "TRAILING")]) "add_1" #[(<- JR.getField this "blueJLabel")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_analysisActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "BASELINE")]) "add_4" #[(<- JR.getField this "minBlueJTextField"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE")]) "add_4" #[(<- JR.getField this "maxBlueJTextField"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE")])])]) "add_3" #[(JV.int 16), (JV.int 16), (JV.int 16)]) "add_1" #[(<- JR.getField this "okJButton")]) "addContainerGap_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.callInherited this "ImageToolJFrame" "setDefaultCloseOperation_1" #[(<- JR.getStatic "WindowConstants" "EXIT_ON_CLOSE")])
    let _ := (<- JR.call (<- JR.callInherited this "ImageToolJFrame" "getContentPane_0" #[]) "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "jPanel1") "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.callInherited this "ImageToolJFrame" "getContentPane_0" #[]) "add_1" #[(<- JR.getField this "jPanel1")])
    let _ := (<- JR.call (<- JR.getField this "fileJMenu") "setText_1" #[(JV.str "File")])
    let _ := (<- JR.call (<- JR.getField this "fileJMenu") "addActionListener_1" #[(<- JR.newWith "ImageToolJFrame_jAnon2" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "openImageJMenuItem") "setText_1" #[(JV.str "Open")])
    let _ := (<- JR.call (<- JR.getField this "openImageJMenuItem") "addActionListener_1" #[(<- JR.newWith "ImageToolJFrame_jAnon3" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "fileJMenu") "add_1" #[(<- JR.getField this "openImageJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "mainJMenuBar") "add_1" #[(<- JR.getField this "fileJMenu")])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "setText_1" #[(JV.str "Processing")])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "addActionListener_1" #[(<- JR.newWith "ImageToolJFrame_jAnon4" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "analyzeJMenuItem") "setText_1" #[(JV.str "Image Analyze")])
    let _ := (<- JR.call (<- JR.getField this "analyzeJMenuItem") "addActionListener_1" #[(<- JR.newWith "ImageToolJFrame_jAnon5" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "add_1" #[(<- JR.getField this "analyzeJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "generateMirrorSpriteMenuItem") "setText_1" #[(JV.str "Mirror Sprite Generator")])
    let _ := (<- JR.call (<- JR.getField this "generateMirrorSpriteMenuItem") "addActionListener_1" #[(<- JR.newWith "ImageToolJFrame_jAnon6" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "add_1" #[(<- JR.getField this "generateMirrorSpriteMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "generateRotationSpriteJMenuItem") "setText_1" #[(JV.str "Rotation Sprite Generator")])
    let _ := (<- JR.call (<- JR.getField this "generateRotationSpriteJMenuItem") "addActionListener_1" #[(<- JR.newWith "ImageToolJFrame_jAnon7" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "add_1" #[(<- JR.getField this "generateRotationSpriteJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "generateSpriteSplitterMenuItem") "setText_1" #[(JV.str "Sprite Splitter Generator")])
    let _ := (<- JR.call (<- JR.getField this "generateSpriteSplitterMenuItem") "addActionListener_1" #[(<- JR.newWith "ImageToolJFrame_jAnon8" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "add_1" #[(<- JR.getField this "generateSpriteSplitterMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "generateRotationMenuItem") "setText_1" #[(JV.str "Rotate Image Generator")])
    let _ := (<- JR.call (<- JR.getField this "generateRotationMenuItem") "addActionListener_1" #[(<- JR.newWith "ImageToolJFrame_jAnon9" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "add_1" #[(<- JR.getField this "generateRotationMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "createStripImageJMenuItem") "setText_1" #[(JV.str "Multi Image Unifier")])
    let _ := (<- JR.call (<- JR.getField this "createStripImageJMenuItem") "addActionListener_1" #[(<- JR.newWith "ImageToolJFrame_jAnon10" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "add_1" #[(<- JR.getField this "createStripImageJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "mirrorJMenuItem") "setText_1" #[(JV.str "Mirror Image(s)")])
    let _ := (<- JR.call (<- JR.getField this "mirrorJMenuItem") "addActionListener_1" #[(<- JR.newWith "ImageToolJFrame_jAnon11" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "add_1" #[(<- JR.getField this "mirrorJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "scaleImagesJMenuItem") "setText_1" #[(JV.str "Scale Image(s)")])
    let _ := (<- JR.call (<- JR.getField this "scaleImagesJMenuItem") "addActionListener_1" #[(<- JR.newWith "ImageToolJFrame_jAnon12" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "add_1" #[(<- JR.getField this "scaleImagesJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "canvasImagesJMenuItem") "setText_1" #[(JV.str "Canvas Image(s)")])
    let _ := (<- JR.call (<- JR.getField this "canvasImagesJMenuItem") "addActionListener_1" #[(<- JR.newWith "ImageToolJFrame_jAnon13" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "add_1" #[(<- JR.getField this "canvasImagesJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "createIconImagesJMenuItem") "setText_1" #[(JV.str "Create Icon Image(s)")])
    let _ := (<- JR.call (<- JR.getField this "createIconImagesJMenuItem") "addActionListener_1" #[(<- JR.newWith "ImageToolJFrame_jAnon14" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "processingJMenu") "add_1" #[(<- JR.getField this "createIconImagesJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "mainJMenuBar") "add_1" #[(<- JR.getField this "processingJMenu")])
    let _ := (<- JR.callInherited this "ImageToolJFrame" "setJMenuBar_1" #[(<- JR.getField this "mainJMenuBar")])
    let _ := (<- JR.callInherited this "ImageToolJFrame" "pack_0" #[])
    pure JV.null


def m_createStripImageJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let mut l_imageUnifierJPanel : JV := (<- JR.new "ImageUnifierJPanel" #[(<- JR.getField this "imageProcessorInput")])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "removeAll_0" #[])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "add_1" #[l_imageUnifierJPanel])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "updateUI_0" #[])
        JR.setStatic "ImageToolJFrame" "imageProcessorInputCompositeInterface" l_imageUnifierJPanel
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "createStripImageJMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_okJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Starting"), this, (JV.str "okJButtonActionPerformed")])
        let mut l_imageAnalysisResultsArray : JV := (<- JR.call (<- JR.callStatic "ImageAnalysis" "getInstance_0" #[]) "process_2" #[(<- JR.call (<- JR.getField this "imageProcessorInput") "getBufferedImageArray_0" #[]), (<- JR.call this "getColorRangeInterface_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "removeAll_0" #[])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "add_1" #[(<- JR.new "ImageAnalysisResultsJPanel" #[l_imageAnalysisResultsArray])])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "updateUI_0" #[])
        let _ := (<- JR.call (<- JR.getField this "analysisActionJDialog") "setVisible_1" #[(JV.bool false)])
        JR.setStatic "ImageToolJFrame" "imageProcessorInputCompositeInterface" JV.null
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "okJButtonActionPerformed"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_processingJMenuActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_openImageJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Starting"), this, (JV.str "openImageJMenuItemActionPerformed")])
        let _ := (<- JR.call (<- JR.getField this "fileJDialog") "setVisible_1" #[(JV.bool true)])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "openImageJMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_onFiles_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_files : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (JV.str "Reading ") (<- JR.alen l_files)) (JV.str " files.")), this, (JV.str "onFiles")])
        let _ := (<- JR.callStatic "Arrays" "sort_2" #[l_files, (<- JR.newWith "ImageToolJFrame_jAnon15" this #[] #[])])
        let mut l_bufferedImageArray : JV := (<- JR.newArray "L" 1 #[(<- JR.alen l_files)])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_files))) then break
                JR.aset l_bufferedImageArray l_index (<- JR.callStatic "ImageIO" "read_1" #[(<- JR.aget l_files l_index)])
                if JR.truth (<- JR.eq (<- JR.aget l_bufferedImageArray l_index) JV.null) then
                    throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Unable to read file: ") (<- JR.call (<- JR.aget l_files l_index) "getPath_0" #[]))])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        JR.setField this "imageProcessorInput" (<- JR.new "ImageProcessorInput" #[l_files, l_bufferedImageArray])
        let _ := (<- JR.call (<- JR.getField this "fileJDialog") "setVisible_1" #[(JV.bool false)])
        if JR.truth (<- JR.ne (<- JR.getStatic "ImageToolJFrame" "imageProcessorInputCompositeInterface") JV.null) then
            let _ := (<- JR.call (<- JR.getStatic "ImageToolJFrame" "imageProcessorInputCompositeInterface") "setImageProcessorInput_1" #[(<- JR.getField this "imageProcessorInput")])
            pure ()
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "onFiles"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def m_fileJMenuActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_analyzeJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Starting"), this, (JV.str "analyzeJMenuItemActionPerformed")])
        let _ := (<- JR.call (<- JR.getField this "analysisActionJDialog") "setVisible_1" #[(JV.bool true)])
        pure ()
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "analyzeJMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex5
    pure JV.null


def m_generateRotationSpriteJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Starting"), this, (JV.str "generateRotationSpriteJMenuItemActionPerformed")])
        let mut l_spriteImageJPanel : JV := (<- JR.new "RotationSpriteImageJPanel" #[(<- JR.getField this "imageProcessorInput")])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "removeAll_0" #[])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "add_1" #[l_spriteImageJPanel])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "updateUI_0" #[])
        JR.setStatic "ImageToolJFrame" "imageProcessorInputCompositeInterface" l_spriteImageJPanel
        pure ()
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "generateRotationSpriteJMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex6
    pure JV.null


def m_generateSpriteSplitterMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Starting"), this, (JV.str "generateRotationSpriteJMenuItemActionPerformed")])
        let mut l_imageJPanel : JV := (<- JR.new "SpriteSplitterImageJPanel" #[(<- JR.getField this "imageProcessorInput")])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "removeAll_0" #[])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "add_1" #[l_imageJPanel])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "updateUI_0" #[])
        JR.setStatic "ImageToolJFrame" "imageProcessorInputCompositeInterface" l_imageJPanel
        pure ()
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "generateRotationMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex7
    pure JV.null


def m_generateRotationMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Starting"), this, (JV.str "generateRotationSpriteJMenuItemActionPerformed")])
        let mut l_rotationImageJPanel : JV := (<- JR.new "RotationImageJPanel" #[(<- JR.getField this "imageProcessorInput")])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "removeAll_0" #[])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "add_1" #[l_rotationImageJPanel])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "updateUI_0" #[])
        JR.setStatic "ImageToolJFrame" "imageProcessorInputCompositeInterface" l_rotationImageJPanel
        pure ()
    catch jex8 =>
        if (<- JR.isInstanceOfAny jex8 #["Exception"]) then
            let mut l_e : JV := jex8
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "generateRotationMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex8
    pure JV.null


def m_scaleImagesJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "scaleImagesJMenuItemActionPerformed")])
        let mut l_resizeImageJPanel : JV := (<- JR.new "ResizeImageJPanel" #[(<- JR.getField this "imageProcessorInput")])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "removeAll_0" #[])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "add_1" #[l_resizeImageJPanel])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "updateUI_0" #[])
        JR.setStatic "ImageToolJFrame" "imageProcessorInputCompositeInterface" l_resizeImageJPanel
        pure ()
    catch jex9 =>
        if (<- JR.isInstanceOfAny jex9 #["Exception"]) then
            let mut l_e : JV := jex9
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "scaleImagesJMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex9
    pure JV.null


def m_createIconsJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "createIconsJMenuItemActionPerformed")])
        let mut l_createIconImagesJPanel : JV := (<- JR.new "CreateIconImagesJPanel" #[(<- JR.getField this "imageProcessorInput")])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "removeAll_0" #[])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "add_1" #[l_createIconImagesJPanel])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "updateUI_0" #[])
        JR.setStatic "ImageToolJFrame" "imageProcessorInputCompositeInterface" l_createIconImagesJPanel
        pure ()
    catch jex10 =>
        if (<- JR.isInstanceOfAny jex10 #["Exception"]) then
            let mut l_e : JV := jex10
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "scaleImagesJMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex10
    pure JV.null


def m_canvasImagesJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "canvasImagesJMenuItemActionPerformed")])
        let mut l_resizeImageJPanel : JV := (<- JR.new "CanvasImageJPanel" #[(<- JR.getField this "imageProcessorInput")])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "removeAll_0" #[])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "add_1" #[l_resizeImageJPanel])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "updateUI_0" #[])
        JR.setStatic "ImageToolJFrame" "imageProcessorInputCompositeInterface" l_resizeImageJPanel
        pure ()
    catch jex11 =>
        if (<- JR.isInstanceOfAny jex11 #["Exception"]) then
            let mut l_e : JV := jex11
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "scaleImagesJMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex11
    pure JV.null


def m_generateMirrorSpriteMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Starting"), this, (JV.str "generateMirrorSpriteJMenuItemActionPerformed")])
        let mut l_spriteImageJPanel : JV := (<- JR.new "MirrorSpriteImageJPanel" #[(<- JR.getField this "imageProcessorInput")])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "removeAll_0" #[])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "add_1" #[l_spriteImageJPanel])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "updateUI_0" #[])
        JR.setStatic "ImageToolJFrame" "imageProcessorInputCompositeInterface" l_spriteImageJPanel
        pure ()
    catch jex12 =>
        if (<- JR.isInstanceOfAny jex12 #["Exception"]) then
            let mut l_e : JV := jex12
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "generateMirrorSpriteJMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex12
    pure JV.null


def m_mirrorJMenuItemActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Starting"), this, (JV.str "generateMirrorJMenuItemActionPerformed")])
        let mut l_mirrorImageJPanel : JV := (<- JR.new "MirrorImageJPanel" #[(<- JR.getField this "imageProcessorInput")])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "removeAll_0" #[])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "add_1" #[l_mirrorImageJPanel])
        let _ := (<- JR.call (<- JR.getField this "jPanel1") "updateUI_0" #[])
        JR.setStatic "ImageToolJFrame" "imageProcessorInputCompositeInterface" l_mirrorImageJPanel
        pure ()
    catch jex13 =>
        if (<- JR.isInstanceOfAny jex13 #["Exception"]) then
            let mut l_e : JV := jex13
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "generateMirrorJMenuItemActionPerformed"), l_e])
            pure ()
        else
            throw jex13
    pure JV.null


def m_getColorRangeInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_colorRangeInterface : JV := (<- JR.new "ColorRange" #[])
    let _ := (<- JR.call l_colorRangeInterface "setMinRed_1" #[(<- JR.call (<- JR.new "Integer" #[(<- JR.call (<- JR.call this "getMinRedJTextField_0" #[]) "getText_0" #[])]) "intValue_0" #[])])
    let _ := (<- JR.call l_colorRangeInterface "setMaxRed_1" #[(<- JR.call (<- JR.new "Integer" #[(<- JR.call (<- JR.call this "getMaxRedJTextField_0" #[]) "getText_0" #[])]) "intValue_0" #[])])
    let _ := (<- JR.call l_colorRangeInterface "setMinGreen_1" #[(<- JR.call (<- JR.new "Integer" #[(<- JR.call (<- JR.call this "getMinGreenJTextField_0" #[]) "getText_0" #[])]) "intValue_0" #[])])
    let _ := (<- JR.call l_colorRangeInterface "setMaxGreen_1" #[(<- JR.call (<- JR.new "Integer" #[(<- JR.call (<- JR.call this "getMaxGreenJTextField_0" #[]) "getText_0" #[])]) "intValue_0" #[])])
    let _ := (<- JR.call l_colorRangeInterface "setMinBlue_1" #[(<- JR.call (<- JR.new "Integer" #[(<- JR.call (<- JR.call this "getMinBlueJTextField_0" #[]) "getText_0" #[])]) "intValue_0" #[])])
    let _ := (<- JR.call l_colorRangeInterface "setMaxBlue_1" #[(<- JR.call (<- JR.new "Integer" #[(<- JR.call (<- JR.call this "getMaxBlueJTextField_0" #[]) "getText_0" #[])]) "intValue_0" #[])])
    return l_colorRangeInterface


def m_getMaxBlueJTextField_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "maxBlueJTextField")


def m_setMaxBlueJTextField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxBlueJTextField : JV := (JR.arg jargs 0)
    JR.setField this "maxBlueJTextField" (<- JR.getField this "maxBlueJTextField")
    pure JV.null


def m_getMaxGreenJTextField_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "maxGreenJTextField")


def m_setMaxGreenJTextField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxGreenJTextField : JV := (JR.arg jargs 0)
    JR.setField this "maxGreenJTextField" (<- JR.getField this "maxGreenJTextField")
    pure JV.null


def m_getMaxRedJTextField_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "maxRedJTextField")


def m_setMaxRedJTextField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxRedJTextField : JV := (JR.arg jargs 0)
    JR.setField this "maxRedJTextField" (<- JR.getField this "maxRedJTextField")
    pure JV.null


def m_getMinBlueJTextField_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "minBlueJTextField")


def m_setMinBlueJTextField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_minBlueJTextField : JV := (JR.arg jargs 0)
    JR.setField this "minBlueJTextField" (<- JR.getField this "minBlueJTextField")
    pure JV.null


def m_getMinGreenJTextField_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "minGreenJTextField")


def m_setMinGreenJTextField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_minGreenJTextField : JV := (JR.arg jargs 0)
    JR.setField this "minGreenJTextField" (<- JR.getField this "minGreenJTextField")
    pure JV.null


def m_getMinRedJTextField_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "minRedJTextField")


def m_setMinRedJTextField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_minRedJTextField : JV := (JR.arg jargs 0)
    JR.setField this "minRedJTextField" (<- JR.getField this "minRedJTextField")
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JFrame" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    let mut l_commonPhoneStrings : JV := (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[])
    let _ := (<- JR.callInherited this "ImageToolJFrame" "setSize_2" #[(JV.int 640), (JV.int 480)])
    let _ := (<- JR.call (<- JR.call this "getMaxRedJTextField_0" #[]) "setText_1" #[(JV.str "255")])
    let _ := (<- JR.call (<- JR.call this "getMaxGreenJTextField_0" #[]) "setText_1" #[(JV.str "255")])
    let _ := (<- JR.call (<- JR.call this "getMaxBlueJTextField_0" #[]) "setText_1" #[(JV.str "255")])
    let _ := (<- JR.call (<- JR.call this "getMinRedJTextField_0" #[]) "setText_1" #[(<- JR.getField l_commonPhoneStrings "ZERO")])
    let _ := (<- JR.call (<- JR.call this "getMinGreenJTextField_0" #[]) "setText_1" #[(<- JR.getField l_commonPhoneStrings "ZERO")])
    let _ := (<- JR.call (<- JR.call this "getMinBlueJTextField_0" #[]) "setText_1" #[(<- JR.getField l_commonPhoneStrings "ZERO")])
    JR.setField this "fileJDialog" (<- JR.new "FileJDialog" #[])
    let _ := (<- JR.call (<- JR.getField this "fileJDialog") "addFinishedListener_1" #[this])
    pure this

initialize JR.registerClass {
    name := "ImageToolJFrame",
    javaName := "org.allbinary.image.gui.ImageToolJFrame",
    super := "JFrame",
    interfaces := #["FileJDialogListenerInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("fileJDialog", JV.null), ("imageProcessorInput", JV.null), ("analysisActionJDialog", JV.null), ("analyzeJMenuItem", JV.null), ("blueJLabel", JV.null), ("colorRangeJLabel", JV.null), ("createStripImageJMenuItem", JV.null), ("fileJMenu", JV.null), ("generateSpriteSplitterMenuItem", JV.null), ("generateRotationMenuItem", JV.null), ("generateMirrorSpriteMenuItem", JV.null), ("generateRotationSpriteJMenuItem", JV.null), ("greenJLabel", JV.null), ("jPanel1", JV.null), ("mainJMenuBar", JV.null), ("maxBlueJTextField", JV.null), ("maxGreenJTextField", JV.null), ("maxJLabel", JV.null), ("maxRedJTextField", JV.null), ("minBlueJTextField", JV.null), ("minGreenJTextField", JV.null), ("minJLabel", JV.null), ("minRedJTextField", JV.null), ("mirrorJMenuItem", JV.null), ("okJButton", JV.null), ("openImageJMenuItem", JV.null), ("processingJMenu", JV.null), ("redJLabel", JV.null), ("scaleImagesJMenuItem", JV.null), ("canvasImagesJMenuItem", JV.null), ("createIconImagesJMenuItem", JV.null), ("titleJLabel", JV.null)],
    statics := #[("imageProcessorInputCompositeInterface", JV.null)],
    methods := #[
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("createStripImageJMenuItemActionPerformed_1", #["ActionEvent"], false, m_createStripImageJMenuItemActionPerformed_1), 
        ("okJButtonActionPerformed_1", #["ActionEvent"], false, m_okJButtonActionPerformed_1), 
        ("processingJMenuActionPerformed_1", #["ActionEvent"], false, m_processingJMenuActionPerformed_1), 
        ("openImageJMenuItemActionPerformed_1", #["ActionEvent"], false, m_openImageJMenuItemActionPerformed_1), 
        ("onFiles_1", #["FileArr"], false, m_onFiles_1), 
        ("fileJMenuActionPerformed_1", #["ActionEvent"], false, m_fileJMenuActionPerformed_1), 
        ("analyzeJMenuItemActionPerformed_1", #["ActionEvent"], false, m_analyzeJMenuItemActionPerformed_1), 
        ("generateRotationSpriteJMenuItemActionPerformed_1", #["ActionEvent"], false, m_generateRotationSpriteJMenuItemActionPerformed_1), 
        ("generateSpriteSplitterMenuItemActionPerformed_1", #["ActionEvent"], false, m_generateSpriteSplitterMenuItemActionPerformed_1), 
        ("generateRotationMenuItemActionPerformed_1", #["ActionEvent"], false, m_generateRotationMenuItemActionPerformed_1), 
        ("scaleImagesJMenuItemActionPerformed_1", #["ActionEvent"], false, m_scaleImagesJMenuItemActionPerformed_1), 
        ("createIconsJMenuItemActionPerformed_1", #["ActionEvent"], false, m_createIconsJMenuItemActionPerformed_1), 
        ("canvasImagesJMenuItemActionPerformed_1", #["ActionEvent"], false, m_canvasImagesJMenuItemActionPerformed_1), 
        ("generateMirrorSpriteMenuItemActionPerformed_1", #["ActionEvent"], false, m_generateMirrorSpriteMenuItemActionPerformed_1), 
        ("mirrorJMenuItemActionPerformed_1", #["ActionEvent"], false, m_mirrorJMenuItemActionPerformed_1), 
        ("getColorRangeInterface_0", #[], false, m_getColorRangeInterface_0), 
        ("getMaxBlueJTextField_0", #[], false, m_getMaxBlueJTextField_0), 
        ("setMaxBlueJTextField_1", #["JTextField"], false, m_setMaxBlueJTextField_1), 
        ("getMaxGreenJTextField_0", #[], false, m_getMaxGreenJTextField_0), 
        ("setMaxGreenJTextField_1", #["JTextField"], false, m_setMaxGreenJTextField_1), 
        ("getMaxRedJTextField_0", #[], false, m_getMaxRedJTextField_0), 
        ("setMaxRedJTextField_1", #["JTextField"], false, m_setMaxRedJTextField_1), 
        ("getMinBlueJTextField_0", #[], false, m_getMinBlueJTextField_0), 
        ("setMinBlueJTextField_1", #["JTextField"], false, m_setMinBlueJTextField_1), 
        ("getMinGreenJTextField_0", #[], false, m_getMinGreenJTextField_0), 
        ("setMinGreenJTextField_1", #["JTextField"], false, m_setMinGreenJTextField_1), 
        ("getMinRedJTextField_0", #[], false, m_getMinRedJTextField_0), 
        ("setMinRedJTextField_1", #["JTextField"], false, m_setMinRedJTextField_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageToolJFrame


namespace jclass_ImageToolJFrame_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "okJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageToolJFrame_jAnon1",
    javaName := "org.allbinary.image.gui.ImageToolJFrame$1",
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

end jclass_ImageToolJFrame_jAnon1


namespace jclass_ImageToolJFrame_jAnon2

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
    name := "ImageToolJFrame_jAnon2",
    javaName := "org.allbinary.image.gui.ImageToolJFrame$2",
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

end jclass_ImageToolJFrame_jAnon2


namespace jclass_ImageToolJFrame_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "openImageJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageToolJFrame_jAnon3",
    javaName := "org.allbinary.image.gui.ImageToolJFrame$3",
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

end jclass_ImageToolJFrame_jAnon3


namespace jclass_ImageToolJFrame_jAnon4

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "processingJMenuActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageToolJFrame_jAnon4",
    javaName := "org.allbinary.image.gui.ImageToolJFrame$4",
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

end jclass_ImageToolJFrame_jAnon4


namespace jclass_ImageToolJFrame_jAnon5

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "analyzeJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageToolJFrame_jAnon5",
    javaName := "org.allbinary.image.gui.ImageToolJFrame$5",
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

end jclass_ImageToolJFrame_jAnon5


namespace jclass_ImageToolJFrame_jAnon6

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "generateMirrorSpriteMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageToolJFrame_jAnon6",
    javaName := "org.allbinary.image.gui.ImageToolJFrame$6",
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

end jclass_ImageToolJFrame_jAnon6


namespace jclass_ImageToolJFrame_jAnon7

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "generateRotationSpriteJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageToolJFrame_jAnon7",
    javaName := "org.allbinary.image.gui.ImageToolJFrame$7",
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

end jclass_ImageToolJFrame_jAnon7


namespace jclass_ImageToolJFrame_jAnon8

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "generateSpriteSplitterMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageToolJFrame_jAnon8",
    javaName := "org.allbinary.image.gui.ImageToolJFrame$8",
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

end jclass_ImageToolJFrame_jAnon8


namespace jclass_ImageToolJFrame_jAnon9

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "generateRotationMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageToolJFrame_jAnon9",
    javaName := "org.allbinary.image.gui.ImageToolJFrame$9",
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

end jclass_ImageToolJFrame_jAnon9


namespace jclass_ImageToolJFrame_jAnon10

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "createStripImageJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageToolJFrame_jAnon10",
    javaName := "org.allbinary.image.gui.ImageToolJFrame$10",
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

end jclass_ImageToolJFrame_jAnon10


namespace jclass_ImageToolJFrame_jAnon11

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "mirrorJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageToolJFrame_jAnon11",
    javaName := "org.allbinary.image.gui.ImageToolJFrame$11",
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

end jclass_ImageToolJFrame_jAnon11


namespace jclass_ImageToolJFrame_jAnon12

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "scaleImagesJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageToolJFrame_jAnon12",
    javaName := "org.allbinary.image.gui.ImageToolJFrame$12",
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

end jclass_ImageToolJFrame_jAnon12


namespace jclass_ImageToolJFrame_jAnon13

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "canvasImagesJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageToolJFrame_jAnon13",
    javaName := "org.allbinary.image.gui.ImageToolJFrame$13",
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

end jclass_ImageToolJFrame_jAnon13


namespace jclass_ImageToolJFrame_jAnon14

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "createIconsJMenuItemActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageToolJFrame_jAnon14",
    javaName := "org.allbinary.image.gui.ImageToolJFrame$14",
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

end jclass_ImageToolJFrame_jAnon14


namespace jclass_ImageToolJFrame_jAnon15

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_compare_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file1 : JV := (JR.arg jargs 0)
    let mut l_file2 : JV := (JR.arg jargs 1)
    let mut l_fileNameIndexValue1 : JV := (JR.asI (<- JR.call this "extractIndexNumberIfAnyFromFileName_1" #[(<- JR.call l_file1 "getName_0" #[])]))
    let mut l_fileNameIndexValue2 : JV := (JR.asI (<- JR.call this "extractIndexNumberIfAnyFromFileName_1" #[(<- JR.call l_file2 "getName_0" #[])]))
    return (JR.asI (<- JR.sub l_fileNameIndexValue1 l_fileNameIndexValue2))


def m_extractIndexNumberIfAnyFromFileName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_i : JV := (JR.asI (JV.int 0))
    try
        let mut l_start : JV := (JR.asI (<- JR.add (<- JR.call l_name "lastIndexOf_1" #[(JV.char 95)]) (JV.int 1)))
        let mut l_end : JV := (JR.asI (<- JR.call l_name "lastIndexOf_1" #[(JV.char 46)]))
        let mut l_number : JV := (<- JR.call l_name "substring_2" #[l_start, l_end])
        l_i := (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[l_number]))
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            l_i := (JR.asI (JV.int 0))
            pure ()
        else
            throw jex4
    return (JR.asI l_i)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Comparator" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageToolJFrame_jAnon15",
    javaName := "org.allbinary.image.gui.ImageToolJFrame$15",
    super := "Comparator",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("compare_2", #["File", "File"], false, m_compare_2), 
        ("extractIndexNumberIfAnyFromFileName_1", #["String"], false, m_extractIndexNumberIfAnyFromFileName_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageToolJFrame_jAnon15


