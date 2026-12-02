-- Generated Code Do Not Modify
-- package org.allbinary.collision
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RectangleCollisionUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isCollision_2_Rectangle_GPoint (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle : JV := (JR.arg jargs 0)
    let mut l_point : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.gt (<- JR.call l_point "getX_0" #[]) ((<- JR.add (<- JR.getField l_rectangle "x") (<- JR.call l_rectangle "getWidth_0" #[])))) (do pure (<- JR.gt (<- JR.call l_point "getY_0" #[]) ((<- JR.add (<- JR.getField l_rectangle "y") (<- JR.call l_rectangle "getHeight_0" #[])))))) (do pure (<- JR.lt (<- JR.call l_point "getX_0" #[]) (<- JR.getField l_rectangle "x")))) (do pure (<- JR.lt (<- JR.call l_point "getY_0" #[]) (<- JR.getField l_rectangle "y")))) then
        return (JV.bool false)
    else
        return (JV.bool true)
    pure JV.null


def m_isCollision_2_Rectangle_Rectangle (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle1 : JV := (JR.arg jargs 0)
    let mut l_rectangle2 : JV := (JR.arg jargs 1)
    return (<- JR.callStatic "RectangleCollisionUtil" "isCollision_8" #[(<- JR.getField l_rectangle1 "x"), (<- JR.getField l_rectangle1 "y"), (<- JR.add (<- JR.getField l_rectangle1 "x") (<- JR.getField l_rectangle1 "width")), (<- JR.add (<- JR.getField l_rectangle1 "y") (<- JR.getField l_rectangle1 "height")), (<- JR.getField l_rectangle2 "x"), (<- JR.getField l_rectangle2 "y"), (<- JR.add (<- JR.getField l_rectangle2 "x") (<- JR.getField l_rectangle2 "width")), (<- JR.add (<- JR.getField l_rectangle2 "y") (<- JR.getField l_rectangle2 "height"))])


def m_isCollision_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectX1 : JV := (JR.asI (JR.arg jargs 0))
    let mut l_rectY1 : JV := (JR.asI (JR.arg jargs 1))
    let mut l_rectX2 : JV := (JR.asI (JR.arg jargs 2))
    let mut l_rectY2 : JV := (JR.asI (JR.arg jargs 3))
    let mut l_rect2X1 : JV := (JR.asI (JR.arg jargs 4))
    let mut l_rect2Y1 : JV := (JR.asI (JR.arg jargs 5))
    let mut l_rect2X2 : JV := (JR.asI (JR.arg jargs 6))
    let mut l_rect2Y2 : JV := (JR.asI (JR.arg jargs 7))
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.ge l_rect2X1 l_rectX2) (do pure (<- JR.ge l_rect2Y1 l_rectY2))) (do pure (<- JR.le l_rect2X2 l_rectX1))) (do pure (<- JR.le l_rect2Y2 l_rectY1))) then
        return (JV.bool false)
    else
        return (JV.bool true)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RectangleCollisionUtil",
    javaName := "org.allbinary.collision.RectangleCollisionUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("isCollision_2", #["Rectangle", "GPoint"], true, m_isCollision_2_Rectangle_GPoint), 
        ("isCollision_2", #["Rectangle", "Rectangle"], true, m_isCollision_2_Rectangle_Rectangle), 
        ("isCollision_8", #["int", "int", "int", "int", "int", "int", "int", "int"], true, m_isCollision_8), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RectangleCollisionUtil


