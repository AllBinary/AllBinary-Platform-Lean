-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WorkAreaJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "isPlaying" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initMyComponents_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dimension : JV := (JR.arg jargs 0)
    JR.setField this "workAreaJTreeJPanel" (<- JR.new "WorkAreaJTreeJPanel" #[(<- JR.getField this "name")])
    JR.setField this "canvasHolderJPanel" (<- JR.new "JPanel" #[])
    let _ := (<- JR.call (<- JR.getField this "canvasHolderJPanel") "setSize_1" #[l_dimension])
    let _ := (<- JR.call (<- JR.getField this "canvasHolderJPanel") "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 1)])])
    let _ := (<- JR.callInherited this "WorkAreaJPanel" "setSize_1" #[l_dimension])
    JR.setField this "canvasJPanelList" (<- JR.new "LinkedList" #[])
    let mut l_gridBagLayout : JV := (<- JR.new "GridBagLayout" #[])
    let mut l_gridBagConstraints : JV := (<- JR.new "GridBagConstraints" #[])
    let _ := (<- JR.call (<- JR.getField this "innerJPanel") "setLayout_1" #[l_gridBagLayout])
    JR.setField l_gridBagConstraints "gridx" (JV.int 0)
    JR.setField l_gridBagConstraints "gridy" (JV.int 0)
    JR.setField l_gridBagConstraints "gridwidth" (JV.int 1)
    JR.setField l_gridBagConstraints "fill" (<- JR.getStatic "GridBagConstraints" "BOTH")
    JR.setField l_gridBagConstraints "weightx" (JV.double 0.05)
    JR.setField l_gridBagConstraints "weighty" (JV.double 0.05)
    let mut l_toolJPanel : JV := (<- JR.new "ToolJPanel" #[])
    let _ := (<- JR.call l_gridBagLayout "setConstraints_2" #[l_toolJPanel, l_gridBagConstraints])
    let _ := (<- JR.call (<- JR.getField this "innerJPanel") "add_1" #[l_toolJPanel])
    l_gridBagConstraints := (<- JR.new "GridBagConstraints" #[])
    JR.setField l_gridBagConstraints "gridx" (JV.int 1)
    JR.setField l_gridBagConstraints "gridy" (JV.int 0)
    JR.setField l_gridBagConstraints "gridwidth" (JV.int 6)
    JR.setField l_gridBagConstraints "fill" (<- JR.getStatic "GridBagConstraints" "BOTH")
    JR.setField l_gridBagConstraints "weightx" (JV.int 1)
    JR.setField l_gridBagConstraints "weighty" (JV.int 1)
    let _ := (<- JR.call l_gridBagLayout "setConstraints_2" #[(<- JR.getField this "canvasHolderJPanel"), l_gridBagConstraints])
    let _ := (<- JR.call (<- JR.getField this "innerJPanel") "add_1" #[(<- JR.getField this "canvasHolderJPanel")])
    l_gridBagConstraints := (<- JR.new "GridBagConstraints" #[])
    JR.setField l_gridBagConstraints "gridx" (JV.int 8)
    JR.setField l_gridBagConstraints "gridy" (JV.int 0)
    JR.setField l_gridBagConstraints "gridwidth" (<- JR.getStatic "GridBagConstraints" "REMAINDER")
    JR.setField l_gridBagConstraints "fill" (<- JR.getStatic "GridBagConstraints" "BOTH")
    JR.setField l_gridBagConstraints "weightx" (JV.double 0.1)
    JR.setField l_gridBagConstraints "weighty" (JV.double 0.1)
    JR.setField this "propertiesJPanel" (<- JR.new "PropertiesJPanel" #[])
    let _ := (<- JR.call l_gridBagLayout "setConstraints_2" #[(<- JR.getField this "propertiesJPanel"), l_gridBagConstraints])
    let _ := (<- JR.call (<- JR.getField this "innerJPanel") "add_1" #[(<- JR.getField this "propertiesJPanel")])
    let _ := (<- JR.callStatic "MyCanvasEventService" "addListener_1" #[this])
    pure JV.null


def m_getCanvasHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_canvasJPanelHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "canvasJPanelList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_canvasJPanel : JV := (<- JR.call (<- JR.getField this "canvasJPanelList") "get_1" #[l_index])
            let _ := (<- JR.call l_canvasJPanelHashMap "put_2" #[(<- JR.call l_canvasJPanel "getTreeNode_0" #[]), (<- JR.new "Integer" #[l_index])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_canvasJPanelHashMap


def m_play_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "isPlaying" (JV.bool true)
    pure JV.null


def m_stop_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "isPlaying" (JV.bool false)
    pure JV.null


def m_isPlaying_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "isPlaying")


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "name" l_value
    pure JV.null


def m_disableCanvas_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "canvasHolderJPanel") "removeAll_0" #[])
    pure JV.null


def m_enableCanvas_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "canvasHolderJPanel") "add_1" #[(<- JR.call this "getCurrentFrame_0" #[])])
    pure JV.null


def m_deselect_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "JPanel" this "setVisible_1" #[(JV.bool false)])
    pure JV.null


def m_select_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "JPanel" this "setVisible_1" #[(JV.bool true)])
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "canvasHolderJPanel") "getComponentCount_0" #[]) (JV.int 1)) then
        let mut l_component : JV := (<- JR.call (<- JR.getField this "canvasHolderJPanel") "getComponent_1" #[(JV.int 0)])
        if JR.truth (<- JR.ne l_component JV.null) then
            let _ := (<- JR.call l_component "repaint_0" #[])
            pure ()
        pure ()
    pure JV.null


def m_changeZoom_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_factor : JV := (JR.asI (JR.arg jargs 0))
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "canvasJPanelList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_canvasJPanel : JV := (<- JR.call (<- JR.getField this "canvasJPanelList") "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.call l_canvasJPanel "getGrid_0" #[]) "setZoom_1" #[(<- JR.add (<- JR.call (<- JR.call l_canvasJPanel "getGrid_0" #[]) "getZoom_0" #[]) l_factor)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_getCurrentFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "canvasJPanelList") "get_1" #[(<- JR.getField this "selectedFrame")])


def m_initDuplicate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_newCanvasJPanel : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne l_newCanvasJPanel JV.null) then
        let _ := (<- JR.call (<- JR.getField this "canvasJPanelList") "add_1" #[l_newCanvasJPanel])
        let _ := (<- JR.call this "select_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "canvasJPanelList") "size_0" #[]) (JV.int 1))])
        pure ()
    pure JV.null


def m_duplicate_1_MutableTreeNode (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_treeNode : JV := (JR.arg jargs 0)
    let mut l_canvasJPanelHashMap : JV := (<- JR.call this "getCanvasHashMap_0" #[])
    if JR.truth (<- JR.call l_canvasJPanelHashMap "containsKey_1" #[l_treeNode]) then
        let mut l_frameInteger : JV := (<- JR.call l_canvasJPanelHashMap "get_1" #[l_treeNode])
        let mut l_canvasJPanel : JV := (<- JR.call (<- JR.getField this "canvasJPanelList") "get_1" #[(<- JR.call l_frameInteger "intValue_0" #[])])
        let _ := (<- JR.call this "initDuplicate_1" #[(<- JR.call l_canvasJPanel "duplicate_0" #[])])
        pure ()
    pure JV.null


def m_autoRotate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_increments : JV := (JR.asI (JR.arg jargs 0))
    let mut l_totalAngle : JV := (JR.asI (JR.arg jargs 1))
    let mut l_incrementAngle : JV := (JR.asI ((<- JR.div l_totalAngle l_increments)))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.lt l_index l_increments)) then break
            let mut l_canvasJPanel : JV := (<- JR.call this "getCurrentFrame_0" #[])
            let mut l_newCanvasJPanel : JV := (<- JR.call l_canvasJPanel "duplicate_0" #[])
            let _ := (<- JR.call l_newCanvasJPanel "setAngle_1" #[(<- JR.mul l_incrementAngle l_index)])
            let _ := (<- JR.call this "initDuplicate_1" #[l_newCanvasJPanel])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_explodeAll_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_canvasJPanel : JV := (<- JR.call this "getCurrentFrame_0" #[])
    let _ := (<- JR.call l_canvasJPanel "explodeAll_0" #[])
    pure JV.null


def m_autoExplode_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_numberOfFrames : JV := (JR.asI (JR.arg jargs 0))
    let mut l_explodeType : JV := (JR.asI (JR.arg jargs 1))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.lt l_index l_numberOfFrames)) then break
            let mut l_canvasJPanel : JV := (<- JR.call this "getCurrentFrame_0" #[])
            let mut l_newCanvasJPanel : JV := (<- JR.call l_canvasJPanel "duplicate_0" #[])
            let _ := (<- JR.call l_newCanvasJPanel "explode_2" #[(<- JR.add l_index (JV.int 1)), l_explodeType])
            let _ := (<- JR.call this "initDuplicate_1" #[l_newCanvasJPanel])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_autoMirror_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_canvasJPanel : JV := (<- JR.call this "getCurrentFrame_0" #[])
    let mut l_newCanvasJPanel : JV := (<- JR.call l_canvasJPanel "duplicate_0" #[])
    let _ := (<- JR.call l_newCanvasJPanel "mirror_0" #[])
    let _ := (<- JR.call this "initDuplicate_1" #[l_newCanvasJPanel])
    pure JV.null


def m_select_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.lt l_index (<- JR.call (<- JR.getField this "canvasJPanelList") "size_0" #[])) then
        let mut l_canvasJPanel : JV := (<- JR.call (<- JR.getField this "canvasJPanelList") "get_1" #[l_index])
        if JR.truth (<- JR.ne l_canvasJPanel JV.null) then
            let _ := (<- JR.call (<- JR.getField this "canvasHolderJPanel") "removeAll_0" #[])
            let _ := (<- JR.call (<- JR.getField this "canvasHolderJPanel") "add_1" #[l_canvasJPanel])
            JR.setField this "selectedFrame" (JR.asI l_index)
            let _ := (<- JR.call l_canvasJPanel "changed_0" #[])
            let _ := (<- JR.call (<- JR.getField this "canvasHolderJPanel") "repaint_0" #[])
            let _ := (<- JR.call l_canvasJPanel "repaint_0" #[])
            pure ()
        pure ()
    pure JV.null


def m_select_1_MutableTreeNode (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_treeNode : JV := (JR.arg jargs 0)
    let mut l_canvasJPanelHashMap : JV := (<- JR.call this "getCanvasHashMap_0" #[])
    let mut l_frameInteger : JV := (<- JR.call l_canvasJPanelHashMap "get_1" #[l_treeNode])
    if JR.truth (<- JR.ne l_frameInteger JV.null) then
        let _ := (<- JR.call this "select_1" #[(<- JR.call l_frameInteger "intValue_0" #[])])
        pure ()
    pure JV.null


def m_getDocument_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "WorkAreaJPanel" "document")


def m_toDocument_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setStatic "WorkAreaJPanel" "document" (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "createDocument_0" #[])
    let mut l_workAreaNode : JV := (<- JR.call (<- JR.getStatic "WorkAreaJPanel" "document") "createElement_1" #[(<- JR.getStatic "WorkAreaDom" "WORKAREA")])
    let mut l_nameNode : JV := (<- JR.call (<- JR.getStatic "WorkAreaJPanel" "document") "createElement_1" #[(<- JR.getStatic "WorkAreaDom" "NAME")])
    let mut l_nameTextNode : JV := (<- JR.call (<- JR.getStatic "WorkAreaJPanel" "document") "createTextNode_1" #[(<- JR.getField this "name")])
    let _ := (<- JR.call l_nameNode "appendChild_1" #[l_nameTextNode])
    let mut l_framesNode : JV := (<- JR.call (<- JR.getStatic "WorkAreaJPanel" "document") "createElement_1" #[(<- JR.getStatic "WorkAreaDom" "FRAMES")])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "canvasJPanelList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_canvasJPanel : JV := (<- JR.call (<- JR.getField this "canvasJPanelList") "get_1" #[l_index])
            let _ := (<- JR.call l_framesNode "appendChild_1" #[(<- JR.call l_canvasJPanel "toDom_0" #[])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_workAreaNode "appendChild_1" #[l_nameNode])
    let _ := (<- JR.call l_workAreaNode "appendChild_1" #[l_framesNode])
    let _ := (<- JR.call (<- JR.getStatic "WorkAreaJPanel" "document") "appendChild_1" #[l_workAreaNode])
    return (<- JR.getStatic "WorkAreaJPanel" "document")


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "innerJPanel" (<- JR.new "JPanel" #[])
    let _ := (<- JR.callInherited this "WorkAreaJPanel" "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 1)])])
    let _ := (<- JR.call (<- JR.getField this "innerJPanel") "addKeyListener_1" #[(<- JR.newWith "WorkAreaJPanel_jAnon1" this #[] #[])])
    let _ := (<- JR.callInherited this "WorkAreaJPanel" "add_1" #[(<- JR.getField this "innerJPanel")])
    pure JV.null


def m_innerJPanelKeyReleased_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatus_1" #[(JV.str "Key Pressed1")])
    pure JV.null


def m_innerJPanelKeyPressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatus_1" #[(JV.str "Key Pressed2")])
    pure JV.null


def m_innerJPanelKeyTyped_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatus_1" #[(JV.str "Key Pressed3")])
    pure JV.null


def m_keyPressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getCurrentFrame_0" #[]) "keyPressed_1" #[l_keyEvent])
    pure JV.null


def m_keyReleased_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_keyTyped_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_delete_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let mut l_canvasJPanelHashMap : JV := (<- JR.call this "getCanvasHashMap_0" #[])
    if JR.truth (<- JR.call l_canvasJPanelHashMap "containsKey_1" #[(<- JR.call l_evt "getTreeNode_0" #[])]) then
        let _ := (<- JR.call (<- JR.getField this "canvasHolderJPanel") "removeAll_0" #[])
        let mut l_frameInt : JV := (<- JR.call l_canvasJPanelHashMap "get_1" #[(<- JR.call l_evt "getTreeNode_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "canvasJPanelList") "remove_1" #[(<- JR.call l_frameInt "intValue_0" #[])])
        let _ := (<- JR.call this "select_1" #[(<- JR.call l_frameInt "intValue_0" #[])])
        pure ()
    pure JV.null


def m_duplicate_1_MyCanvasEvent (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "duplicate_1" #[(<- JR.call l_evt "getTreeNode_0" #[])])
    pure JV.null


def m_select_1_MyCanvasEvent (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "select_1" #[(<- JR.call l_evt "getTreeNode_0" #[])])
    let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatus_1" #[(JV.str "Frame Selected")])
    pure JV.null


def m_rotate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let mut l_canvasJPanelHashMap : JV := (<- JR.call this "getCanvasHashMap_0" #[])
    let mut l_treeNode : JV := (<- JR.call l_evt "getTreeNode_0" #[])
    let mut l_frameInt : JV := (<- JR.call l_canvasJPanelHashMap "get_1" #[(<- JR.call l_evt "getTreeNode_0" #[])])
    let mut l_canvasJPanel : JV := (<- JR.call (<- JR.getField this "canvasJPanelList") "get_1" #[(<- JR.call l_frameInt "intValue_0" #[])])
    if JR.truth (<- JR.ne l_canvasJPanel JV.null) then
        let _ := (<- JR.call l_canvasJPanel "addAngle_1" #[(<- JR.call l_evt "getAngle_0" #[])])
        let _ := (<- JR.call this "select_1" #[(<- JR.call l_frameInt "intValue_0" #[])])
        pure ()
    let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatus_1" #[(JV.str "Canvas Rotated")])
    pure JV.null


def m_explode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "explodeAll_0" #[])
    pure JV.null


def m_autoExplode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "autoExplode_2" #[(JV.int 10), (JV.int 0)])
    pure JV.null


def m_center_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_canvasJPanel : JV := (<- JR.call this "getCurrentFrame_0" #[])
    let _ := (<- JR.call l_canvasJPanel "center_0" #[])
    pure JV.null


def m_center_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "center_0" #[])
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        repeat
            if !(JR.truth (JV.bool true)) then break
            if JR.truth (<- JR.call this "isPlaying_0" #[]) then
                let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "canvasJPanelList") "size_0" #[]))
                if true then
                    let mut l_index : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_index l_size)) then break
                        if JR.truth (JR.not (<- JR.call this "isPlaying_0" #[])) then
                            break
                        let _ := (<- JR.call this "select_1" #[l_index])
                        let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 100)])
                        l_index := (JR.inc l_index)
                        pure ()
                    pure ()
                pure ()
            else
                let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 500)])
                pure ()
            let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 250)])
            pure ()
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            pure ()
        else
            throw jex2
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_dimension : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    try
        let _ := (<- JR.call this "initComponents_0" #[])
        JR.setField this "name" l_name
        let _ := (<- JR.call this "initMyComponents_1" #[l_dimension])
        JR.setField this "workAreaJTreeJPanel" (<- JR.new "WorkAreaJTreeJPanel" #[(<- JR.getField this "name")])
        let mut l_canvasJPanel : JV := (<- JR.new "CanvasJPanel" #[(<- JR.getField this "workAreaJTreeJPanel"), (<- JR.callInherited this "WorkAreaJPanel" "getSize_0" #[]), l_x, l_y])
        let _ := (<- JR.call (<- JR.getField this "canvasJPanelList") "add_1" #[l_canvasJPanel])
        JR.setField this "selectedFrame" (JR.asI (JV.int 0))
        let _ := (<- JR.call (<- JR.getField this "propertiesJPanel") "set_1" #[(<- JR.getField this "workAreaJTreeJPanel")])
        let _ := (<- JR.call (<- JR.getField this "canvasHolderJPanel") "add_1" #[l_canvasJPanel])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            throw l_e
        else
            throw jex0
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_workAreaDom : JV := (JR.arg jargs 0)
    let mut l_dimension : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    try
        let _ := (<- JR.call this "initComponents_0" #[])
        JR.setField this "name" (<- JR.call l_workAreaDom "getName_0" #[])
        let _ := (<- JR.call this "initMyComponents_1" #[l_dimension])
        let mut l_canvasNodeList : JV := (<- JR.call l_workAreaDom "getCanvasNodes_0" #[])
        let mut l_numberOfFrames : JV := (JR.asI (<- JR.call l_canvasNodeList "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_numberOfFrames)) then break
                let mut l_node : JV := (<- JR.call l_canvasNodeList "get_1" #[l_index])
                let mut l_canvasJPanel : JV := (<- JR.new "CanvasJPanel" #[(<- JR.getField this "workAreaJTreeJPanel"), (<- JR.callInherited this "WorkAreaJPanel" "getSize_0" #[]), (<- JR.new "CanvasDom" #[l_node])])
                let _ := (<- JR.call (<- JR.getField this "canvasJPanelList") "add_1" #[l_canvasJPanel])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        JR.setField this "selectedFrame" (JR.asI (JV.int 0))
        let _ := (<- JR.call (<- JR.getField this "canvasHolderJPanel") "add_1" #[(<- JR.call this "getCurrentFrame_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "propertiesJPanel") "set_1" #[(<- JR.getField this "workAreaJTreeJPanel")])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.callStatic "LOGGING" "contains_1" #[(<- JR.getStatic "LOGGING" "LOADINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Constructor Error"), this, (JV.str "WorkAreaJPanel"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure this

initialize JR.registerClass {
    name := "WorkAreaJPanel",
    javaName := "org.allbinary.graphics.j2me.workarea.WorkAreaJPanel",
    super := "JPanel",
    interfaces := #["WorkAreaJPanelInterface", "MyCanvasEventListener", "EventListener", "Runnable"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("canvasJPanelList", JV.null), ("canvasHolderJPanel", JV.null), ("name", JV.null), ("selectedFrame", (JV.int 0)), ("propertiesJPanel", JV.null), ("workAreaJTreeJPanel", JV.null), ("isPlaying", (JV.bool false)), ("innerJPanel", JV.null)],
    statics := #[("document", JV.null)],
    methods := #[
        ("initMyComponents_1", #["Dimension"], false, m_initMyComponents_1), 
        ("getCanvasHashMap_0", #[], false, m_getCanvasHashMap_0), 
        ("play_0", #[], false, m_play_0), 
        ("stop_0", #[], false, m_stop_0), 
        ("isPlaying_0", #[], false, m_isPlaying_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("disableCanvas_0", #[], false, m_disableCanvas_0), 
        ("enableCanvas_0", #[], false, m_enableCanvas_0), 
        ("deselect_0", #[], false, m_deselect_0), 
        ("select_0", #[], false, m_select_0), 
        ("changeZoom_1", #["int"], false, m_changeZoom_1), 
        ("getCurrentFrame_0", #[], false, m_getCurrentFrame_0), 
        ("initDuplicate_1", #["CanvasJPanel"], false, m_initDuplicate_1), 
        ("duplicate_1", #["MutableTreeNode"], false, m_duplicate_1_MutableTreeNode), 
        ("autoRotate_2", #["int", "int"], false, m_autoRotate_2), 
        ("explodeAll_0", #[], false, m_explodeAll_0), 
        ("autoExplode_2", #["int", "int"], false, m_autoExplode_2), 
        ("autoMirror_0", #[], false, m_autoMirror_0), 
        ("select_1", #["int"], false, m_select_1_int), 
        ("select_1", #["MutableTreeNode"], false, m_select_1_MutableTreeNode), 
        ("getDocument_0", #[], true, m_getDocument_0), 
        ("toDocument_0", #[], false, m_toDocument_0), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("innerJPanelKeyReleased_1", #["KeyEvent"], false, m_innerJPanelKeyReleased_1), 
        ("innerJPanelKeyPressed_1", #["KeyEvent"], false, m_innerJPanelKeyPressed_1), 
        ("innerJPanelKeyTyped_1", #["KeyEvent"], false, m_innerJPanelKeyTyped_1), 
        ("keyPressed_1", #["KeyEvent"], false, m_keyPressed_1), 
        ("keyReleased_1", #["KeyEvent"], false, m_keyReleased_1), 
        ("keyTyped_1", #["KeyEvent"], false, m_keyTyped_1), 
        ("delete_1", #["MyCanvasEvent"], false, m_delete_1), 
        ("duplicate_1", #["MyCanvasEvent"], false, m_duplicate_1_MyCanvasEvent), 
        ("select_1", #["MyCanvasEvent"], false, m_select_1_MyCanvasEvent), 
        ("rotate_1", #["MyCanvasEvent"], false, m_rotate_1), 
        ("explode_1", #["MyCanvasEvent"], false, m_explode_1), 
        ("autoExplode_1", #["MyCanvasEvent"], false, m_autoExplode_1), 
        ("center_0", #[], false, m_center_0), 
        ("center_1", #["MyCanvasEvent"], false, m_center_1), 
        ("run_0", #[], false, m_run_0), 
        ("jinit_4", #["String", "Dimension", "int", "int"], false, jinit_4), 
        ("jinit_2", #["WorkAreaDom", "Dimension"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WorkAreaJPanel


namespace jclass_WorkAreaJPanel_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_keyTyped_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "innerJPanelKeyTyped_1" #[l_evt])
    pure JV.null


def m_keyPressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "innerJPanelKeyPressed_1" #[l_evt])
    pure JV.null


def m_keyReleased_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "innerJPanelKeyReleased_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "KeyAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WorkAreaJPanel_jAnon1",
    javaName := "org.allbinary.graphics.j2me.workarea.WorkAreaJPanel$1",
    super := "KeyAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("keyTyped_1", #["KeyEvent"], false, m_keyTyped_1), 
        ("keyPressed_1", #["KeyEvent"], false, m_keyPressed_1), 
        ("keyReleased_1", #["KeyEvent"], false, m_keyReleased_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WorkAreaJPanel_jAnon1


