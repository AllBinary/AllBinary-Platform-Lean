-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.tools
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SelectionTool

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "active" (JV.bool true)
    JR.setField this "rectColor" (<- JR.new "Color" #[(<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED") "intValue_0" #[])])
    JR.setField this "startPoint" (<- JR.getField (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "ZERO_ZERO")
    JR.setField this "endPoint" (<- JR.getField this "startPoint")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_color : JV := (JR.arg jargs 0)
    pure JV.null


def m_getTreeNode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getPointsInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_setPointsInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_points : JV := (JR.arg jargs 0)
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_isActive_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "active")


def m_deactivate_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_activate_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_setFulcrumPoint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    pure JV.null


def m_translate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def m_setRotate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_theta : JV := (JR.asD (JR.arg jargs 0))
    pure JV.null


def m_addRotate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_theta : JV := (JR.asD (JR.arg jargs 0))
    pure JV.null


def m_setAngle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asD (JR.arg jargs 0))
    pure JV.null


def m_addAngle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asD (JR.arg jargs 0))
    pure JV.null


def m_getAngle_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (JV.double 0.0))


def m_makeSelection_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xRect : JV := (JR.asI (<- JR.call this "getXRect_0" #[]))
    let mut l_xRect2 : JV := (JR.asI (<- JR.add (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "endPoint") "getX_0" #[]) (<- JR.call (<- JR.getField this "startPoint") "getX_0" #[]))]) l_xRect))
    let mut l_yRect : JV := (JR.asI (<- JR.call this "getYRect_0" #[]))
    let mut l_yRect2 : JV := (JR.asI (<- JR.add (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "endPoint") "getY_0" #[]) (<- JR.call (<- JR.getField this "startPoint") "getY_0" #[]))]) l_yRect))
    let mut l_hashMap : JV := (<- JR.call (<- JR.getField this "canvasJPanel") "getGraphicItemHashMap_0" #[])
    let mut l_graphicItemArray : JV := (<- JR.call (<- JR.call l_hashMap "keySet_0" #[]) "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_graphicItemArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_item : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.aget l_graphicItemArray l_index)])
            if JR.truth (<- JR.eq (<- JR.call l_item "getName_0" #[]) (<- JR.callStatic "LinesGraphicItem" "getStaticName_0" #[])) then
                if JR.truth (<- JR.callStatic "RectangleCollisionPointUtil" "allPointsInsideCell_7" #[l_xRect, l_yRect, l_xRect2, l_yRect2, (<- JR.call (<- JR.call l_item "getPointsInterface_0" #[]) "getPoints_0" #[]), (<- JR.call (<- JR.getField this "canvasJPanel") "getXPixelsPerWorkAreaPixel_0" #[]), (<- JR.call (<- JR.getField this "canvasJPanel") "getYPixelsPerWorkAreaPixel_0" #[])]) then
                    let _ := (<- JR.call l_item "setColor_1" #[(<- JR.getStatic "Color" "YELLOW")])
                    let _ := (<- JR.call l_item "activate_0" #[])
                    pure ()
                else
                    if JR.truth (JR.not (<- JR.getField this "controlIdDown")) then
                        let _ := (<- JR.call l_item "setColor_1" #[(<- JR.getStatic "Color" "WHITE")])
                        let _ := (<- JR.call l_item "deactivate_0" #[])
                        pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_getXRect_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_xDiff : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "endPoint") "getX_0" #[]) (<- JR.call (<- JR.getField this "startPoint") "getX_0" #[])))
    let mut l_xRect : JV := (JR.asI (<- JR.call (<- JR.getField this "startPoint") "getX_0" #[]))
    if JR.truth (<- JR.lt l_xDiff (JV.int 0)) then
        l_xRect := (JR.asI (<- JR.call (<- JR.getField this "endPoint") "getX_0" #[]))
        pure ()
    return (JR.asI l_xRect)


def m_getYRect_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_yDiff : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "endPoint") "getY_0" #[]) (<- JR.call (<- JR.getField this "startPoint") "getY_0" #[])))
    let mut l_yRect : JV := (JR.asI (<- JR.call (<- JR.getField this "startPoint") "getY_0" #[]))
    if JR.truth (<- JR.lt l_yDiff (JV.int 0)) then
        l_yRect := (JR.asI (<- JR.call (<- JR.getField this "endPoint") "getY_0" #[]))
        pure ()
    return (JR.asI l_yRect)


def m_paint_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_g : JV := (JR.arg jargs 0)
    let mut l_canvasAngle : JV := (JR.arg jargs 1)
    let mut l_dimension : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    let _ := (<- JR.call l_g "setColor_1" #[(<- JR.getField this "rectColor")])
    let mut l_xRect : JV := (JR.asI (<- JR.call this "getXRect_0" #[]))
    let mut l_width : JV := (JR.asI (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "endPoint") "getX_0" #[]) (<- JR.call (<- JR.getField this "startPoint") "getX_0" #[]))]))
    let mut l_yRect : JV := (JR.asI (<- JR.call this "getYRect_0" #[]))
    let mut l_height : JV := (JR.asI (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "endPoint") "getY_0" #[]) (<- JR.call (<- JR.getField this "startPoint") "getY_0" #[]))]))
    let _ := (<- JR.call l_g "drawRect_4" #[l_xRect, l_yRect, l_width, l_height])
    pure JV.null


def m_toDom_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_canvasDom : JV := (JR.arg jargs 0)
    return JV.null


def m_removePoint_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_addPoint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "SelectionTool" "NAME")


def m_getStaticName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "SelectionTool" "NAME")


def m_mouseClicked_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let mut l_xPixelsPerCell : JV := (JR.asI (JR.arg jargs 1))
    let mut l_yPixelsPerCell : JV := (JR.asI (JR.arg jargs 2))
    pure JV.null


def m_mouseMoved_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let mut l_xPixelsPerCell : JV := (JR.asI (JR.arg jargs 1))
    let mut l_yPixelsPerCell : JV := (JR.asI (JR.arg jargs 2))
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
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.callStatic "MouseStrings" "getInstance_0" #[]) "MOUSE_PRESSED")])
    JR.setField this "startPoint" (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(<- JR.call l_mouseEvent "getX_0" #[]), (<- JR.call l_mouseEvent "getY_0" #[])])
    JR.setField this "endPoint" (<- JR.getField this "startPoint")
    pure JV.null


def m_mouseReleased_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let mut l_xPixelsPerCell : JV := (JR.asI (JR.arg jargs 1))
    let mut l_yPixelsPerCell : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.callStatic "MouseStrings" "getInstance_0" #[]) "MOUSE_RELEASED")])
    JR.setField this "endPoint" (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(<- JR.call l_mouseEvent "getX_0" #[]), (<- JR.call l_mouseEvent "getY_0" #[])])
    JR.setField this "active" (JV.bool false)
    let _ := (<- JR.call this "makeSelection_0" #[])
    pure JV.null


def m_mouseDragged_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseEvent : JV := (JR.arg jargs 0)
    let mut l_xPixelsPerCell : JV := (JR.asI (JR.arg jargs 1))
    let mut l_yPixelsPerCell : JV := (JR.asI (JR.arg jargs 2))
    JR.setField this "endPoint" (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[(<- JR.call l_mouseEvent "getX_0" #[]), (<- JR.call l_mouseEvent "getY_0" #[])])
    pure JV.null


def m_keyPressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEvent : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.call l_keyEvent "getKeyCode_0" #[]) (<- JR.getField l_keyEvent "VK_CONTROL")) then
        JR.setField this "controlIdDown" (JV.bool true)
        pure ()
    pure JV.null


def m_keyReleased_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEvent : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.call l_keyEvent "getKeyCode_0" #[]) (<- JR.getField l_keyEvent "VK_CONTROL")) then
        JR.setField this "controlIdDown" (JV.bool false)
        pure ()
    pure JV.null


def m_keyTyped_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_duplicate_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_canvasJPanel : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "canvasJPanel" l_canvasJPanel
    pure this

initialize JR.registerClass {
    name := "SelectionTool",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.SelectionTool",
    super := "Object",
    interfaces := #["GraphicItemInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("canvasJPanel", JV.null), ("active", (JV.bool false)), ("controlIdDown", (JV.bool false)), ("rectColor", JV.null), ("startPoint", JV.null), ("endPoint", JV.null)],
    statics := #[("NAME", (JV.str "Selection Tool"))],
    methods := #[
        ("setColor_1", #["Color"], false, m_setColor_1), 
        ("getTreeNode_0", #[], false, m_getTreeNode_0), 
        ("getPointsInterface_0", #[], false, m_getPointsInterface_0), 
        ("setPointsInterface_1", #["Points"], false, m_setPointsInterface_1), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("isActive_0", #[], false, m_isActive_0), 
        ("deactivate_0", #[], false, m_deactivate_0), 
        ("activate_0", #[], false, m_activate_0), 
        ("setFulcrumPoint_1", #["GPoint"], false, m_setFulcrumPoint_1), 
        ("translate_2", #["int", "int"], false, m_translate_2), 
        ("setRotate_1", #["double"], false, m_setRotate_1), 
        ("addRotate_1", #["double"], false, m_addRotate_1), 
        ("setAngle_1", #["double"], false, m_setAngle_1), 
        ("addAngle_1", #["double"], false, m_addAngle_1), 
        ("getAngle_0", #[], false, m_getAngle_0), 
        ("makeSelection_0", #[], false, m_makeSelection_0), 
        ("getXRect_0", #[], false, m_getXRect_0), 
        ("getYRect_0", #[], false, m_getYRect_0), 
        ("paint_5", #["Graphics", "Double", "IntegerDimension", "int", "int"], false, m_paint_5), 
        ("toDom_1", #["CanvasDom"], false, m_toDom_1), 
        ("removePoint_0", #[], false, m_removePoint_0), 
        ("addPoint_1", #["GPoint"], false, m_addPoint_1), 
        ("getName_0", #[], false, m_getName_0), 
        ("getStaticName_0", #[], true, m_getStaticName_0), 
        ("mouseClicked_3", #["MouseEvent", "int", "int"], false, m_mouseClicked_3), 
        ("mouseMoved_3", #["MouseEvent", "int", "int"], false, m_mouseMoved_3), 
        ("mouseEntered_1", #["MouseEvent"], false, m_mouseEntered_1), 
        ("mouseExited_1", #["MouseEvent"], false, m_mouseExited_1), 
        ("mousePressed_3", #["MouseEvent", "int", "int"], false, m_mousePressed_3), 
        ("mouseReleased_3", #["MouseEvent", "int", "int"], false, m_mouseReleased_3), 
        ("mouseDragged_3", #["MouseEvent", "int", "int"], false, m_mouseDragged_3), 
        ("keyPressed_1", #["KeyEvent"], false, m_keyPressed_1), 
        ("keyReleased_1", #["KeyEvent"], false, m_keyReleased_1), 
        ("keyTyped_1", #["KeyEvent"], false, m_keyTyped_1), 
        ("duplicate_0", #[], false, m_duplicate_0), 
        ("jinit_1", #["CanvasJPanel"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SelectionTool


