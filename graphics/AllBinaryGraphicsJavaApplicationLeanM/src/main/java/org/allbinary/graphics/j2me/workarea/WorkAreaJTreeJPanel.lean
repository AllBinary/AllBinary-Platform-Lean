-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WorkAreaJTreeJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_treeNode : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "rootTreeNode") "add_1" #[l_treeNode])
    pure JV.null


def m_updateTree_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "workAreaJTree" (<- JR.new "JTree" #[(<- JR.getField this "rootTreeNode")])
    let _ := (<- JR.call (<- JR.getField this "workAreaJTree") "addMouseListener_1" #[(<- JR.newWith "WorkAreaJTreeJPanel_jAnon1" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "workAreaPropertiesJPanel") "removeAll_0" #[])
    let _ := (<- JR.call (<- JR.getField this "workAreaPropertiesJPanel") "add_1" #[(<- JR.getField this "workAreaJTree")])
    pure JV.null


def m_getNode_1_TreePathArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_treePathArray : JV := (JR.arg jargs 0)
    let mut l_basicArrayList : JV := (<- JR.new "BasicArrayListD" #[])
    if JR.truth (<- JR.ne l_treePathArray JV.null) then
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_treePathArray))) then break
                let _ := (<- JR.call l_basicArrayList "add_1" #[(<- JR.call this "getNode_1" #[(<- JR.aget l_treePathArray l_index)])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    return l_basicArrayList


def m_getNode_1_TreePath (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_treePath : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne l_treePath JV.null) then
        let mut l_obj : JV := (<- JR.call l_treePath "getPath_0" #[])
        if JR.truth (<- JR.ne l_obj JV.null) then
            let mut l_node : JV := (<- JR.aget l_obj (<- JR.sub (<- JR.alen l_obj) (JV.int 1)))
            return l_node
        pure ()
    return JV.null


def m_deselectAll_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "highlightedBasicArrayList") "size_0" #[]))
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "size: ") l_size), this, (JV.str "deselectAll")])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_node : JV := (<- JR.call (<- JR.getField this "highlightedBasicArrayList") "get_1" #[l_index])
            let _ := (<- JR.callStatic "MyGraphicItemEventService" "fire_1" #[(<- JR.new "MyGraphicItemEvent" #[(<- JR.new "MyGraphicItemEventSource" #[(<- JR.getStatic "MyGraphicItemEventService" "DESELECT"), l_node])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "highlightedBasicArrayList") "clear_0" #[])
    pure JV.null


def m_selectGraphicItem_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "highlightedBasicArrayList") "add_1" #[l_node])
    let _ := (<- JR.callStatic "MyGraphicItemEventService" "fire_1" #[(<- JR.new "MyGraphicItemEvent" #[(<- JR.new "MyGraphicItemEventSource" #[(<- JR.getStatic "MyGraphicItemEventService" "SELECT"), l_node])])])
    pure JV.null


def m_removeGraphicItem_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "MyGraphicItemEventService" "fire_1" #[(<- JR.new "MyGraphicItemEvent" #[(<- JR.new "MyGraphicItemEventSource" #[(<- JR.getStatic "MyGraphicItemEventService" "DELETE"), l_node])])])
    pure JV.null


def m_removeCanvas_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "MyCanvasEventService" "fire_1" #[(<- JR.new "MyCanvasEvent" #[(<- JR.new "MyCanvasEventSource" #[(<- JR.getStatic "MyCanvasEventService" "DELETE"), l_node])])])
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_treePath : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call this "getNode_1" #[l_treePath])
    if JR.truth (<- JR.ne l_node JV.null) then
        if JR.truth (<- JR.instanceOf (<- JR.call l_node "getUserObject_0" #[]) "CanvasTreeLabel") then
            let _ := (<- JR.call this "removeCanvas_1" #[l_node])
            pure ()
        else
            let _ := (<- JR.call this "removeGraphicItem_1" #[l_node])
            pure ()
        pure ()
    let mut l_parent : JV := (<- JR.call l_node "getParent_0" #[])
    let _ := (<- JR.call l_parent "remove_1" #[l_node])
    pure JV.null


def m_copy_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_treePath : JV := (<- JR.call (<- JR.getField this "workAreaJTree") "getSelectionPath_0" #[])
    let _ := (<- JR.call this "copy_1" #[l_treePath])
    let _ := (<- JR.call this "updateTree_0" #[])
    let _ := (<- JR.call this "expand_0" #[])
    let _ := (<- JR.callInherited this "WorkAreaJTreeJPanel" "repaint_0" #[])
    pure JV.null


def m_copy_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_treePath : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call this "getNode_1" #[l_treePath])
    if JR.truth (<- JR.ne l_node JV.null) then
        if JR.truth (<- JR.instanceOf (<- JR.call l_node "getUserObject_0" #[]) "CanvasTreeLabel") then
            let _ := (<- JR.callStatic "MyCanvasEventService" "fire_1" #[(<- JR.new "MyCanvasEvent" #[(<- JR.new "MyCanvasEventSource" #[(<- JR.getStatic "MyCanvasEventService" "DUPLICATE"), l_node])])])
            pure ()
        else
            let _ := (<- JR.callStatic "MyGraphicItemEventService" "fire_1" #[(<- JR.new "MyGraphicItemEvent" #[(<- JR.new "MyGraphicItemEventSource" #[(<- JR.getStatic "MyGraphicItemEventService" "DUPLICATE"), l_node])])])
            pure ()
        pure ()
    pure JV.null


def m_rotate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_treePath : JV := (JR.arg jargs 0)
    let mut l_angle : JV := (JR.asD (JR.arg jargs 1))
    let mut l_node : JV := (<- JR.call this "getNode_1" #[l_treePath])
    if JR.truth (<- JR.ne l_node JV.null) then
        if JR.truth (<- JR.instanceOf (<- JR.call l_node "getUserObject_0" #[]) "CanvasTreeLabel") then
            let _ := (<- JR.callStatic "MyCanvasEventService" "fire_1" #[(<- JR.new "MyCanvasEvent" #[(<- JR.new "MyCanvasEventSource" #[(<- JR.getStatic "MyCanvasEventService" "ROTATE"), l_angle, l_node])])])
            pure ()
        else
            let _ := (<- JR.callStatic "MyGraphicItemEventService" "fire_1" #[(<- JR.new "MyGraphicItemEvent" #[(<- JR.new "MyGraphicItemEventSource" #[(<- JR.getStatic "MyGraphicItemEventService" "ROTATE"), l_angle, l_node])])])
            pure ()
        pure ()
    pure JV.null


def m_getRootTreeNode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "rootTreeNode")


def m_expand_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "workAreaJTree") "expandRow_1" #[(JV.int 0)])
    let _ := (<- JR.call (<- JR.getField this "workAreaJTree") "expandRow_1" #[(JV.int 1)])
    pure JV.null


def m_expand_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_treePath : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "workAreaJTree") "expandPath_1" #[l_treePath])
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "itemJPopupMenu" (<- JR.new "JPopupMenu" #[])
    JR.setField this "deleteJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "copyJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "rotateJMenuItem" (<- JR.new "JMenuItem" #[])
    JR.setField this "itemJScrollPane1" (<- JR.new "JScrollPane" #[])
    JR.setField this "workAreaPropertiesJPanel" (<- JR.new "JPanel" #[])
    let _ := (<- JR.call (<- JR.getField this "itemJPopupMenu") "addPopupMenuListener_1" #[(<- JR.newWith "WorkAreaJTreeJPanel_jAnon2" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "deleteJMenuItem") "setText_1" #[(JV.str "Delete")])
    let _ := (<- JR.call (<- JR.getField this "deleteJMenuItem") "addMouseListener_1" #[(<- JR.newWith "WorkAreaJTreeJPanel_jAnon3" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "itemJPopupMenu") "add_1" #[(<- JR.getField this "deleteJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "copyJMenuItem") "setText_1" #[(JV.str "Copy")])
    let _ := (<- JR.call (<- JR.getField this "copyJMenuItem") "addMouseListener_1" #[(<- JR.newWith "WorkAreaJTreeJPanel_jAnon4" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "itemJPopupMenu") "add_1" #[(<- JR.getField this "copyJMenuItem")])
    let _ := (<- JR.call (<- JR.getField this "rotateJMenuItem") "setText_1" #[(JV.str "Rotate 45*")])
    let _ := (<- JR.call (<- JR.getField this "rotateJMenuItem") "addMouseListener_1" #[(<- JR.newWith "WorkAreaJTreeJPanel_jAnon5" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "itemJPopupMenu") "add_1" #[(<- JR.getField this "rotateJMenuItem")])
    let _ := (<- JR.callInherited this "WorkAreaJTreeJPanel" "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 1)])])
    let _ := (<- JR.call (<- JR.getField this "workAreaPropertiesJPanel") "addMouseListener_1" #[(<- JR.newWith "WorkAreaJTreeJPanel_jAnon6" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "workAreaPropertiesJPanel") "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "itemJScrollPane1") "setViewportView_1" #[(<- JR.getField this "workAreaPropertiesJPanel")])
    let _ := (<- JR.call this "add_1" #[(<- JR.getField this "itemJScrollPane1")])
    pure JV.null


def m_rotateJMenuItemMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let mut l_treePath : JV := (<- JR.call (<- JR.getField this "workAreaJTree") "getSelectionPath_0" #[])
        let _ := (<- JR.call this "rotate_2" #[l_treePath, (JV.int 45)])
        let _ := (<- JR.call this "updateTree_0" #[])
        let _ := (<- JR.call this "expand_0" #[])
        let _ := (<- JR.callInherited this "WorkAreaJTreeJPanel" "repaint_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "rotateJMenuItemMousePressed"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_workAreaJTreeMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let mut l_selectedTreePathArray : JV := (<- JR.call (<- JR.getField this "workAreaJTree") "getSelectionPaths_0" #[])
        let mut l_list : JV := (<- JR.call this "getNode_1" #[l_selectedTreePathArray])
        if JR.truth (<- JR.gt (<- JR.call l_list "size_0" #[]) (JV.int 0)) then
            if JR.truth (<- JR.eq ((<- JR.band (<- JR.call l_evt "getModifiers_0" #[]) (<- JR.getField l_evt "BUTTON3_MASK"))) (<- JR.getField l_evt "BUTTON3_MASK")) then
                if true then
                    let mut l_index : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_index (<- JR.alen l_selectedTreePathArray))) then break
                        let mut l_defaultMutableTreeNode : JV := (<- JR.call l_list "get_1" #[l_index])
                        if JR.truth (<- JR.instanceOf (<- JR.call l_defaultMutableTreeNode "getUserObject_0" #[]) "CanvasTreeLabel") then
                            let _ := (<- JR.call (<- JR.getField this "itemJPopupMenu") "show_3" #[this, (<- JR.call l_evt "getX_0" #[]), (<- JR.call l_evt "getY_0" #[])])
                            pure ()
                        else
                            let _ := (<- JR.call (<- JR.getField this "itemJPopupMenu") "show_3" #[this, (<- JR.call l_evt "getX_0" #[]), (<- JR.call l_evt "getY_0" #[])])
                            pure ()
                        l_index := (JR.inc l_index)
                        pure ()
                    pure ()
                pure ()
            if JR.truth (<- JR.eq ((<- JR.band (<- JR.call l_evt "getModifiers_0" #[]) (<- JR.getField l_evt "BUTTON1_MASK"))) (<- JR.getField l_evt "BUTTON1_MASK")) then
                let _ := (<- JR.call this "deselectAll_0" #[])
                if true then
                    let mut l_index : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_index (<- JR.alen l_selectedTreePathArray))) then break
                        let mut l_defaultMutableTreeNode : JV := (<- JR.call l_list "get_1" #[l_index])
                        if JR.truth (<- JR.instanceOf (<- JR.call l_defaultMutableTreeNode "getUserObject_0" #[]) "CanvasTreeLabel") then
                            let _ := (<- JR.callStatic "MyCanvasEventService" "fire_1" #[(<- JR.new "MyCanvasEvent" #[(<- JR.new "MyCanvasEventSource" #[(<- JR.getStatic "MyCanvasEventService" "SELECT"), l_defaultMutableTreeNode])])])
                            pure ()
                        else
                            let _ := (<- JR.call this "selectGraphicItem_1" #[l_defaultMutableTreeNode])
                            pure ()
                        l_index := (JR.inc l_index)
                        pure ()
                    pure ()
                pure ()
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "workAreaJTreeMousePressed"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_itemJPopupMenuPopupMenuWillBecomeInvisible_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_itemJPopupMenuPopupMenuWillBecomeVisible_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_copyJMenuItemMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call this "copy_0" #[])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "copyJMenuItemMousePressed"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_deleteJMenuItemMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let mut l_selectedTreePathArray : JV := (<- JR.call (<- JR.getField this "workAreaJTree") "getSelectionPaths_0" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_selectedTreePathArray))) then break
                let mut l_treePath : JV := (<- JR.aget l_selectedTreePathArray l_index)
                let _ := (<- JR.call this "remove_1" #[l_treePath])
                let _ := (<- JR.call this "updateTree_0" #[])
                let _ := (<- JR.call this "expand_0" #[])
                let _ := (<- JR.callInherited this "WorkAreaJTreeJPanel" "repaint_0" #[])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "deleteJMenuItemMousePressed"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def m_workAreaPropertiesJPanelMousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_workAreaName : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    JR.setField this "rootTreeNode" (<- JR.new "DefaultMutableTreeNode" #[l_workAreaName])
    let _ := (<- JR.call (<- JR.getField this "workAreaPropertiesJPanel") "removeAll_0" #[])
    let _ := (<- JR.call this "updateTree_0" #[])
    JR.setField this "highlightedBasicArrayList" (<- JR.new "BasicArrayListD" #[])
    pure this

initialize JR.registerClass {
    name := "WorkAreaJTreeJPanel",
    javaName := "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("rootTreeNode", JV.null), ("workAreaJTree", JV.null), ("highlightedBasicArrayList", JV.null), ("copyJMenuItem", JV.null), ("deleteJMenuItem", JV.null), ("itemJPopupMenu", JV.null), ("itemJScrollPane1", JV.null), ("rotateJMenuItem", JV.null), ("workAreaPropertiesJPanel", JV.null)],
    statics := #[],
    methods := #[
        ("add_1", #["MutableTreeNode"], false, m_add_1), 
        ("updateTree_0", #[], false, m_updateTree_0), 
        ("getNode_1", #["TreePathArr"], false, m_getNode_1_TreePathArr), 
        ("getNode_1", #["TreePath"], false, m_getNode_1_TreePath), 
        ("deselectAll_0", #[], false, m_deselectAll_0), 
        ("selectGraphicItem_1", #["DefaultMutableTreeNode"], false, m_selectGraphicItem_1), 
        ("removeGraphicItem_1", #["DefaultMutableTreeNode"], false, m_removeGraphicItem_1), 
        ("removeCanvas_1", #["DefaultMutableTreeNode"], false, m_removeCanvas_1), 
        ("remove_1", #["TreePath"], false, m_remove_1), 
        ("copy_0", #[], false, m_copy_0), 
        ("copy_1", #["TreePath"], false, m_copy_1), 
        ("rotate_2", #["TreePath", "double"], false, m_rotate_2), 
        ("getRootTreeNode_0", #[], false, m_getRootTreeNode_0), 
        ("expand_0", #[], false, m_expand_0), 
        ("expand_1", #["TreePath"], false, m_expand_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("rotateJMenuItemMousePressed_1", #["MouseEvent"], false, m_rotateJMenuItemMousePressed_1), 
        ("workAreaJTreeMousePressed_1", #["MouseEvent"], false, m_workAreaJTreeMousePressed_1), 
        ("itemJPopupMenuPopupMenuWillBecomeInvisible_1", #["PopupMenuEvent"], false, m_itemJPopupMenuPopupMenuWillBecomeInvisible_1), 
        ("itemJPopupMenuPopupMenuWillBecomeVisible_1", #["PopupMenuEvent"], false, m_itemJPopupMenuPopupMenuWillBecomeVisible_1), 
        ("copyJMenuItemMousePressed_1", #["MouseEvent"], false, m_copyJMenuItemMousePressed_1), 
        ("deleteJMenuItemMousePressed_1", #["MouseEvent"], false, m_deleteJMenuItemMousePressed_1), 
        ("workAreaPropertiesJPanelMousePressed_1", #["MouseEvent"], false, m_workAreaPropertiesJPanelMousePressed_1), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WorkAreaJTreeJPanel


namespace jclass_WorkAreaJTreeJPanel_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "workAreaJTreeMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WorkAreaJTreeJPanel_jAnon1",
    javaName := "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel$1",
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

end jclass_WorkAreaJTreeJPanel_jAnon1


namespace jclass_WorkAreaJTreeJPanel_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_popupMenuCanceled_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_popupMenuWillBecomeInvisible_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "itemJPopupMenuPopupMenuWillBecomeInvisible_1" #[l_evt])
    pure JV.null


def m_popupMenuWillBecomeVisible_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "itemJPopupMenuPopupMenuWillBecomeVisible_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "PopupMenuListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WorkAreaJTreeJPanel_jAnon2",
    javaName := "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel$2",
    super := "PopupMenuListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("popupMenuCanceled_1", #["PopupMenuEvent"], false, m_popupMenuCanceled_1), 
        ("popupMenuWillBecomeInvisible_1", #["PopupMenuEvent"], false, m_popupMenuWillBecomeInvisible_1), 
        ("popupMenuWillBecomeVisible_1", #["PopupMenuEvent"], false, m_popupMenuWillBecomeVisible_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WorkAreaJTreeJPanel_jAnon2


namespace jclass_WorkAreaJTreeJPanel_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "deleteJMenuItemMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WorkAreaJTreeJPanel_jAnon3",
    javaName := "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel$3",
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

end jclass_WorkAreaJTreeJPanel_jAnon3


namespace jclass_WorkAreaJTreeJPanel_jAnon4

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "copyJMenuItemMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WorkAreaJTreeJPanel_jAnon4",
    javaName := "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel$4",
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

end jclass_WorkAreaJTreeJPanel_jAnon4


namespace jclass_WorkAreaJTreeJPanel_jAnon5

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "rotateJMenuItemMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WorkAreaJTreeJPanel_jAnon5",
    javaName := "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel$5",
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

end jclass_WorkAreaJTreeJPanel_jAnon5


namespace jclass_WorkAreaJTreeJPanel_jAnon6

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "workAreaPropertiesJPanelMousePressed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WorkAreaJTreeJPanel_jAnon6",
    javaName := "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel$6",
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

end jclass_WorkAreaJTreeJPanel_jAnon6


