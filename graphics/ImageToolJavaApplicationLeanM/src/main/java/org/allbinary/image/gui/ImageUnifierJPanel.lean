-- Generated Code Do Not Modify
-- package org.allbinary.image.gui
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageUnifierJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "imageStrings" (<- JR.callStatic "ImageStrings" "getInstance_0" #[])
    JR.setField this "imagesRatioUtil" (<- JR.callStatic "ImagesRatioUtil" "getInstance_0" #[])
    JR.setField this "isImageFillIn" (JV.bool true)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_imageProcessorInput : JV := (<- JR.call this "getImageProcessorInput_0" #[])
        let mut l_bufferedImageArray : JV := (<- JR.call l_imageProcessorInput "getBufferedImageArray_0" #[])
        JR.setField this "icon" (<- JR.newArray "L" 1 #[(<- JR.alen l_bufferedImageArray)])
        let mut l_defaultListModel : JV := (<- JR.new "DefaultListModel" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_bufferedImageArray))) then break
                let mut l_width : JV := (JR.asD (<- JR.call (<- JR.aget l_bufferedImageArray l_index) "getWidth_0" #[]))
                let mut l_height : JV := (JR.asD (<- JR.call (<- JR.aget l_bufferedImageArray l_index) "getHeight_0" #[]))
                let mut l_newWidth : JV := (JR.asI (JV.int 52))
                let mut l_oldRatio : JV := (JR.asD (<- JR.div l_width l_height))
                let mut l_newHeight : JV := (JR.asI (JR.toI ((<- JR.div (JR.toD l_newWidth) l_oldRatio))))
                let mut l_iconBufferedImage : JV := (<- JR.call (<- JR.callStatic "ImageUtil" "getInstance_0" #[]) "createBufferedImage_4" #[(<- JR.aget l_bufferedImageArray l_index), l_newWidth, l_newHeight, (JV.bool true)])
                JR.aset (<- JR.getField this "icon") l_index (<- JR.new "ImageIconUnique" #[l_iconBufferedImage, l_index])
                let _ := (<- JR.call l_defaultListModel "addElement_1" #[(<- JR.aget (<- JR.getField this "icon") l_index)])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.getField this "imageJList") "setModel_1" #[l_defaultListModel])
        let _ := (<- JR.call this "updateOnPropertiesChange_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_updateImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_bufferedImageArray : JV := (<- JR.call (<- JR.call this "getImageProcessorInput_0" #[]) "getBufferedImageArray_0" #[])
        let mut l_tempBufferedImageArray : JV := (<- JR.newArray "L" 1 #[(<- JR.alen l_bufferedImageArray)])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_bufferedImageArray))) then break
                let mut l_indexedImageIcon : JV := (<- JR.call (<- JR.call (<- JR.getField this "imageJList") "getModel_0" #[]) "getElementAt_1" #[l_index])
                let mut l_bufferedImage : JV := (<- JR.call (<- JR.callStatic "ImageUtil" "getInstance_0" #[]) "createBufferedImage_4" #[(<- JR.aget l_bufferedImageArray (<- JR.call l_indexedImageIcon "getId_0" #[])), (<- JR.call (<- JR.call (<- JR.getField this "imageUnifierProperties") "getImageUnifierCell_0" #[]) "getWidth_0" #[]), (<- JR.call (<- JR.call (<- JR.getField this "imageUnifierProperties") "getImageUnifierCell_0" #[]) "getHeight_0" #[]), (JV.bool false)])
                JR.aset l_tempBufferedImageArray l_index l_bufferedImage
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let mut l_totalImages : JV := (JR.asI (<- JR.mul (<- JR.call (<- JR.getField this "imageUnifierProperties") "getRows_0" #[]) (<- JR.call (<- JR.getField this "imageUnifierProperties") "getColumns_0" #[])))
        let mut l_averageRatio : JV := (JR.asD (<- JR.call (<- JR.getField this "imagesRatioUtil") "getAverage_2" #[l_tempBufferedImageArray, l_totalImages]))
        let mut l_averageRatioString : JV := (<- JR.call (<- JR.new "Double" #[l_averageRatio]) "toString_0" #[])
        if JR.truth (<- JR.gt (<- JR.call l_averageRatioString "length_0" #[]) (JV.int 4)) then
            l_averageRatioString := (<- JR.call l_averageRatioString "substring_2" #[(JV.int 0), (JV.int 4)])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "avgRatioJTextField") "setText_1" #[l_averageRatioString])
        let _ := (<- JR.call (<- JR.getField this "fudgeItJButton") "setEnabled_1" #[(JV.bool false)])
        if JR.truth (JR.not (<- JR.call (<- JR.getField this "imagesRatioUtil") "isEqual_2" #[l_tempBufferedImageArray, l_totalImages])) then
            if JR.truth (<- JR.getField this "isImageFillIn") then
                let _ := (<- JR.call (<- JR.getField this "fudgeItJButton") "setEnabled_1" #[(JV.bool true)])
                pure ()
            pure ()
        let _ := (<- JR.call this "updateImage_1" #[l_tempBufferedImageArray])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "updateImage"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_updateImageWithFudgedImages_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_bufferedImageArray : JV := (<- JR.call (<- JR.call this "getImageProcessorInput_0" #[]) "getBufferedImageArray_0" #[])
        let mut l_tempBufferedImageArray : JV := (<- JR.newArray "L" 1 #[(<- JR.alen l_bufferedImageArray)])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_bufferedImageArray))) then break
                let mut l_indexedImageIcon : JV := (<- JR.call (<- JR.call (<- JR.getField this "imageJList") "getModel_0" #[]) "getElementAt_1" #[l_index])
                let mut l_bufferedImage : JV := (<- JR.call (<- JR.callStatic "ImageUtil" "getInstance_0" #[]) "createBufferedImage_4" #[(<- JR.aget l_bufferedImageArray (<- JR.call l_indexedImageIcon "getId_0" #[])), (<- JR.call (<- JR.call (<- JR.getField this "imageUnifierProperties") "getImageUnifierCell_0" #[]) "getWidth_0" #[]), (<- JR.call (<- JR.call (<- JR.getField this "imageUnifierProperties") "getImageUnifierCell_0" #[]) "getHeight_0" #[]), (JV.bool false)])
                JR.aset l_tempBufferedImageArray l_index l_bufferedImage
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let mut l_totalImages : JV := (JR.asI (<- JR.mul (<- JR.call (<- JR.getField this "imageUnifierProperties") "getRows_0" #[]) (<- JR.call (<- JR.getField this "imageUnifierProperties") "getColumns_0" #[])))
        let mut l_averageRatio : JV := (JR.asD (<- JR.call (<- JR.getField this "imagesRatioUtil") "getAverage_2" #[l_tempBufferedImageArray, l_totalImages]))
        let mut l_fudgedBufferedImageArray : JV := (<- JR.call (<- JR.getField this "imagesRatioUtil") "fudge_3" #[l_tempBufferedImageArray, l_totalImages, l_averageRatio])
        let _ := (<- JR.call this "updateImage_1" #[l_fudgedBufferedImageArray])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "updateImageWithFudgedImages"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_updateImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tempBufferedImageArray : JV := (JR.arg jargs 0)
    JR.setField this "result" (<- JR.call (<- JR.callStatic "ImageUnifierUtil" "getInstance_0" #[]) "getImage_2" #[l_tempBufferedImageArray, (<- JR.getField this "imageUnifierProperties")])
    let mut l_image : JV := (<- JR.new "ImageIcon" #[(<- JR.getField this "result")])
    let mut l_label : JV := (<- JR.new "JLabel" #[l_image])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "jScrollPane2") "getViewport_0" #[]) "add_1" #[l_label])
    let _ := (<- JR.callInherited this "ImageUnifierJPanel" "updateUI_0" #[])
    pure JV.null


def m_updateOnPropertiesChange_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "rowsJTextField") "getText_0" #[]) "length_0" #[]) (JV.int 0)) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "columnsJTextField") "getText_0" #[]) "length_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "cellWidthJTextField") "getText_0" #[]) "length_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "cellHeightJTextField") "getText_0" #[]) "length_0" #[]) (JV.int 0)))) then
        JR.setField this "imageUnifierProperties" (<- JR.new "ImageUnifierProperties" #[])
        let _ := (<- JR.call (<- JR.getField this "imageUnifierProperties") "setRows_1" #[(<- JR.new "Integer" #[(<- JR.call (<- JR.getField this "rowsJTextField") "getText_0" #[])])])
        let _ := (<- JR.call (<- JR.getField this "imageUnifierProperties") "setColumns_1" #[(<- JR.new "Integer" #[(<- JR.call (<- JR.getField this "columnsJTextField") "getText_0" #[])])])
        let mut l_imageUnifierCell : JV := (<- JR.new "ImageUnifierCell" #[(<- JR.new "Integer" #[(<- JR.call (<- JR.getField this "cellWidthJTextField") "getText_0" #[])]), (<- JR.new "Integer" #[(<- JR.call (<- JR.getField this "cellHeightJTextField") "getText_0" #[])])])
        let _ := (<- JR.call (<- JR.getField this "imageUnifierProperties") "setImageUnifierCell_1" #[l_imageUnifierCell])
        let mut l_cellRatio : JV := (JR.asD ((<- JR.div (JR.toD (<- JR.call l_imageUnifierCell "getWidth_0" #[])) (<- JR.call l_imageUnifierCell "getHeight_0" #[]))))
        let mut l_cellRatioString : JV := (<- JR.call (<- JR.new "Double" #[l_cellRatio]) "toString_0" #[])
        if JR.truth (<- JR.gt (<- JR.call l_cellRatioString "length_0" #[]) (JV.int 4)) then
            l_cellRatioString := (<- JR.call l_cellRatioString "substring_2" #[(JV.int 0), (JV.int 4)])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "cellRatioJTextField") "setText_1" #[l_cellRatioString])
        let _ := (<- JR.call this "updateImage_0" #[])
        pure ()
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonPhoneStrings : JV := (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[])
    JR.setField this "jScrollPane1" (<- JR.new "JScrollPane" #[])
    JR.setField this "imageJList" (<- JR.new "JList" #[])
    JR.setField this "jScrollPane2" (<- JR.new "JScrollPane" #[])
    JR.setField this "jPanel1" (<- JR.new "JPanel" #[])
    JR.setField this "jButton1" (<- JR.new "JButton" #[])
    JR.setField this "upJButton" (<- JR.new "JButton" #[])
    JR.setField this "downJButton" (<- JR.new "JButton" #[])
    JR.setField this "fudgeItJButton" (<- JR.new "JButton" #[])
    JR.setField this "jLabel2" (<- JR.new "JLabel" #[])
    JR.setField this "columnsJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "jLabel1" (<- JR.new "JLabel" #[])
    JR.setField this "rowsJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "jLabel3" (<- JR.new "JLabel" #[])
    JR.setField this "cellWidthJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "jLabel4" (<- JR.new "JLabel" #[])
    JR.setField this "cellHeightJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "jLabel5" (<- JR.new "JLabel" #[])
    JR.setField this "cellRatioJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "jLabel6" (<- JR.new "JLabel" #[])
    JR.setField this "avgRatioJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "jButton2" (<- JR.new "JButton" #[])
    JR.setField this "jButtonOrder" (<- JR.new "JButton" #[])
    let _ := (<- JR.callInherited this "ImageUnifierJPanel" "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 500), (JV.int 375)])])
    let _ := (<- JR.callInherited this "ImageUnifierJPanel" "setPreferredSize_1" #[(<- JR.new "Dimension" #[(JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "imageJList") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 50), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "jScrollPane1") "setViewportView_1" #[(<- JR.getField this "imageJList")])
    let _ := (<- JR.call (<- JR.getField this "jButton1") "setText_1" #[(JV.str "Save")])
    let _ := (<- JR.call (<- JR.getField this "jButton1") "addActionListener_1" #[(<- JR.newWith "ImageUnifierJPanel_jAnon1" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "upJButton") "setText_1" #[(JV.str "Up")])
    let _ := (<- JR.call (<- JR.getField this "upJButton") "addActionListener_1" #[(<- JR.newWith "ImageUnifierJPanel_jAnon2" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "downJButton") "setText_1" #[(JV.str "Down")])
    let _ := (<- JR.call (<- JR.getField this "downJButton") "addActionListener_1" #[(<- JR.newWith "ImageUnifierJPanel_jAnon3" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "fudgeItJButton") "setText_1" #[(JV.str "Fudge It!")])
    let _ := (<- JR.call (<- JR.getField this "fudgeItJButton") "addActionListener_1" #[(<- JR.newWith "ImageUnifierJPanel_jAnon4" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel2") "setText_1" #[(JV.str "Columns:")])
    let _ := (<- JR.call (<- JR.getField this "columnsJTextField") "setText_1" #[(<- JR.getField l_commonPhoneStrings "TWO")])
    let _ := (<- JR.call (<- JR.getField this "columnsJTextField") "addActionListener_1" #[(<- JR.newWith "ImageUnifierJPanel_jAnon5" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "columnsJTextField") "addPropertyChangeListener_1" #[(<- JR.newWith "ImageUnifierJPanel_jAnon6" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "columnsJTextField") "addKeyListener_1" #[(<- JR.newWith "ImageUnifierJPanel_jAnon7" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel1") "setText_1" #[(JV.str "Rows:")])
    let _ := (<- JR.call (<- JR.getField this "rowsJTextField") "setText_1" #[(<- JR.getField l_commonPhoneStrings "TWO")])
    let _ := (<- JR.call (<- JR.getField this "rowsJTextField") "addActionListener_1" #[(<- JR.newWith "ImageUnifierJPanel_jAnon8" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel3") "setText_1" #[(JV.str "Cell Width:")])
    let _ := (<- JR.call (<- JR.getField this "cellWidthJTextField") "setText_1" #[(JV.str "200")])
    let _ := (<- JR.call (<- JR.getField this "cellWidthJTextField") "addActionListener_1" #[(<- JR.newWith "ImageUnifierJPanel_jAnon9" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel4") "setText_1" #[(JV.str "Cell Height:")])
    let _ := (<- JR.call (<- JR.getField this "cellHeightJTextField") "setText_1" #[(JV.str "150")])
    let _ := (<- JR.call (<- JR.getField this "cellHeightJTextField") "addActionListener_1" #[(<- JR.newWith "ImageUnifierJPanel_jAnon10" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel5") "setText_1" #[(JV.str "Cell Ratio:")])
    let _ := (<- JR.call (<- JR.getField this "cellRatioJTextField") "setEditable_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "jLabel6") "setText_1" #[(JV.str "Avg Image Ratio:")])
    let _ := (<- JR.call (<- JR.getField this "avgRatioJTextField") "setEditable_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "jButton2") "setText_1" #[(<- JR.getField (<- JR.getField this "commonStrings") "UPDATE")])
    let _ := (<- JR.call (<- JR.getField this "jButton2") "addActionListener_1" #[(<- JR.newWith "ImageUnifierJPanel_jAnon11" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jButtonOrder") "setText_1" #[(JV.str "Order")])
    let _ := (<- JR.call (<- JR.getField this "jButtonOrder") "addActionListener_1" #[(<- JR.newWith "ImageUnifierJPanel_jAnon12" this #[] #[])])
    let mut l_jPanel1Layout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "jPanel1")])
    let _ := (<- JR.call (<- JR.getField this "jPanel1") "setLayout_1" #[l_jPanel1Layout])
    let _ := (<- JR.call l_jPanel1Layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING")]) "addComponent_4" #[(<- JR.getField this "jButton1"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 151), (<- JR.getStatic "Short" "MAX_VALUE")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createSequentialGroup_0" #[]) "addComponent_4" #[(<- JR.getField this "upJButton"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 71), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (JV.int 10), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "downJButton"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 70), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addComponent_5" #[(<- JR.getField this "fudgeItJButton"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 151), (<- JR.getStatic "Short" "MAX_VALUE")]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel3")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (JV.int 99), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel4")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (JV.int 96), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addComponent_5" #[(<- JR.getField this "avgRatioJTextField"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 151), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_5" #[(<- JR.getField this "jLabel6"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 151), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_5" #[(<- JR.getField this "cellRatioJTextField"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 151), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_5" #[(<- JR.getField this "jLabel5"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 151), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_5" #[(<- JR.getField this "cellHeightJTextField"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 151), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_5" #[(<- JR.getField this "cellWidthJTextField"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 151), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_5" #[(<- JR.getField this "jButton2"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 151), (<- JR.getStatic "Short" "MAX_VALUE")]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_1" #[(<- JR.getField this "jLabel2")]) "addComponent_1" #[(<- JR.getField this "jLabel1")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_4" #[(<- JR.getField this "rowsJTextField"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 103), (<- JR.getStatic "Short" "MAX_VALUE")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createSequentialGroup_0" #[]) "addComponent_4" #[(<- JR.getField this "columnsJTextField"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 102), (<- JR.getStatic "Short" "MAX_VALUE")]) "addGap_3" #[(JV.int 1), (JV.int 1), (JV.int 1)])])])]) "addComponent_4" #[(<- JR.getField this "jButtonOrder"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 151), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addContainerGap_0" #[])])])
    let _ := (<- JR.call l_jPanel1Layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addComponent_1" #[(<- JR.getField this "jButton1")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "upJButton")]) "addComponent_1" #[(<- JR.getField this "downJButton")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "jButtonOrder")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "fudgeItJButton")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel2")]) "addComponent_4" #[(<- JR.getField this "columnsJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addComponent_4" #[(<- JR.getField this "rowsJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "jLabel3")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "cellWidthJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "jLabel4")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "cellHeightJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "jButton2")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "jLabel5")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "cellRatioJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addGap_3" #[(JV.int 7), (JV.int 7), (JV.int 7)]) "addComponent_1" #[(<- JR.getField this "jLabel6")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "avgRatioJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addGap_3" #[(JV.int 66), (JV.int 66), (JV.int 66)])])])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "ImageUnifierJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_4" #[(<- JR.getField this "jScrollPane1"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 84), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "jPanel1"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "jScrollPane2"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 527), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING")]) "addComponent_5" #[(<- JR.getField this "jPanel1"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (JV.int 0), (JV.int 445), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_5" #[(<- JR.getField this "jScrollPane2"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 445), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_5" #[(<- JR.getField this "jScrollPane1"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 445), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addContainerGap_0" #[])])])
    pure JV.null


def m_jButton2ActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "updateOnPropertiesChange_0" #[])
    pure JV.null


def m_columnsJTextFieldKeyPressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_columnsJTextFieldKeyTyped_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_columnsJTextFieldPropertyChange_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_fudgeItJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "updateImageWithFudgedImages_0" #[])
    pure JV.null


def m_cellHeightJTextFieldActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "updateOnPropertiesChange_0" #[])
    pure JV.null


def m_cellWidthJTextFieldActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "updateOnPropertiesChange_0" #[])
    pure JV.null


def m_columnsJTextFieldActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "updateOnPropertiesChange_0" #[])
    pure JV.null


def m_rowsJTextFieldActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "updateOnPropertiesChange_0" #[])
    pure JV.null


def m_jButton1ActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let mut l_fileArray : JV := (<- JR.call (<- JR.getField this "imageProcessorInput") "getFiles_0" #[])
        let mut l_file : JV := (<- JR.aget l_fileArray (JV.int 0))
        let mut l_filePath : JV := (<- JR.call l_file "getAbsolutePath_0" #[])
        let mut l_extensionIndex : JV := (JR.asI (<- JR.call l_filePath "indexOf_1" #[(<- JR.getField (<- JR.getField this "imageStrings") "PNG_EXTENSION")]))
        l_filePath := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_filePath "substring_2" #[(JV.int 0), l_extensionIndex])]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[(JR.toI (<- JR.call (<- JR.getField this "imageUnifierProperties") "getColumns_0" #[]))]) "append_1" #[(JV.str "_By_")]) "appendint_1" #[(JR.toI (<- JR.call (<- JR.getField this "imageUnifierProperties") "getRows_0" #[]))]) "append_1" #[(JV.str "_Unified")]) "append_1" #[(<- JR.getField (<- JR.getField this "imageStrings") "PNG_EXTENSION")]) "toString_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "New File Path: ") l_filePath), this, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        let mut l_outputFile : JV := (<- JR.new "File" #[l_filePath])
        let _ := (<- JR.call (<- JR.callStatic "ImagePersistanceUtil" "getInstance_0" #[]) "saveWithBatik_2" #[(<- JR.callStatic "FileWrapperUtil" "wrapFile_1" #[l_outputFile]), (<- JR.getField this "result")])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "jButton1ActionPerformed"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def m_downJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (<- JR.call (<- JR.getField this "imageJList") "getSelectedIndex_0" #[]))
    let mut l_defaultListModel : JV := (<- JR.call (<- JR.getField this "imageJList") "getModel_0" #[])
    if JR.truth (<- JR.cand (<- JR.ge l_index (JV.int 0)) (do pure (<- JR.lt (<- JR.add l_index (JV.int 1)) (<- JR.call l_defaultListModel "size_0" #[])))) then
        let mut l_indexedImageIcon : JV := (<- JR.call l_defaultListModel "remove_1" #[l_index])
        let _ := (<- JR.call l_defaultListModel "insertElementAt_2" #[l_indexedImageIcon, (<- JR.add l_index (JV.int 1))])
        let _ := (<- JR.call (<- JR.getField this "imageJList") "setSelectedIndex_1" #[(<- JR.add l_index (JV.int 1))])
        let _ := (<- JR.call this "updateImage_0" #[])
        pure ()
    pure JV.null


def m_upJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (<- JR.call (<- JR.getField this "imageJList") "getSelectedIndex_0" #[]))
    if JR.truth (<- JR.gt l_index (JV.int 0)) then
        let mut l_defaultListModel : JV := (<- JR.call (<- JR.getField this "imageJList") "getModel_0" #[])
        let mut l_indexedImageIcon : JV := (<- JR.call l_defaultListModel "remove_1" #[l_index])
        let _ := (<- JR.call l_defaultListModel "insertElementAt_2" #[l_indexedImageIcon, (<- JR.sub l_index (JV.int 1))])
        let _ := (<- JR.call (<- JR.getField this "imageJList") "setSelectedIndex_1" #[(<- JR.sub l_index (JV.int 1))])
        let _ := (<- JR.call this "updateImage_0" #[])
        pure ()
    pure JV.null


def m_jButtonOrderActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let mut l_defaultListModel : JV := (<- JR.call (<- JR.getField this "imageJList") "getModel_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_defaultListModel "size_0" #[]))
    let mut l_last : JV := (JR.asI (<- JR.sub l_size (JV.int 1)))
    if true then
        let mut l_index : JV := (JR.asI l_last)
        repeat
            if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
            let mut l_indexedImageIcon : JV := (<- JR.call l_defaultListModel "remove_1" #[l_last])
            let _ := (<- JR.call l_defaultListModel "insertElementAt_2" #[l_indexedImageIcon, (<- JR.sub l_last l_index)])
            l_index := (JR.dec l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.gt l_size (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "imageJList") "setSelectedIndex_1" #[(JV.int 0)])
        let _ := (<- JR.call this "updateImage_0" #[])
        pure ()
    pure JV.null


def m_getImageProcessorInput_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageProcessorInput")


def m_setImageProcessorInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageProcessorInput : JV := (JR.arg jargs 0)
    JR.setField this "imageProcessorInput" l_imageProcessorInput
    let _ := (<- JR.call this "init_0" #[])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageProcessorInput : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    let _ := (<- JR.call this "setImageProcessorInput_1" #[l_imageProcessorInput])
    pure this

initialize JR.registerClass {
    name := "ImageUnifierJPanel",
    javaName := "org.allbinary.image.gui.ImageUnifierJPanel",
    super := "JPanel",
    interfaces := #["ImageProcessorInputCompositeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("imageStrings", JV.null), ("imagesRatioUtil", JV.null), ("imageProcessorInput", JV.null), ("icon", JV.null), ("imageUnifierProperties", JV.null), ("result", JV.null), ("isImageFillIn", (JV.bool false)), ("avgRatioJTextField", JV.null), ("cellHeightJTextField", JV.null), ("cellRatioJTextField", JV.null), ("cellWidthJTextField", JV.null), ("columnsJTextField", JV.null), ("downJButton", JV.null), ("fudgeItJButton", JV.null), ("imageJList", JV.null), ("jButton1", JV.null), ("jButton2", JV.null), ("jButtonOrder", JV.null), ("jLabel1", JV.null), ("jLabel2", JV.null), ("jLabel3", JV.null), ("jLabel4", JV.null), ("jLabel5", JV.null), ("jLabel6", JV.null), ("jPanel1", JV.null), ("jScrollPane1", JV.null), ("jScrollPane2", JV.null), ("rowsJTextField", JV.null), ("upJButton", JV.null)],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("updateImage_0", #[], false, m_updateImage_0), 
        ("updateImageWithFudgedImages_0", #[], false, m_updateImageWithFudgedImages_0), 
        ("updateImage_1", #["BufferedImageArr"], false, m_updateImage_1), 
        ("updateOnPropertiesChange_0", #[], false, m_updateOnPropertiesChange_0), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("jButton2ActionPerformed_1", #["ActionEvent"], false, m_jButton2ActionPerformed_1), 
        ("columnsJTextFieldKeyPressed_1", #["KeyEvent"], false, m_columnsJTextFieldKeyPressed_1), 
        ("columnsJTextFieldKeyTyped_1", #["KeyEvent"], false, m_columnsJTextFieldKeyTyped_1), 
        ("columnsJTextFieldPropertyChange_1", #["PropertyChangeEvent"], false, m_columnsJTextFieldPropertyChange_1), 
        ("fudgeItJButtonActionPerformed_1", #["ActionEvent"], false, m_fudgeItJButtonActionPerformed_1), 
        ("cellHeightJTextFieldActionPerformed_1", #["ActionEvent"], false, m_cellHeightJTextFieldActionPerformed_1), 
        ("cellWidthJTextFieldActionPerformed_1", #["ActionEvent"], false, m_cellWidthJTextFieldActionPerformed_1), 
        ("columnsJTextFieldActionPerformed_1", #["ActionEvent"], false, m_columnsJTextFieldActionPerformed_1), 
        ("rowsJTextFieldActionPerformed_1", #["ActionEvent"], false, m_rowsJTextFieldActionPerformed_1), 
        ("jButton1ActionPerformed_1", #["ActionEvent"], false, m_jButton1ActionPerformed_1), 
        ("downJButtonActionPerformed_1", #["ActionEvent"], false, m_downJButtonActionPerformed_1), 
        ("upJButtonActionPerformed_1", #["ActionEvent"], false, m_upJButtonActionPerformed_1), 
        ("jButtonOrderActionPerformed_1", #["ActionEvent"], false, m_jButtonOrderActionPerformed_1), 
        ("getImageProcessorInput_0", #[], false, m_getImageProcessorInput_0), 
        ("setImageProcessorInput_1", #["ImageProcessorInput"], false, m_setImageProcessorInput_1), 
        ("jinit_1", #["ImageProcessorInput"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageUnifierJPanel


namespace jclass_ImageUnifierJPanel_jAnon1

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
    name := "ImageUnifierJPanel_jAnon1",
    javaName := "org.allbinary.image.gui.ImageUnifierJPanel$1",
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

end jclass_ImageUnifierJPanel_jAnon1


namespace jclass_ImageUnifierJPanel_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "upJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageUnifierJPanel_jAnon2",
    javaName := "org.allbinary.image.gui.ImageUnifierJPanel$2",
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

end jclass_ImageUnifierJPanel_jAnon2


namespace jclass_ImageUnifierJPanel_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "downJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageUnifierJPanel_jAnon3",
    javaName := "org.allbinary.image.gui.ImageUnifierJPanel$3",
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

end jclass_ImageUnifierJPanel_jAnon3


namespace jclass_ImageUnifierJPanel_jAnon4

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "fudgeItJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageUnifierJPanel_jAnon4",
    javaName := "org.allbinary.image.gui.ImageUnifierJPanel$4",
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

end jclass_ImageUnifierJPanel_jAnon4


namespace jclass_ImageUnifierJPanel_jAnon5

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "columnsJTextFieldActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageUnifierJPanel_jAnon5",
    javaName := "org.allbinary.image.gui.ImageUnifierJPanel$5",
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

end jclass_ImageUnifierJPanel_jAnon5


namespace jclass_ImageUnifierJPanel_jAnon6

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_propertyChange_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "columnsJTextFieldPropertyChange_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "PropertyChangeListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageUnifierJPanel_jAnon6",
    javaName := "org.allbinary.image.gui.ImageUnifierJPanel$6",
    super := "PropertyChangeListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("propertyChange_1", #["PropertyChangeEvent"], false, m_propertyChange_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageUnifierJPanel_jAnon6


namespace jclass_ImageUnifierJPanel_jAnon7

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_keyPressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "columnsJTextFieldKeyPressed_1" #[l_evt])
    pure JV.null


def m_keyTyped_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "columnsJTextFieldKeyTyped_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "KeyAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageUnifierJPanel_jAnon7",
    javaName := "org.allbinary.image.gui.ImageUnifierJPanel$7",
    super := "KeyAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("keyPressed_1", #["KeyEvent"], false, m_keyPressed_1), 
        ("keyTyped_1", #["KeyEvent"], false, m_keyTyped_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageUnifierJPanel_jAnon7


namespace jclass_ImageUnifierJPanel_jAnon8

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "rowsJTextFieldActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageUnifierJPanel_jAnon8",
    javaName := "org.allbinary.image.gui.ImageUnifierJPanel$8",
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

end jclass_ImageUnifierJPanel_jAnon8


namespace jclass_ImageUnifierJPanel_jAnon9

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "cellWidthJTextFieldActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageUnifierJPanel_jAnon9",
    javaName := "org.allbinary.image.gui.ImageUnifierJPanel$9",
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

end jclass_ImageUnifierJPanel_jAnon9


namespace jclass_ImageUnifierJPanel_jAnon10

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "cellHeightJTextFieldActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageUnifierJPanel_jAnon10",
    javaName := "org.allbinary.image.gui.ImageUnifierJPanel$10",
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

end jclass_ImageUnifierJPanel_jAnon10


namespace jclass_ImageUnifierJPanel_jAnon11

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
    name := "ImageUnifierJPanel_jAnon11",
    javaName := "org.allbinary.image.gui.ImageUnifierJPanel$11",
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

end jclass_ImageUnifierJPanel_jAnon11


namespace jclass_ImageUnifierJPanel_jAnon12

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "jButtonOrderActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageUnifierJPanel_jAnon12",
    javaName := "org.allbinary.image.gui.ImageUnifierJPanel$12",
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

end jclass_ImageUnifierJPanel_jAnon12


