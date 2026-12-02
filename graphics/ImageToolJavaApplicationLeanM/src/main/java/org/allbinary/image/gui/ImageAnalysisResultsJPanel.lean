-- Generated Code Do Not Modify
-- package org.allbinary.image.gui
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageAnalysisResultsJPanel

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "jLabel1" (<- JR.new "JLabel" #[])
    JR.setField this "jLabel2" (<- JR.new "JLabel" #[])
    JR.setField this "jLabel3" (<- JR.new "JLabel" #[])
    JR.setField this "percentMatchingJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "totalPixelsJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "matchingPixelsJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "jComboBox1" (<- JR.new "JComboBox" #[])
    JR.setField this "jLabel4" (<- JR.new "JLabel" #[])
    JR.setField this "jLabel5" (<- JR.new "JLabel" #[])
    JR.setField this "jLabel6" (<- JR.new "JLabel" #[])
    JR.setField this "jLabel7" (<- JR.new "JLabel" #[])
    JR.setField this "avgRedJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "avgGreenJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "avgBlueJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "minGreenJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "jLabel8" (<- JR.new "JLabel" #[])
    JR.setField this "jLabel9" (<- JR.new "JLabel" #[])
    JR.setField this "jLabel10" (<- JR.new "JLabel" #[])
    JR.setField this "minRedJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "minBlueJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "jLabel11" (<- JR.new "JLabel" #[])
    JR.setField this "jLabel12" (<- JR.new "JLabel" #[])
    JR.setField this "jLabel13" (<- JR.new "JLabel" #[])
    JR.setField this "maxRedJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "maxGreenJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "maxBlueJTextField" (<- JR.new "JTextField" #[])
    let _ := (<- JR.call (<- JR.getField this "jLabel1") "setText_1" #[(JV.str "Matching Pixels:")])
    let _ := (<- JR.call (<- JR.getField this "jLabel2") "setText_1" #[(JV.str "Total Pixels:")])
    let _ := (<- JR.call (<- JR.getField this "jLabel3") "setText_1" #[(JV.str "Percent Matching:")])
    let _ := (<- JR.call (<- JR.getField this "percentMatchingJTextField") "setEditable_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "totalPixelsJTextField") "setEditable_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "matchingPixelsJTextField") "setEditable_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "jComboBox1") "setModel_1" #[(<- JR.new "DefaultComboBoxModel" #[(<- JR.arrayOf "L" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ONE")])])])
    let _ := (<- JR.call (<- JR.getField this "jComboBox1") "setEnabled_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "jLabel4") "setText_1" #[(JV.str "Image:")])
    let _ := (<- JR.call (<- JR.getField this "jLabel5") "setText_1" #[(JV.str "Average Red:")])
    let _ := (<- JR.call (<- JR.getField this "jLabel6") "setText_1" #[(JV.str "Average Green:")])
    let _ := (<- JR.call (<- JR.getField this "jLabel7") "setText_1" #[(JV.str "Average Blue:")])
    let _ := (<- JR.call (<- JR.getField this "avgRedJTextField") "setEditable_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "avgGreenJTextField") "setEditable_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "avgBlueJTextField") "setEditable_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "minGreenJTextField") "setEditable_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "jLabel8") "setText_1" #[(JV.str "Min Red:")])
    let _ := (<- JR.call (<- JR.getField this "jLabel9") "setText_1" #[(JV.str "Min Green:")])
    let _ := (<- JR.call (<- JR.getField this "jLabel10") "setText_1" #[(JV.str "Min Blue:")])
    let _ := (<- JR.call (<- JR.getField this "minRedJTextField") "setEditable_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "minBlueJTextField") "setEditable_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "jLabel11") "setText_1" #[(JV.str "Max Red:")])
    let _ := (<- JR.call (<- JR.getField this "jLabel12") "setText_1" #[(JV.str "Max Green:")])
    let _ := (<- JR.call (<- JR.getField this "jLabel13") "setText_1" #[(JV.str "Max Blue:")])
    let _ := (<- JR.call (<- JR.getField this "maxRedJTextField") "setEditable_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "maxGreenJTextField") "setEditable_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "maxBlueJTextField") "setEditable_1" #[(JV.bool false)])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "ImageAnalysisResultsJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_1" #[(<- JR.getField this "jLabel3")]) "addComponent_1" #[(<- JR.getField this "jLabel2")]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addComponent_1" #[(<- JR.getField this "jLabel5")]) "addComponent_1" #[(<- JR.getField this "jLabel6")]) "addComponent_1" #[(<- JR.getField this "jLabel7")]) "addComponent_1" #[(<- JR.getField this "jLabel4")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_4" #[(<- JR.getField this "jComboBox1"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 81), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_4" #[(<- JR.getField this "avgBlueJTextField"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 81), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "avgGreenJTextField"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 81), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "avgRedJTextField"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 81), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "totalPixelsJTextField"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 81), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "percentMatchingJTextField"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 81), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "matchingPixelsJTextField"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 81), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_1" #[(<- JR.getField this "jLabel12")]) "addComponent_1" #[(<- JR.getField this "jLabel13")]) "addComponent_1" #[(<- JR.getField this "jLabel8")]) "addComponent_1" #[(<- JR.getField this "jLabel9")]) "addComponent_1" #[(<- JR.getField this "jLabel10")]) "addComponent_1" #[(<- JR.getField this "jLabel11")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_4" #[(<- JR.getField this "minRedJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 82), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_4" #[(<- JR.getField this "maxGreenJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 82), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_4" #[(<- JR.getField this "minGreenJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 82), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_4" #[(<- JR.getField this "minBlueJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 82), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_4" #[(<- JR.getField this "maxRedJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 82), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_4" #[(<- JR.getField this "maxBlueJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 82), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addContainerGap_2" #[(JV.int 18), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel4")]) "addComponent_4" #[(<- JR.getField this "jComboBox1"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addComponent_4" #[(<- JR.getField this "matchingPixelsJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "jLabel8")]) "addComponent_4" #[(<- JR.getField this "minRedJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel2")]) "addComponent_4" #[(<- JR.getField this "totalPixelsJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "jLabel9")]) "addComponent_4" #[(<- JR.getField this "minGreenJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel3")]) "addComponent_4" #[(<- JR.getField this "percentMatchingJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "jLabel10")]) "addComponent_4" #[(<- JR.getField this "minBlueJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel5")]) "addComponent_4" #[(<- JR.getField this "avgRedJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "jLabel11")]) "addComponent_4" #[(<- JR.getField this "maxRedJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel6")]) "addComponent_4" #[(<- JR.getField this "avgGreenJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_4" #[(<- JR.getField this "maxGreenJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "jLabel12")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel7")]) "addComponent_4" #[(<- JR.getField this "avgBlueJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "jLabel13")]) "addComponent_4" #[(<- JR.getField this "maxBlueJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])])])
    pure JV.null


def m_updateImageColorRangeResults_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageAnalysisResults : JV := (JR.arg jargs 0)
    let mut l_imageColorRangeResults : JV := (<- JR.call l_imageAnalysisResults "getImageColorRangeResults_0" #[])
    let _ := (<- JR.call (<- JR.getField this "matchingPixelsJTextField") "setText_1" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_imageColorRangeResults "getMatchingPixelsChecked_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "totalPixelsJTextField") "setText_1" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_imageColorRangeResults "getTotalPixelsChecked_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "percentMatchingJTextField") "setText_1" #[(<- JR.call (<- JR.new "Float" #[(<- JR.call l_imageColorRangeResults "getPercent_0" #[])]) "toString_0" #[])])
    let mut l_imageColorResults : JV := (<- JR.call l_imageAnalysisResults "getImageColorResults_0" #[])
    let _ := (<- JR.call (<- JR.getField this "avgRedJTextField") "setText_1" #[(<- JR.call (<- JR.new "Float" #[(<- JR.call (<- JR.call l_imageColorResults "getColorAverage_0" #[]) "getAvgRed_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "avgGreenJTextField") "setText_1" #[(<- JR.call (<- JR.new "Float" #[(<- JR.call (<- JR.call l_imageColorResults "getColorAverage_0" #[]) "getAvgGreen_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "avgBlueJTextField") "setText_1" #[(<- JR.call (<- JR.new "Float" #[(<- JR.call (<- JR.call l_imageColorResults "getColorAverage_0" #[]) "getAvgBlue_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "minRedJTextField") "setText_1" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "getMinRed_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "minGreenJTextField") "setText_1" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "getMinGreen_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "minBlueJTextField") "setText_1" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "getMinBlue_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "maxRedJTextField") "setText_1" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "getMaxRed_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "maxGreenJTextField") "setText_1" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "getMaxGreen_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "maxBlueJTextField") "setText_1" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call (<- JR.call l_imageColorResults "getColorRange_0" #[]) "getMaxBlue_0" #[])]) "toString_0" #[])])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageAnalysisResultsArray : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    let mut l_imageAnalysisResults : JV := (<- JR.aget l_imageAnalysisResultsArray (JV.int 0))
    let _ := (<- JR.call this "updateImageColorRangeResults_1" #[l_imageAnalysisResults])
    pure this

initialize JR.registerClass {
    name := "ImageAnalysisResultsJPanel",
    javaName := "org.allbinary.image.gui.ImageAnalysisResultsJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("avgBlueJTextField", JV.null), ("avgGreenJTextField", JV.null), ("avgRedJTextField", JV.null), ("jComboBox1", JV.null), ("jLabel1", JV.null), ("jLabel10", JV.null), ("jLabel11", JV.null), ("jLabel12", JV.null), ("jLabel13", JV.null), ("jLabel2", JV.null), ("jLabel3", JV.null), ("jLabel4", JV.null), ("jLabel5", JV.null), ("jLabel6", JV.null), ("jLabel7", JV.null), ("jLabel8", JV.null), ("jLabel9", JV.null), ("matchingPixelsJTextField", JV.null), ("maxBlueJTextField", JV.null), ("maxGreenJTextField", JV.null), ("maxRedJTextField", JV.null), ("minBlueJTextField", JV.null), ("minGreenJTextField", JV.null), ("minRedJTextField", JV.null), ("percentMatchingJTextField", JV.null), ("totalPixelsJTextField", JV.null)],
    statics := #[],
    methods := #[
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("updateImageColorRangeResults_1", #["ImageAnalysisResults"], false, m_updateImageColorRangeResults_1), 
        ("jinit_1", #["ImageAnalysisResultsArr"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageAnalysisResultsJPanel


