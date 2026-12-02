-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CanvasJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "guiLog" (<- JR.callStatic "GuiLog" "getInstance_0" #[])
    JR.setField this "gameInputStrings" (<- JR.callStatic "GameInputStrings" "getInstance_0" #[])
    JR.setField this "selectedTool" JV.null
    JR.setField this "angle" (JR.asD (JV.double 0.0))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "CanvasJPanel" "gridColor" (<- JR.new "Color" #[(<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "WHITE") "intValue_0" #[])])
    JR.setStatic "CanvasJPanel" "backgroundColor" (<- JR.new "Color" #[(<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "CLEAR_COLOR") "intValue_0" #[])])
    pure JV.null


def m_initMyComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "frameLabel" (<- JR.new "CanvasTreeLabel" #[(<- JR.concat (JV.str "FrameLabel") (<- JR.call (<- JR.new "Integer" #[(<- JR.getStatic "CanvasJPanel" "frame")]) "toString_0" #[]))])
    JR.setField this "canvasTreeNode" (<- JR.new "DefaultMutableTreeNode" #[(<- JR.getField this "frameLabel")])
    JR.setStatic "CanvasJPanel" "frame" (JR.inc (<- JR.getStatic "CanvasJPanel" "frame"))
    let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "add_1" #[(<- JR.call this "getTreeNode_0" #[])])
    JR.setField this "graphicItemHashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    JR.setField (<- JR.getField this "grid") "grid" (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(JV.int 0), (JV.int 0)])
    let _ := (<- JR.call this "setCanvasDimension_1" #[(<- JR.new "IntegerDimension" #[(JV.int 0), (JV.int 0)])])
    JR.setField this "selectedTool" JV.null
    let _ := (<- JR.callInherited this "CanvasJPanel" "addKeyListener_1" #[this])
    let _ := (<- JR.callInherited this "CanvasJPanel" "addMouseListener_1" #[this])
    let _ := (<- JR.callInherited this "CanvasJPanel" "addMouseMotionListener_1" #[this])
    let _ := (<- JR.callStatic "MyGraphicItemEventService" "addListener_1" #[this])
    pure JV.null


def m_getTreeNode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "canvasTreeNode")


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "CanvasJPanel" "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 1)])])
    pure JV.null


def m_setCanvasSize_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    JR.setField (<- JR.getField this "grid") "isGridPossible" (JV.bool true)
    if JR.truth (<- JR.le l_x (JV.int 0)) then
        JR.setField (<- JR.getField this "grid") "isGridPossible" (JV.bool false)
        throw (<- JR.new "GraphicsException" #[(<- JR.concat (JV.str "X Size Error: ") l_x), this, (JV.str "setWorkAreaSize")])
    if JR.truth (<- JR.le l_y (JV.int 0)) then
        JR.setField (<- JR.getField this "grid") "isGridPossible" (JV.bool false)
        throw (<- JR.new "GraphicsException" #[(<- JR.concat (JV.str "Y Size Error: ") l_y), this, (JV.str "setWorkAreaSize")])
    if JR.truth (<- JR.gt l_x (<- JR.callInherited this "CanvasJPanel" "getWidth_0" #[])) then
        JR.setField (<- JR.getField this "grid") "isGridPossible" (JV.bool false)
        pure ()
    if JR.truth (<- JR.gt l_y (<- JR.callInherited this "CanvasJPanel" "getHeight_0" #[])) then
        JR.setField (<- JR.getField this "grid") "isGridPossible" (JV.bool false)
        pure ()
    let _ := (<- JR.call this "setCanvasDimension_1" #[(<- JR.new "IntegerDimension" #[l_x, l_y])])
    JR.setField (<- JR.getField this "grid") "isChanged" (JV.bool true)
    pure JV.null


def m_setGrid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "setGrid_2" #[(<- JR.call l_point "getX_0" #[]), (<- JR.call l_point "getY_0" #[])])
    pure JV.null


def m_setGrid_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xSize : JV := (JR.asI (JR.arg jargs 0))
    let mut l_ySize : JV := (JR.asI (JR.arg jargs 1))
    try
        if JR.truth (<- JR.cor (<- JR.ge l_xSize (<- JR.div (<- JR.call (<- JR.call this "getCanvasDimension_0" #[]) "getWidth_0" #[]) (JV.int 2))) (do pure (<- JR.lt l_xSize (JV.int 1)))) then
            throw (<- JR.new "GraphicsException" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "X Size Error: ") l_xSize) (JV.str " WorkArea X: ")) (<- JR.call (<- JR.call this "getCanvasDimension_0" #[]) "getWidth_0" #[])), this, (JV.str "setGrid")])
        if JR.truth (<- JR.cor (<- JR.ge l_ySize (<- JR.div (<- JR.call (<- JR.call this "getCanvasDimension_0" #[]) "getHeight_0" #[]) (JV.int 2))) (do pure (<- JR.lt l_ySize (JV.int 1)))) then
            throw (<- JR.new "GraphicsException" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Y Size Error") l_ySize) (JV.str " WorkArea Y: ")) (<- JR.call (<- JR.call this "getCanvasDimension_0" #[]) "getHeight_0" #[])), this, (JV.str "setGrid")])
        JR.setField (<- JR.getField this "grid") "grid" (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[l_xSize, l_ySize])
        JR.setField (<- JR.getField this "grid") "isChanged" (JV.bool true)
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            pure ()
        else
            throw jex2
    pure JV.null


def m_setDefaultGrid_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xPixelsPerWorkAreaPixel : JV := (JR.asI (<- JR.div (<- JR.callInherited this "CanvasJPanel" "getWidth_0" #[]) (<- JR.call (<- JR.call this "getCanvasDimension_0" #[]) "getWidth_0" #[])))
    let mut l_yPixelsPerWorkAreaPixel : JV := (JR.asI (<- JR.div (<- JR.callInherited this "CanvasJPanel" "getHeight_0" #[]) (<- JR.call (<- JR.call this "getCanvasDimension_0" #[]) "getHeight_0" #[])))
    let _ := (<- JR.call this "setGrid_2" #[(JV.int 1), (JV.int 1)])
    JR.setField (<- JR.getField this "grid") "isChanged" (JV.bool true)
    pure JV.null


def m_getAngle_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "angle"))


def m_setAngle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asD (JR.arg jargs 0))
    JR.setField this "angle" (JR.asD l_angle)
    pure JV.null


def m_addAngle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asD (JR.arg jargs 0))
    let _ := (<- JR.call this "setAngle_1" #[(<- JR.add (<- JR.getField this "angle") l_angle)])
    pure JV.null


def m_explodeAll_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_newPoints : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_graphicItemArray : JV := (<- JR.call (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "keySet_0" #[]) "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_graphicItemArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_graphicItemNode : JV := (<- JR.aget l_graphicItemArray l_index)
            let mut l_graphicItem : JV := (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "get_1" #[l_graphicItemNode])
            if JR.truth (<- JR.eq (<- JR.call l_graphicItem "getName_0" #[]) (<- JR.callStatic "LinesGraphicItem" "getStaticName_0" #[])) then
                repeat
                    if !(JR.truth (<- JR.gt (<- JR.call (<- JR.call l_graphicItem "getPointsInterface_0" #[]) "getSize_0" #[]) (JV.int 2))) then break
                    let mut l_newGraphicItem : JV := (<- JR.call (<- JR.call (<- JR.callStatic "GraphicItemFactory" "getInstance_0" #[]) "getInstance_1" #[(<- JR.call l_graphicItem "getName_0" #[])]) "getInstance_1" #[this])
                    let mut l_pointOne : JV := (<- JR.callStatic "GPoint" "getInstance_1" #[(<- JR.call l_graphicItem "removePoint_0" #[])])
                    let mut l_pointTwo : JV := (<- JR.callStatic "GPoint" "getInstance_1" #[(<- JR.call l_graphicItem "removePoint_0" #[])])
                    if JR.truth (<- JR.cand (<- JR.ne l_pointOne JV.null) (do pure (<- JR.ne l_pointTwo JV.null))) then
                        let _ := (<- JR.call l_newGraphicItem "addPoint_1" #[l_pointOne])
                        let _ := (<- JR.call l_newGraphicItem "addPoint_1" #[l_pointTwo])
                        pure ()
                    let _ := (<- JR.call l_newPoints "add_1" #[l_newGraphicItem])
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_size2 : JV := (JR.asI (<- JR.call l_newPoints "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size2)) then break
            let mut l_newGraphicItem : JV := (<- JR.call l_newPoints "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "canvasTreeNode") "add_1" #[(<- JR.call l_newGraphicItem "getTreeNode_0" #[])])
            let _ := (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "put_2" #[(<- JR.call l_newGraphicItem "getTreeNode_0" #[]), l_newGraphicItem])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "updateTree_0" #[])
    let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "expand_0" #[])
    let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "repaint_0" #[])
    pure JV.null


def m_explode_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_howMuch : JV := (JR.asI (JR.arg jargs 0))
    let mut l_explosionType : JV := (JR.asI (JR.arg jargs 1))
    let mut l_graphicItemArray : JV := (<- JR.call (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "keySet_0" #[]) "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_graphicItemArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_item : JV := (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "get_1" #[(<- JR.aget l_graphicItemArray l_index)])
            let mut l_basicArrayList : JV := (<- JR.call (<- JR.callStatic "VectorExplosionGenerator" "getInstance_0" #[]) "createList_3" #[(<- JR.call (<- JR.call l_item "getPointsInterface_0" #[]) "getPoints_0" #[]), l_howMuch, (<- JR.getField (<- JR.callStatic "VectorExplosionGenerator" "getInstance_0" #[]) "RANDOM")])
            let mut l_newPoints : JV := (<- JR.new "Points" #[])
            let _ := (<- JR.call l_newPoints "addPoints_1" #[l_basicArrayList])
            let _ := (<- JR.call l_item "setPointsInterface_1" #[l_newPoints])
            let mut l_angleDelta : JV := (JR.asI (<- JR.call (<- JR.callStatic "RandomRotationFactory" "getInstance_0" #[]) "getNextRandomAngle_1" #[l_howMuch]))
            let _ := (<- JR.call l_item "setAngle_1" #[l_angleDelta])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call this "repaint_0" #[])
    pure JV.null


def m_mirror_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (<- JR.call (<- JR.call this "getCanvasDimension_0" #[]) "getWidth_0" #[]))
    let mut l_graphicItemArray : JV := (<- JR.call (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "keySet_0" #[]) "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_graphicItemArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_item : JV := (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "get_1" #[(<- JR.aget l_graphicItemArray l_index)])
            let mut l_basicArrayList : JV := (<- JR.call (<- JR.callStatic "VectorMirrorGenerator" "getInstance_0" #[]) "getInstance_2" #[(<- JR.call (<- JR.call l_item "getPointsInterface_0" #[]) "getPoints_0" #[]), l_width])
            let mut l_newPoints : JV := (<- JR.new "Points" #[])
            let _ := (<- JR.call l_newPoints "addPoints_1" #[l_basicArrayList])
            let _ := (<- JR.call l_item "setPointsInterface_1" #[l_newPoints])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call this "repaint_0" #[])
    pure JV.null


def m_center_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.new "VectorCenterGenerator" #[]) "transform_1" #[(<- JR.call this "getGraphicItemHashMap_0" #[])])
    let _ := (<- JR.call this "repaint_0" #[])
    pure JV.null


def m_setNewTool_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatus_1" #[(JV.str "Tool Selected")])
        JR.setField this "selectedTool" (<- JR.call (<- JR.call (<- JR.callStatic "ToolFactory" "getInstance_0" #[]) "getSelectedToolFactory_0" #[]) "getInstance_1" #[this])
        let mut l_newNode : JV := (<- JR.call (<- JR.getField this "selectedTool") "getTreeNode_0" #[])
        let _ := (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "put_2" #[l_newNode, (<- JR.getField this "selectedTool")])
        let _ := (<- JR.call (<- JR.getField this "canvasTreeNode") "add_1" #[l_newNode])
        if JR.truth (<- JR.eq (<- JR.call this "getSelectedTool_0" #[]) JV.null) then
            throw (<- JR.new "GraphicsException" #[(JV.str "No Tool Selected"), this, (JV.str "setSelectedTool")])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            pure ()
        else
            throw jex3
    pure JV.null


def m_duplicateGraphicItem_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphicItem : JV := (JR.arg jargs 0)
    let mut l_graphicItemClone : JV := (<- JR.call l_graphicItem "duplicate_0" #[])
    let _ := (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "put_2" #[(<- JR.call l_graphicItemClone "getTreeNode_0" #[]), l_graphicItemClone])
    let _ := (<- JR.call (<- JR.getField this "canvasTreeNode") "add_1" #[(<- JR.call l_graphicItemClone "getTreeNode_0" #[])])
    pure JV.null


def m_duplicateGraphicItemHashMap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_mutableTreeNodeArray : JV := (<- JR.call (<- JR.call l_hashMap "keySet_0" #[]) "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_mutableTreeNodeArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_treeNode : JV := (<- JR.aget l_mutableTreeNodeArray l_index)
            let mut l_graphicItem : JV := (<- JR.call l_hashMap "get_1" #[l_treeNode])
            let _ := (<- JR.call this "duplicateGraphicItem_1" #[l_graphicItem])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_getGraphicItemHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "graphicItemHashMap")


def m_getXPixelsPerWorkAreaPixel_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (<- JR.div (<- JR.mul (<- JR.call (<- JR.getField (<- JR.call this "getGrid_0" #[]) "grid") "getX_0" #[]) ((<- JR.sub (<- JR.callInherited this "CanvasJPanel" "getWidth_0" #[]) (JV.int 10)))) (<- JR.call (<- JR.call this "getCanvasDimension_0" #[]) "getWidth_0" #[])))
    if JR.truth (<- JR.eq (<- JR.call (<- JR.call this "getGrid_0" #[]) "getZoom_0" #[]) (JV.int 1)) then
        return (JR.asI (JV.int 1))
    else
        return (JR.asI l_x)
    pure JV.null


def m_getYPixelsPerWorkAreaPixel_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_y : JV := (JR.asI (<- JR.div (<- JR.mul (<- JR.call (<- JR.getField (<- JR.call this "getGrid_0" #[]) "grid") "getY_0" #[]) ((<- JR.sub (<- JR.callInherited this "CanvasJPanel" "getHeight_0" #[]) (JV.int 10)))) (<- JR.call (<- JR.call this "getCanvasDimension_0" #[]) "getHeight_0" #[])))
    if JR.truth (<- JR.eq (<- JR.call (<- JR.call this "getGrid_0" #[]) "getZoom_0" #[]) (JV.int 1)) then
        return (JR.asI (JV.int 1))
    else
        return (JR.asI l_y)
    pure JV.null


def m_getSelectedTool_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "selectedTool")


def m_drawItems_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_angleDouble : JV := (<- JR.new "Double" #[(<- JR.getField this "angle")])
    let mut l_graphicItemArray : JV := (<- JR.call (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "keySet_0" #[]) "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_graphicItemArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_item : JV := (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "get_1" #[(<- JR.aget l_graphicItemArray l_index)])
            let _ := (<- JR.call l_item "paint_5" #[l_graphics, l_angleDouble, (<- JR.call this "getCanvasDimension_0" #[]), (<- JR.call this "getXPixelsPerWorkAreaPixel_0" #[]), (<- JR.call this "getYPixelsPerWorkAreaPixel_0" #[])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_drawGrid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_xAdjust : JV := (JR.asI (<- JR.div ((<- JR.rem (<- JR.callInherited this "CanvasJPanel" "getWidth_0" #[]) (<- JR.call this "getXPixelsPerWorkAreaPixel_0" #[]))) (JV.int 2)))
    let mut l_yAdjust : JV := (JR.asI (<- JR.div ((<- JR.rem (<- JR.callInherited this "CanvasJPanel" "getHeight_0" #[]) (<- JR.call this "getYPixelsPerWorkAreaPixel_0" #[]))) (JV.int 2)))
    let mut l_xLeft : JV := (JR.asI l_xAdjust)
    let mut l_yUpper : JV := (JR.asI l_yAdjust)
    let mut l_xRight : JV := (JR.asI (<- JR.sub (<- JR.callInherited this "CanvasJPanel" "getWidth_0" #[]) l_xAdjust))
    let mut l_yLower : JV := (JR.asI (<- JR.sub (<- JR.callInherited this "CanvasJPanel" "getHeight_0" #[]) l_yAdjust))
    let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.getStatic "CanvasJPanel" "gridColor")])
    if true then
        let mut l_value : JV := (JR.asI l_yAdjust)
        repeat
            if !(JR.truth (<- JR.le l_value (<- JR.sub (<- JR.callInherited this "CanvasJPanel" "getHeight_0" #[]) l_yAdjust))) then break
            let _ := (<- JR.call l_graphics "drawLine_4" #[l_xLeft, l_value, l_xRight, l_value])
            l_value := (JR.castLike l_value (<- JR.add l_value (<- JR.call this "getYPixelsPerWorkAreaPixel_0" #[])))
            pure ()
        pure ()
    if true then
        let mut l_value : JV := (JR.asI l_xAdjust)
        repeat
            if !(JR.truth (<- JR.le l_value (<- JR.sub (<- JR.callInherited this "CanvasJPanel" "getWidth_0" #[]) l_xAdjust))) then break
            let _ := (<- JR.call l_graphics "drawLine_4" #[l_value, l_yUpper, l_value, l_yLower])
            l_value := (JR.castLike l_value (<- JR.add l_value (<- JR.call this "getYPixelsPerWorkAreaPixel_0" #[])))
            pure ()
        pure ()
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.getField (<- JR.call this "getGrid_0" #[]) "isChanged") then
            let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.getStatic "CanvasJPanel" "backgroundColor")])
            let _ := (<- JR.call l_graphics "fillRect_4" #[(JV.int 0), (JV.int 0), (<- JR.callInherited this "CanvasJPanel" "getWidth_0" #[]), (<- JR.callInherited this "CanvasJPanel" "getHeight_0" #[])])
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.gt (<- JR.call (<- JR.call this "getGrid_0" #[]) "getZoom_0" #[]) (JV.int 2)) (do pure (<- JR.getField (<- JR.call this "getGrid_0" #[]) "isGridOn"))) (do pure (<- JR.getField (<- JR.call this "getGrid_0" #[]) "isGridPossible"))) then
                let _ := (<- JR.call this "setDefaultGrid_0" #[])
                let _ := (<- JR.call this "drawGrid_1" #[l_graphics])
                pure ()
            let _ := (<- JR.call this "drawItems_1" #[l_graphics])
            let _ := (<- JR.call l_graphics "drawString_3" #[(<- JR.call (<- JR.new "Double" #[(<- JR.call this "getAngle_0" #[])]) "toString_0" #[]), (<- JR.sub (<- JR.callInherited this "CanvasJPanel" "getWidth_0" #[]) (JV.int 75)), (<- JR.sub (<- JR.callInherited this "CanvasJPanel" "getHeight_0" #[]) (JV.int 15))])
            JR.setField (<- JR.getField this "grid") "isChanged" (JV.bool false)
            pure ()
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            pure ()
        else
            throw jex4
    pure JV.null


def m_repaint_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.getField this "grid") JV.null) then
        JR.setField (<- JR.getField this "grid") "isChanged" (JV.bool true)
        pure ()
    let _ := (<- JR.callSuper "JPanel" this "repaint_0" #[])
    pure JV.null


def m_toDom_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.new "CanvasDom" #[this]) "toDom_0" #[])


def m_changed_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField (<- JR.getField this "grid") "isChanged" (JV.bool true)
    pure JV.null


def m_mouseClicked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatusNoLog_1" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "MouseStrings" "getInstance_0" #[]) "MOUSE_CLICKED_LABEL") (<- JR.call this "logMouseEvent_1" #[l_mouseEvent]))])
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.call this "getSelectedTool_0" #[]) JV.null) (do pure (<- JR.call (<- JR.call this "getSelectedTool_0" #[]) "isActive_0" #[]))) then
        let mut l_graphicItem : JV := (<- JR.call this "getSelectedTool_0" #[])
        let _ := (<- JR.call l_graphicItem "mouseClicked_3" #[l_mouseEvent, (<- JR.call this "getXPixelsPerWorkAreaPixel_0" #[]), (<- JR.call this "getYPixelsPerWorkAreaPixel_0" #[])])
        pure ()
    else
        let _ := (<- JR.call this "setNewTool_0" #[])
        let mut l_graphicItem : JV := (<- JR.call this "getSelectedTool_0" #[])
        if JR.truth (<- JR.ne l_graphicItem JV.null) then
            let _ := (<- JR.call l_graphicItem "mouseClicked_3" #[l_mouseEvent, (<- JR.call this "getXPixelsPerWorkAreaPixel_0" #[]), (<- JR.call this "getYPixelsPerWorkAreaPixel_0" #[])])
            pure ()
        pure ()
    JR.setField (<- JR.getField this "grid") "isChanged" (JV.bool true)
    let _ := (<- JR.call this "repaint_0" #[])
    let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "updateTree_0" #[])
    let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "expand_0" #[])
    let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "repaint_0" #[])
    pure JV.null


def m_mouseEntered_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatusNoLog_1" #[(<- JR.call this "logMouseEvent_1" #[l_mouseEvent])])
    pure JV.null


def m_mouseExited_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatusNoLog_1" #[(<- JR.call this "logMouseEvent_1" #[l_mouseEvent])])
    pure JV.null


def m_mousePressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatusNoLog_1" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "MouseStrings" "getInstance_0" #[]) "MOUSE_PRESSED_LABEL") (<- JR.call this "logMouseEvent_1" #[l_mouseEvent]))])
    if JR.truth (<- JR.ne (<- JR.call this "getSelectedTool_0" #[]) JV.null) then
        let mut l_graphicItem : JV := (<- JR.call this "getSelectedTool_0" #[])
        let _ := (<- JR.call l_graphicItem "mousePressed_3" #[l_mouseEvent, (<- JR.call this "getXPixelsPerWorkAreaPixel_0" #[]), (<- JR.call this "getYPixelsPerWorkAreaPixel_0" #[])])
        pure ()
    let _ := (<- JR.callInherited this "CanvasJPanel" "requestFocus_0" #[])
    JR.setField (<- JR.getField this "grid") "isChanged" (JV.bool true)
    let _ := (<- JR.call this "repaint_0" #[])
    pure JV.null


def m_mouseReleased_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatusNoLog_1" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "MouseStrings" "getInstance_0" #[]) "MOUSE_RELEASED_LABEL") (<- JR.call this "logMouseEvent_1" #[l_mouseEvent]))])
    let mut l_graphicItem : JV := (<- JR.call this "getSelectedTool_0" #[])
    if JR.truth (<- JR.ne l_graphicItem JV.null) then
        let _ := (<- JR.call l_graphicItem "mouseReleased_3" #[l_mouseEvent, (<- JR.call this "getXPixelsPerWorkAreaPixel_0" #[]), (<- JR.call this "getYPixelsPerWorkAreaPixel_0" #[])])
        pure ()
    let _ := (<- JR.callInherited this "CanvasJPanel" "requestFocus_0" #[])
    JR.setField (<- JR.getField this "grid") "isChanged" (JV.bool true)
    let _ := (<- JR.call this "repaint_0" #[])
    pure JV.null


def m_mouseDragged_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatusNoLog_1" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "MouseStrings" "getInstance_0" #[]) "MOUSE_DRAGGED_LABEL") (<- JR.call this "logMouseEvent_1" #[l_mouseEvent]))])
    let mut l_graphicItem : JV := (<- JR.call this "getSelectedTool_0" #[])
    if JR.truth (<- JR.ne l_graphicItem JV.null) then
        let _ := (<- JR.call l_graphicItem "mouseDragged_3" #[l_mouseEvent, (<- JR.call this "getXPixelsPerWorkAreaPixel_0" #[]), (<- JR.call this "getYPixelsPerWorkAreaPixel_0" #[])])
        pure ()
    let _ := (<- JR.callInherited this "CanvasJPanel" "requestFocus_0" #[])
    JR.setField (<- JR.getField this "grid") "isChanged" (JV.bool true)
    let _ := (<- JR.call this "repaint_0" #[])
    pure JV.null


def m_mouseMoved_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatusNoLog_1" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "MouseStrings" "getInstance_0" #[]) "MOUSE_MOVED_LABEL") (<- JR.call this "logMouseEvent_1" #[l_mouseEvent]))])
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.call this "getSelectedTool_0" #[]) JV.null) (do pure (<- JR.call (<- JR.call this "getSelectedTool_0" #[]) "isActive_0" #[]))) then
        let mut l_graphicItem : JV := (<- JR.call this "getSelectedTool_0" #[])
        let _ := (<- JR.call l_graphicItem "mouseMoved_3" #[l_mouseEvent, (<- JR.call this "getXPixelsPerWorkAreaPixel_0" #[]), (<- JR.call this "getYPixelsPerWorkAreaPixel_0" #[])])
        pure ()
    let _ := (<- JR.callInherited this "CanvasJPanel" "requestFocus_0" #[])
    JR.setField (<- JR.getField this "grid") "isChanged" (JV.bool true)
    let _ := (<- JR.call this "repaint_0" #[])
    pure JV.null


def m_logMouseEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "PositionStrings" "getInstance_0" #[]) "X_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.div (<- JR.call l_mouseEvent "getX_0" #[]) (<- JR.call this "getXPixelsPerWorkAreaPixel_0" #[]))])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "PositionStrings" "getInstance_0" #[]) "Y_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.div (<- JR.call l_mouseEvent "getY_0" #[]) (<- JR.call this "getYPixelsPerWorkAreaPixel_0" #[]))])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_keyPressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatus_1" #[(JV.str "Key Pressed")])
    try
        let mut l_graphicItemArray : JV := (<- JR.call (<- JR.call (<- JR.getField this "graphicItemHashMap") "keySet_0" #[]) "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_graphicItemArray))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_graphicItemInterface : JV := (<- JR.call (<- JR.getField this "graphicItemHashMap") "get_1" #[(<- JR.aget l_graphicItemArray l_index)])
                let mut l_keyCode : JV := (JR.asI (<- JR.call l_keyEvent "getKeyCode_0" #[]))
                if JR.truth (<- JR.call l_graphicItemInterface "isActive_0" #[]) then
                    if JR.truth (<- JR.eq l_keyCode (<- JR.getField l_keyEvent "VK_UP")) then
                        let _ := (<- JR.call l_graphicItemInterface "translate_2" #[(JV.int 0), (JV.int (-1))])
                        pure ()
                    else
                        if JR.truth (<- JR.eq l_keyCode (<- JR.getField l_keyEvent "VK_DOWN")) then
                            let _ := (<- JR.call l_graphicItemInterface "translate_2" #[(JV.int 0), (JV.int 1)])
                            pure ()
                        else
                            if JR.truth (<- JR.eq l_keyCode (<- JR.getField l_keyEvent "VK_LEFT")) then
                                let _ := (<- JR.call l_graphicItemInterface "translate_2" #[(JV.int (-1)), (JV.int 0)])
                                pure ()
                            else
                                if JR.truth (<- JR.eq l_keyCode (<- JR.getField l_keyEvent "VK_RIGHT")) then
                                    let _ := (<- JR.call l_graphicItemInterface "translate_2" #[(JV.int 1), (JV.int 0)])
                                    pure ()
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "gameInputStrings") "KEY_PRESSED"), l_e])
            pure ()
        else
            throw jex5
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.call this "getSelectedTool_0" #[]) JV.null) (do pure (<- JR.call (<- JR.call this "getSelectedTool_0" #[]) "isActive_0" #[]))) then
        let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatus_1" #[(JV.str "Key Pressed for Tool")])
        let mut l_graphicItem : JV := (<- JR.call this "getSelectedTool_0" #[])
        let _ := (<- JR.call l_graphicItem "keyPressed_1" #[l_keyEvent])
        pure ()
    else
        let _ := (<- JR.call this "setNewTool_0" #[])
        pure ()
    JR.setField (<- JR.getField this "grid") "isChanged" (JV.bool true)
    let _ := (<- JR.call this "repaint_0" #[])
    pure JV.null


def m_keyReleased_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_keyTyped_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_delete_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "remove_1" #[(<- JR.call l_evt "getTreeNode_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "updateTree_0" #[])
    let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "expand_0" #[])
    let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "repaint_0" #[])
    pure JV.null


def m_deselect_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let mut l_graphicItemInterface : JV := (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "get_1" #[(<- JR.call l_evt "getTreeNode_0" #[])])
    if JR.truth (<- JR.ne l_graphicItemInterface JV.null) then
        let _ := (<- JR.call l_graphicItemInterface "setColor_1" #[(<- JR.getStatic "Color" "WHITE")])
        let _ := (<- JR.call l_graphicItemInterface "deactivate_0" #[])
        let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "repaint_0" #[])
        pure ()
    pure JV.null


def m_highlight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let mut l_graphicItemInterface : JV := (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "get_1" #[(<- JR.call l_evt "getTreeNode_0" #[])])
    if JR.truth (<- JR.ne l_graphicItemInterface JV.null) then
        let _ := (<- JR.call l_graphicItemInterface "setColor_1" #[(<- JR.getStatic "Color" "YELLOW")])
        let _ := (<- JR.call l_graphicItemInterface "activate_0" #[])
        let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "repaint_0" #[])
        pure ()
    pure JV.null


def m_duplicate_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_newCanvasJPanel : JV := (<- JR.new "CanvasJPanel" #[(<- JR.getField this "workAreaJTreeJPanel"), (<- JR.callInherited this "CanvasJPanel" "getSize_0" #[]), (<- JR.call (<- JR.call this "getCanvasDimension_0" #[]) "getWidth_0" #[]), (<- JR.call (<- JR.call this "getCanvasDimension_0" #[]) "getHeight_0" #[])])
    let _ := (<- JR.call l_newCanvasJPanel "setGrid_1" #[(<- JR.call (<- JR.call this "getGrid_0" #[]) "getGrid_0" #[])])
    let _ := (<- JR.call l_newCanvasJPanel "setAngle_1" #[(<- JR.call this "getAngle_0" #[])])
    let _ := (<- JR.call l_newCanvasJPanel "duplicateGraphicItemHashMap_1" #[(<- JR.call this "getGraphicItemHashMap_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "updateTree_0" #[])
    let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "expand_0" #[])
    let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "repaint_0" #[])
    return l_newCanvasJPanel


def m_duplicate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    let mut l_treeNode : JV := (<- JR.call l_event "getTreeNode_0" #[])
    let mut l_graphicItem : JV := (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "get_1" #[l_treeNode])
    if JR.truth (<- JR.ne l_graphicItem JV.null) then
        let _ := (<- JR.call this "duplicateGraphicItem_1" #[l_graphicItem])
        let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "updateTree_0" #[])
        let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "expand_0" #[])
        let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "repaint_0" #[])
        pure ()
    pure JV.null


def m_rotate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    let mut l_treeNode : JV := (<- JR.call l_event "getTreeNode_0" #[])
    let mut l_graphicItem : JV := (<- JR.call (<- JR.call this "getGraphicItemHashMap_0" #[]) "get_1" #[l_treeNode])
    if JR.truth (<- JR.ne l_graphicItem JV.null) then
        let _ := (<- JR.call l_graphicItem "addAngle_1" #[(<- JR.call l_event "getAngle_0" #[])])
        pure ()
    pure JV.null


def m_getCanvasDimension_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "canvasDimension")


def m_setCanvasDimension_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_canvasDimension : JV := (JR.arg jargs 0)
    JR.setField this "canvasDimension" l_canvasDimension
    pure JV.null


def m_getGrid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "grid")


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_workAreaJTreeJPanel : JV := (JR.arg jargs 0)
    let mut l_dimension : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    JR.setField this "grid" (<- JR.new "Grid" #[])
    try
        JR.setField this "workAreaJTreeJPanel" l_workAreaJTreeJPanel
        let _ := (<- JR.call this "initComponents_0" #[])
        let _ := (<- JR.call this "initMyComponents_0" #[])
        let _ := (<- JR.callInherited this "CanvasJPanel" "setSize_1" #[l_dimension])
        let _ := (<- JR.call this "setCanvasSize_2" #[l_x, l_y])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.callStatic "LOGGING" "contains_1" #[(<- JR.getStatic "LOGGING" "GRAPHICSCREATION")]) then
                let _ := (<- JR.call (<- JR.getField this "guiLog") "put_4" #[(JV.str "Constructor Error"), this, (JV.str "contructor"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_workAreaJTreeJPanel : JV := (JR.arg jargs 0)
    let mut l_dimension : JV := (JR.arg jargs 1)
    let mut l_canvasDom : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    JR.setField this "grid" (<- JR.new "Grid" #[(<- JR.call l_canvasDom "getGrid_0" #[])])
    try
        JR.setField this "workAreaJTreeJPanel" l_workAreaJTreeJPanel
        let _ := (<- JR.call this "initComponents_0" #[])
        let _ := (<- JR.call this "initMyComponents_0" #[])
        let _ := (<- JR.callInherited this "CanvasJPanel" "setSize_1" #[l_dimension])
        let _ := (<- JR.call this "setCanvasSize_2" #[(<- JR.call (<- JR.call l_canvasDom "getDimension_0" #[]) "getWidth_0" #[]), (<- JR.call (<- JR.call l_canvasDom "getDimension_0" #[]) "getHeight_0" #[])])
        JR.setField this "graphicItemHashMap" (<- JR.call l_canvasDom "getGraphicItemHashMap_0" #[])
        let mut l_graphicItemArray : JV := (<- JR.call (<- JR.call (<- JR.getField this "graphicItemHashMap") "keySet_0" #[]) "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_graphicItemArray))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_graphicItemTreeNode : JV := (<- JR.aget l_graphicItemArray l_index)
                let _ := (<- JR.call (<- JR.getField this "canvasTreeNode") "add_1" #[l_graphicItemTreeNode])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call this "repaint_0" #[])
        let _ := (<- JR.call this "setAngle_1" #[(<- JR.call l_canvasDom "getAngle_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "updateTree_0" #[])
        let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "expand_0" #[])
        let _ := (<- JR.call (<- JR.getField this "workAreaJTreeJPanel") "repaint_0" #[])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.callStatic "LOGGING" "contains_1" #[(<- JR.getStatic "LOGGING" "GRAPHICSCREATION")]) then
                let _ := (<- JR.call (<- JR.getField this "guiLog") "put_4" #[(JV.str "Constructor Error"), this, (JV.str "contructor"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure this

initialize JR.registerClass {
    name := "CanvasJPanel",
    javaName := "org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel",
    super := "JPanel",
    interfaces := #["MouseListener", "MouseMotionListener", "KeyListener", "MyGraphicItemEventListener"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("guiLog", JV.null), ("gameInputStrings", JV.null), ("selectedTool", JV.null), ("graphicItemHashMap", JV.null), ("canvasDimension", JV.null), ("angle", (JV.double 0.0)), ("canvasTreeNode", JV.null), ("frameLabel", JV.null), ("workAreaJTreeJPanel", JV.null), ("grid", JV.null)],
    statics := #[("frame", (JR.asI (JV.int 0))), ("gridColor", JV.null), ("backgroundColor", JV.null)],
    methods := #[
        ("initMyComponents_0", #[], false, m_initMyComponents_0), 
        ("getTreeNode_0", #[], false, m_getTreeNode_0), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("setCanvasSize_2", #["int", "int"], false, m_setCanvasSize_2), 
        ("setGrid_1", #["GPoint"], false, m_setGrid_1), 
        ("setGrid_2", #["int", "int"], false, m_setGrid_2), 
        ("setDefaultGrid_0", #[], false, m_setDefaultGrid_0), 
        ("getAngle_0", #[], false, m_getAngle_0), 
        ("setAngle_1", #["double"], false, m_setAngle_1), 
        ("addAngle_1", #["double"], false, m_addAngle_1), 
        ("explodeAll_0", #[], false, m_explodeAll_0), 
        ("explode_2", #["int", "int"], false, m_explode_2), 
        ("mirror_0", #[], false, m_mirror_0), 
        ("center_0", #[], false, m_center_0), 
        ("setNewTool_0", #[], false, m_setNewTool_0), 
        ("duplicateGraphicItem_1", #["GraphicItemInterface"], false, m_duplicateGraphicItem_1), 
        ("duplicateGraphicItemHashMap_1", #["HashMap"], false, m_duplicateGraphicItemHashMap_1), 
        ("getGraphicItemHashMap_0", #[], false, m_getGraphicItemHashMap_0), 
        ("getXPixelsPerWorkAreaPixel_0", #[], false, m_getXPixelsPerWorkAreaPixel_0), 
        ("getYPixelsPerWorkAreaPixel_0", #[], false, m_getYPixelsPerWorkAreaPixel_0), 
        ("getSelectedTool_0", #[], false, m_getSelectedTool_0), 
        ("drawItems_1", #["Graphics"], false, m_drawItems_1), 
        ("drawGrid_1", #["Graphics"], false, m_drawGrid_1), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("repaint_0", #[], false, m_repaint_0), 
        ("toDom_0", #[], false, m_toDom_0), 
        ("changed_0", #[], false, m_changed_0), 
        ("mouseClicked_1", #["MouseEvent"], false, m_mouseClicked_1), 
        ("mouseEntered_1", #["MouseEvent"], false, m_mouseEntered_1), 
        ("mouseExited_1", #["MouseEvent"], false, m_mouseExited_1), 
        ("mousePressed_1", #["MouseEvent"], false, m_mousePressed_1), 
        ("mouseReleased_1", #["MouseEvent"], false, m_mouseReleased_1), 
        ("mouseDragged_1", #["MouseEvent"], false, m_mouseDragged_1), 
        ("mouseMoved_1", #["MouseEvent"], false, m_mouseMoved_1), 
        ("logMouseEvent_1", #["MouseEvent"], false, m_logMouseEvent_1), 
        ("keyPressed_1", #["KeyEvent"], false, m_keyPressed_1), 
        ("keyReleased_1", #["KeyEvent"], false, m_keyReleased_1), 
        ("keyTyped_1", #["KeyEvent"], false, m_keyTyped_1), 
        ("delete_1", #["MyGraphicItemEvent"], false, m_delete_1), 
        ("deselect_1", #["MyGraphicItemEvent"], false, m_deselect_1), 
        ("highlight_1", #["MyGraphicItemEvent"], false, m_highlight_1), 
        ("duplicate_0", #[], false, m_duplicate_0), 
        ("duplicate_1", #["MyGraphicItemEvent"], false, m_duplicate_1), 
        ("rotate_1", #["MyGraphicItemEvent"], false, m_rotate_1), 
        ("getCanvasDimension_0", #[], false, m_getCanvasDimension_0), 
        ("setCanvasDimension_1", #["IntegerDimension"], false, m_setCanvasDimension_1), 
        ("getGrid_0", #[], false, m_getGrid_0), 
        ("jinit_4", #["WorkAreaJTreeJPanel", "Dimension", "int", "int"], false, jinit_4), 
        ("jinit_3", #["WorkAreaJTreeJPanel", "Dimension", "CanvasDom"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CanvasJPanel


