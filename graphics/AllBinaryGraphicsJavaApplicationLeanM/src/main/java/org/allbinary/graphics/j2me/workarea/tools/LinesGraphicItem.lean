-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.tools
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LinesGraphicItem

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "gameInputStrings" (<- JR.callStatic "GameInputStrings" "getInstance_0" #[])
    JR.setField this "active" (JV.bool false)
    JR.setField this "theta" (JR.asD (JV.double 0.0))
    JR.setField this "color" (<- JR.new "Color" #[(<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "WHITE") "intValue_0" #[])])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "treeNode" (<- JR.new "DefaultMutableTreeNode" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "PointsDomUtil" "getInstance_0" #[]) "LINES") (<- JR.getStatic "LinesGraphicItem" "item"))])
    JR.setStatic "LinesGraphicItem" "item" (JR.inc (<- JR.getStatic "LinesGraphicItem" "item"))
    let _ := (<- JR.call (<- JR.getField this "points") "init_0" #[])
    JR.setField this "pointTreeNodeVector" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "fulcrumPoint" (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(JV.int 0), (JV.int 0)])
    pure JV.null


def m_translate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatus_1" #[(<- JR.concat (JV.str "Translating: ") (<- JR.call (<- JR.getField this "points") "getPoints_0" #[]))])
    let mut l_basicGraphicsPipeline : JV := (<- JR.new "BasicGraphicsPipeline" #[(<- JR.call (<- JR.getField this "points") "getPoints_0" #[])])
    let _ := (<- JR.call l_basicGraphicsPipeline "translate_2" #[l_x, l_y])
    JR.setField this "points" (<- JR.new "Points" #[])
    let _ := (<- JR.call (<- JR.getField this "points") "addPoints_1" #[(<- JR.call l_basicGraphicsPipeline "getMatrix_0" #[])])
    pure JV.null


def m_setRotate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_theta : JV := (JR.asD (JR.arg jargs 0))
    repeat
        if !(JR.truth (<- JR.gt l_theta (<- JR.mul (JV.double 2.0) (<- JR.getStatic "Math" "PI")))) then break
        l_theta := (JR.castLike l_theta (<- JR.sub l_theta (<- JR.mul (JV.double 2.0) (<- JR.getStatic "Math" "PI"))))
        pure ()
    repeat
        if !(JR.truth (<- JR.lt l_theta (JV.double 0.0))) then break
        l_theta := (JR.castLike l_theta (<- JR.add l_theta (<- JR.mul (JV.double 2.0) (<- JR.getStatic "Math" "PI"))))
        pure ()
    JR.setField this "theta" (JR.asD l_theta)
    pure JV.null


def m_addRotate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_theta : JV := (JR.asD (JR.arg jargs 0))
    let _ := (<- JR.call this "setRotate_1" #[(<- JR.add (<- JR.getField this "theta") l_theta)])
    pure JV.null


def m_setAngle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asD (JR.arg jargs 0))
    let _ := (<- JR.call this "setRotate_1" #[(<- JR.callStatic "Math" "toRadians_1" #[l_angle])])
    pure JV.null


def m_addAngle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asD (JR.arg jargs 0))
    let _ := (<- JR.call this "setRotate_1" #[(<- JR.add (<- JR.getField this "theta") (<- JR.callStatic "Math" "toRadians_1" #[l_angle]))])
    pure JV.null


def m_getTreeNode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "treeNode")


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "LinesGraphicItem" "NAME")


def m_getStaticName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "LinesGraphicItem" "NAME")


def m_addPoint_1_NodeList (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointNodes : JV := (JR.arg jargs 0)
    let mut l_list : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "getWithoutTextNodes_1" #[l_pointNodes])
    let mut l_xNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getField (<- JR.callStatic "PositionStrings" "getInstance_0" #[]) "X"), l_list])
    let mut l_xTextNode : JV := (<- JR.call l_xNode "getFirstChild_0" #[])
    let mut l_xInteger : JV := (<- JR.new "Integer" #[(<- JR.call l_xTextNode "getNodeValue_0" #[])])
    let mut l_yNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getField (<- JR.callStatic "PositionStrings" "getInstance_0" #[]) "Y"), l_list])
    let mut l_yTextNode : JV := (<- JR.call l_yNode "getFirstChild_0" #[])
    let mut l_yInteger : JV := (<- JR.new "Integer" #[(<- JR.call l_yTextNode "getNodeValue_0" #[])])
    let mut l_point : JV := (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(<- JR.call l_xInteger "intValue_0" #[]), (<- JR.call l_yInteger "intValue_0" #[])])
    let _ := (<- JR.call this "addPoint_1" #[l_point])
    pure JV.null


def m_addPoint_1_GPoint (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "points") "getPoints_0" #[]) "add_1" #[l_point])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_point "toString_0" #[]), this, (JV.str "addPoint")])
    let _ := (<- JR.call (<- JR.getField this "pointTreeNodeVector") "add_1" #[(<- JR.new "DefaultMutableTreeNode" #[(<- JR.call l_point "toString_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "treeNode") "add_1" #[(<- JR.call (<- JR.getField this "pointTreeNodeVector") "get_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "pointTreeNodeVector") "size_0" #[]) (JV.int 1))])])
    pure JV.null


def m_removePoint_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := JV.null
    if JR.truth (<- JR.gt (<- JR.call (<- JR.getField this "points") "getSize_0" #[]) (JV.int 0)) then
        let mut l_lastPoint : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "points") "getSize_0" #[]) (JV.int 1)))
        l_point := (<- JR.call (<- JR.call (<- JR.getField this "points") "getPoints_0" #[]) "removeAt_1" #[l_lastPoint])
        let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "pointTreeNodeVector") "size_0" #[]) (JV.int 1)))
        if JR.truth (<- JR.gt l_index (JV.int 0)) then
            let _ := (<- JR.call (<- JR.getField this "treeNode") "remove_1" #[(<- JR.call (<- JR.getField this "pointTreeNodeVector") "get_1" #[l_index])])
            let _ := (<- JR.call (<- JR.getField this "pointTreeNodeVector") "remove_1" #[l_index])
            pure ()
        pure ()
    return l_point


def m_isActive_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "active")


def m_deactivate_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "active" (JV.bool false)
    pure JV.null


def m_activate_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "active" (JV.bool true)
    pure JV.null


def m_duplicatePoints_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_point : JV := (<- JR.call l_list "get_1" #[l_index])
            if JR.truth (<- JR.ne l_point JV.null) then
                let _ := (<- JR.call (<- JR.call (<- JR.getField this "points") "getPoints_0" #[]) "add_1" #[(<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(<- JR.call l_point "getX_0" #[]), (<- JR.call l_point "getY_0" #[])])])
                let _ := (<- JR.call (<- JR.getField this "pointTreeNodeVector") "add_1" #[(<- JR.new "DefaultMutableTreeNode" #[(<- JR.call l_point "toString_0" #[])])])
                let _ := (<- JR.call (<- JR.getField this "treeNode") "add_1" #[(<- JR.call (<- JR.getField this "pointTreeNodeVector") "get_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "pointTreeNodeVector") "size_0" #[]) (JV.int 1))])])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_duplicate_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_linesGraphicItem : JV := (<- JR.new "LinesGraphicItem" #[])
    let _ := (<- JR.call l_linesGraphicItem "duplicatePoints_1" #[(<- JR.call (<- JR.getField this "points") "getPoints_0" #[])])
    let _ := (<- JR.call l_linesGraphicItem "deactivate_0" #[])
    return l_linesGraphicItem


def m_getAngle_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.getField this "theta")]))


def m_setFulcrumPoint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    JR.setField this "fulcrumPoint" l_point
    pure JV.null


def m_paint_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_g : JV := (JR.arg jargs 0)
    let mut l_canvasAngle : JV := (JR.arg jargs 1)
    let mut l_dimension : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    try
        let mut l_graphics : JV := l_g
        let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.call this "getColor_0" #[])])
        let _ := (<- JR.call l_graphics "setStroke_1" #[(<- JR.new "BasicStroke" #[l_x])])
        if JR.truth (<- JR.cand (<- JR.call this "isActive_0" #[]) (do pure (<- JR.ne (<- JR.getField this "currentMousePoint") JV.null))) then
            let _ := (<- JR.call (<- JR.call (<- JR.getField this "points") "getPoints_0" #[]) "add_1" #[(<- JR.getField this "currentMousePoint")])
            pure ()
        let mut l_tempPointVector : JV := (<- JR.call (<- JR.callStatic "PointsUtil" "getInstance_0" #[]) "doTransforms_3" #[(<- JR.call (<- JR.getField this "points") "getPoints_0" #[]), l_canvasAngle, (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(<- JR.call l_dimension "getWidth_0" #[]), (<- JR.call l_dimension "getHeight_0" #[])])])
        if JR.truth (<- JR.cand (<- JR.call this "isActive_0" #[]) (do pure (<- JR.ne (<- JR.getField this "currentMousePoint") JV.null))) then
            JR.setField this "currentMousePoint" (<- JR.call (<- JR.call (<- JR.getField this "points") "getPoints_0" #[]) "removeAt_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "points") "getSize_0" #[]) (JV.int 1))])
            pure ()
        let mut l_size : JV := (JR.asI (<- JR.call l_tempPointVector "size_0" #[]))
        let mut l_firstPoint : JV := JV.null
        if JR.truth (<- JR.gt l_size (JV.int 0)) then
            l_firstPoint := (<- JR.call l_tempPointVector "get_1" #[(JV.int 0)])
            pure ()
        if true then
            let mut l_index : JV := (JR.asI (JV.int 1))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_secondPoint : JV := (<- JR.call l_tempPointVector "get_1" #[l_index])
                let _ := (<- JR.call l_graphics "drawLine_4" #[(<- JR.sub ((<- JR.mul (<- JR.call l_firstPoint "getX_0" #[]) l_x)) ((<- JR.div l_x (JV.int 4)))), (<- JR.sub ((<- JR.mul (<- JR.call l_firstPoint "getY_0" #[]) l_y)) ((<- JR.div l_y (JV.int 4)))), (<- JR.sub ((<- JR.mul (<- JR.call l_secondPoint "getX_0" #[]) l_x)) ((<- JR.div l_x (JV.int 4)))), (<- JR.sub ((<- JR.mul (<- JR.call l_secondPoint "getY_0" #[]) l_y)) ((<- JR.div l_y (JV.int 4))))])
                l_firstPoint := l_secondPoint
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "mouseMoved"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_toDom_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_canvasDom : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.callStatic "PointsDomUtil" "getInstance_0" #[]) "toDom_2" #[l_canvasDom, (<- JR.call (<- JR.getField this "points") "getPoints_0" #[])])


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "points") "isValid_0" #[])


def m_getPointsInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "points")


def m_setPointsInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_points : JV := (JR.arg jargs 0)
    JR.setField this "points" l_points
    pure JV.null


def m_getColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "color")


def m_setColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_color : JV := (JR.arg jargs 0)
    JR.setField this "color" l_color
    pure JV.null


def m_mouseClicked_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    try
        let mut l_mousePoint : JV := (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(<- JR.getField (<- JR.call l_mouseEvent "getPoint_0" #[]) "x"), (<- JR.getField (<- JR.call l_mouseEvent "getPoint_0" #[]) "y")])
        if JR.truth (<- JR.eq ((<- JR.band (<- JR.call l_mouseEvent "getModifiers_0" #[]) (<- JR.getField l_mouseEvent "BUTTON1_MASK"))) (<- JR.getField l_mouseEvent "BUTTON1_MASK")) then
            let mut l_point : JV := (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(<- JR.div (<- JR.call l_mousePoint "getX_0" #[]) l_x), (<- JR.div (<- JR.call l_mousePoint "getY_0" #[]) l_y)])
            let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatus_1" #[(<- JR.concat (JV.str "Line Point Added: ") (<- JR.call l_point "toString_0" #[]))])
            let _ := (<- JR.call this "addPoint_1" #[l_point])
            pure ()
        else
            if JR.truth (<- JR.eq ((<- JR.band (<- JR.call l_mouseEvent "getModifiers_0" #[]) (<- JR.getField l_mouseEvent "BUTTON3_MASK"))) (<- JR.getField l_mouseEvent "BUTTON3_MASK")) then
                let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatus_1" #[(JV.str "Line Point Removed")])
                let _ := (<- JR.call this "removePoint_0" #[])
                pure ()
        JR.setField this "currentMousePoint" l_mousePoint
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "mouseMoved"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_mouseEntered_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_mouseExited_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_mousePressed_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let mut l_xPixelsPerCell : JV := (JR.asI (JR.arg jargs 1))
    let mut l_yPixelsPerCell : JV := (JR.asI (JR.arg jargs 2))
    pure JV.null


def m_mouseReleased_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let mut l_xPixelsPerCell : JV := (JR.asI (JR.arg jargs 1))
    let mut l_yPixelsPerCell : JV := (JR.asI (JR.arg jargs 2))
    pure JV.null


def m_mouseDragged_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let mut l_xPixelsPerCell : JV := (JR.asI (JR.arg jargs 1))
    let mut l_yPixelsPerCell : JV := (JR.asI (JR.arg jargs 2))
    pure JV.null


def m_mouseMoved_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    try
        let mut l_mousePoint : JV := (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(<- JR.getField (<- JR.call l_mouseEvent "getPoint_0" #[]) "x"), (<- JR.getField (<- JR.call l_mouseEvent "getPoint_0" #[]) "y")])
        let mut l_point : JV := (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(<- JR.div (<- JR.call l_mousePoint "getX_0" #[]) l_x), (<- JR.div (<- JR.call l_mousePoint "getY_0" #[]) l_y)])
        JR.setField this "currentMousePoint" l_point
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "mouseMoved"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def m_keyPressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEvent : JV := (JR.arg jargs 0)
    try
        let mut l_keyCode : JV := (JR.asI (<- JR.call l_keyEvent "getKeyCode_0" #[]))
        if JR.truth (<- JR.eq l_keyCode (<- JR.getField l_keyEvent "VK_ESCAPE")) then
            let _ := (<- JR.call (<- JR.callStatic "StatusFactory" "getInstance_0" #[]) "setStatus_1" #[(JV.str "Deactivated")])
            let _ := (<- JR.call this "deactivate_0" #[])
            pure ()
        else
            if JR.truth (<- JR.eq l_keyCode (<- JR.getField l_keyEvent "VK_UP")) then
                let _ := (<- JR.call this "translate_2" #[(JV.int 0), (JV.int (-1))])
                pure ()
            else
                if JR.truth (<- JR.eq l_keyCode (<- JR.getField l_keyEvent "VK_DOWN")) then
                    let _ := (<- JR.call this "translate_2" #[(JV.int 0), (JV.int 1)])
                    pure ()
                else
                    if JR.truth (<- JR.eq l_keyCode (<- JR.getField l_keyEvent "VK_LEFT")) then
                        let _ := (<- JR.call this "translate_2" #[(JV.int (-1)), (JV.int 0)])
                        pure ()
                    else
                        if JR.truth (<- JR.eq l_keyCode (<- JR.getField l_keyEvent "VK_RIGHT")) then
                            let _ := (<- JR.call this "translate_2" #[(JV.int 1), (JV.int 0)])
                            pure ()
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "gameInputStrings") "KEY_PRESSED"), l_e])
            pure ()
        else
            throw jex4
    pure JV.null


def m_keyReleased_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_keyTyped_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEvent : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "points" (<- JR.new "Points" #[])
    try
        let _ := (<- JR.call this "init_0" #[])
        JR.setField this "active" (JV.bool true)
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_linesNode : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "points" (<- JR.new "Points" #[])
    let _ := (<- JR.call this "init_0" #[])
    JR.setField this "active" (JV.bool false)
    let mut l_lineNodes : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "getWithoutTextNodes_1" #[(<- JR.call l_linesNode "getChildNodes_0" #[])])
    let mut l_numberOfLines : JV := (JR.asI (<- JR.call l_lineNodes "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_numberOfLines)) then break
            let mut l_lineNode : JV := (<- JR.call l_lineNodes "get_1" #[l_index])
            let mut l_pointNodes : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "getWithoutTextNodes_1" #[(<- JR.call l_lineNode "getChildNodes_0" #[])])
            let mut l_pointOneNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getField (<- JR.callStatic "PointsDomUtil" "getInstance_0" #[]) "POINTONE"), l_pointNodes])
            let _ := (<- JR.call this "addPoint_1" #[(<- JR.call l_pointOneNode "getChildNodes_0" #[])])
            if JR.truth (<- JR.eq l_index (<- JR.sub l_numberOfLines (JV.int 1))) then
                let mut l_pointTwoNode : JV := (<- JR.call (<- JR.callStatic "DomHelper" "getInstance_0" #[]) "searchNodeList_2" #[(<- JR.getField (<- JR.callStatic "PointsDomUtil" "getInstance_0" #[]) "POINTTWO"), l_pointNodes])
                let _ := (<- JR.call this "addPoint_1" #[(<- JR.call l_pointTwoNode "getChildNodes_0" #[])])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.eq l_numberOfLines (JV.int 0)) then
        throw (<- JR.new "Exception" #[(JV.str "Lines node does not contain a line")])
    pure this

initialize JR.registerClass {
    name := "LinesGraphicItem",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem",
    super := "Object",
    interfaces := #["GraphicItemInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("gameInputStrings", JV.null), ("treeNode", JV.null), ("pointTreeNodeVector", JV.null), ("currentMousePoint", JV.null), ("fulcrumPoint", JV.null), ("active", (JV.bool false)), ("theta", (JV.double 0.0)), ("color", JV.null), ("points", JV.null)],
    statics := #[("RECT", (JV.str "rect")), ("ARC", (JV.str "arc")), ("STRING", (JV.str "string")), ("CHAR", (JV.str "char")), ("IMAGE", (JV.str "image")), ("item", (JR.asI (JV.int 0))), ("NAME", (JV.str "Line Tool"))],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("translate_2", #["int", "int"], false, m_translate_2), 
        ("setRotate_1", #["double"], false, m_setRotate_1), 
        ("addRotate_1", #["double"], false, m_addRotate_1), 
        ("setAngle_1", #["double"], false, m_setAngle_1), 
        ("addAngle_1", #["double"], false, m_addAngle_1), 
        ("getTreeNode_0", #[], false, m_getTreeNode_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("getStaticName_0", #[], true, m_getStaticName_0), 
        ("addPoint_1", #["NodeList"], false, m_addPoint_1_NodeList), 
        ("addPoint_1", #["GPoint"], false, m_addPoint_1_GPoint), 
        ("removePoint_0", #[], false, m_removePoint_0), 
        ("isActive_0", #[], false, m_isActive_0), 
        ("deactivate_0", #[], false, m_deactivate_0), 
        ("activate_0", #[], false, m_activate_0), 
        ("duplicatePoints_1", #["BasicArrayList"], false, m_duplicatePoints_1), 
        ("duplicate_0", #[], false, m_duplicate_0), 
        ("getAngle_0", #[], false, m_getAngle_0), 
        ("setFulcrumPoint_1", #["GPoint"], false, m_setFulcrumPoint_1), 
        ("paint_5", #["Graphics", "Double", "IntegerDimension", "int", "int"], false, m_paint_5), 
        ("toDom_1", #["CanvasDom"], false, m_toDom_1), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("getPointsInterface_0", #[], false, m_getPointsInterface_0), 
        ("setPointsInterface_1", #["Points"], false, m_setPointsInterface_1), 
        ("getColor_0", #[], false, m_getColor_0), 
        ("setColor_1", #["Color"], false, m_setColor_1), 
        ("mouseClicked_3", #["MouseEvent", "int", "int"], false, m_mouseClicked_3), 
        ("mouseEntered_1", #["MouseEvent"], false, m_mouseEntered_1), 
        ("mouseExited_1", #["MouseEvent"], false, m_mouseExited_1), 
        ("mousePressed_3", #["MouseEvent", "int", "int"], false, m_mousePressed_3), 
        ("mouseReleased_3", #["MouseEvent", "int", "int"], false, m_mouseReleased_3), 
        ("mouseDragged_3", #["MouseEvent", "int", "int"], false, m_mouseDragged_3), 
        ("mouseMoved_3", #["MouseEvent", "int", "int"], false, m_mouseMoved_3), 
        ("keyPressed_1", #["KeyEvent"], false, m_keyPressed_1), 
        ("keyReleased_1", #["KeyEvent"], false, m_keyReleased_1), 
        ("keyTyped_1", #["KeyEvent"], false, m_keyTyped_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["Node"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LinesGraphicItem


