-- Generated Code Do Not Modify
-- package org.allbinary.game.health
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HealthBarThreedAnimation

def jfields (this : JV) : JM JV := do
    JR.setField this "basicColorFactory_HealthBarThreedAnimation" (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[])
    JR.setField this "object3dProcessor" (<- JR.call (<- JR.callStatic "Object3dProcessorUtil" "getInstance_0" #[]) "getInstanceObject3dProcessor_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_updateColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_colorBufferList : JV := (<- JR.call (<- JR.call (<- JR.getField this "rectangle") "getVertices_0" #[]) "getColor4BufferList_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_colorBufferList "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI l_size)
        repeat
            let jtemp2 : JV := (JR.dec l_index)
            l_index := jtemp2
            
            if !(JR.truth (<- JR.ge jtemp2 (JV.int 0))) then break
            let _ := (<- JR.call l_colorBufferList "set_2" #[l_index, (<- JR.getInherited this "HealthBarThreedAnimation" "basicColor")])
            pure ()
        pure ()
    pure JV.null


def m_updateSize_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_number3dBufferList : JV := (<- JR.call (<- JR.call (<- JR.getField this "rectangle") "getVertices_0" #[]) "getPointsOnFacesNumber3dBufferList_0" #[])
    let mut l_width : JV := (JR.asI (<- JR.getInherited this "HealthBarThreedAnimation" "x2"))
    let mut l_height : JV := (JR.asI (<- JR.mul (<- JR.getInherited this "HealthBarThreedAnimation" "thickness") (JV.int 2)))
    let mut l_segsH : JV := (JR.asI (JV.int 1))
    let mut l_segsW : JV := (JR.asI (JV.int 1))
    let mut l_row : JV := (JR.asI (JV.int 0))
    let mut l_col : JV := (JR.asI (JV.int 0))
    let mut l_w : JV := (JR.asF (JR.toF (<- JR.div l_width l_segsW)))
    let mut l_h : JV := (JR.asF (JR.toF (<- JR.div l_height l_segsH)))
    let mut l_width5 : JV := (JR.asF (<- JR.div (JR.toF l_width) (JV.float 2.0)))
    let mut l_height5 : JV := (JR.asF (<- JR.div (JR.toF l_height) (JV.float 2.0)))
    let mut l_index : JV := (JR.asI (JV.int 0))
    if true then
        l_row := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.le l_row l_segsH)) then break
            if true then
                l_col := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.le l_col l_segsW)) then break
                    let jtemp4 : JV := l_index
                    l_index := (JR.inc jtemp4)
                    let _ := (<- JR.call l_number3dBufferList "set_4" #[jtemp4, (<- JR.sub (<- JR.mul (JR.toF l_col) l_w) l_width5), (<- JR.sub (<- JR.mul (JR.toF l_row) l_h) l_height5), (JV.float 0.0)])
                    l_col := (JR.inc l_col)
                    pure ()
                pure ()
            l_row := (JR.inc l_row)
            pure ()
        pure ()
    pure JV.null


def m_onHealthChange_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_newX2 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.callSuper "HealthBarAnimation" this "onHealthChange_1" #[l_newX2])
    let _ := (<- JR.call this "updateColor_0" #[])
    let _ := (<- JR.call this "updateSize_0" #[])
    pure JV.null


def m_paintThreedXYZ_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_z : JV := (JR.asI (JR.arg jargs 3))
    let mut l_openGLESGraphics : JV := l_graphics
    let mut l_gl : JV := (<- JR.call l_openGLESGraphics "getGl10_0" #[])
    let mut l_viewPosition : JV := (<- JR.call (<- JR.getInherited this "HealthBarThreedAnimation" "allbinaryLayer") "getViewPosition_0" #[])
    let mut l_positionNumber3d : JV := (<- JR.call (<- JR.getField this "rectangle") "getPosition_0" #[])
    JR.setField l_positionNumber3d "x" (JR.asF (JR.neg ((JR.toF (<- JR.call l_viewPosition "getX_0" #[])))))
    JR.setField l_positionNumber3d "z" (JR.asF (JR.neg ((JR.toF (<- JR.call l_viewPosition "getY_0" #[])))))
    JR.setField l_positionNumber3d "y" (JR.asF (JR.toF (<- JR.add (<- JR.call l_viewPosition "getZ_0" #[]) (<- JR.call (<- JR.getInherited this "HealthBarThreedAnimation" "allbinaryLayer") "getHeight_0" #[]))))
    let _ := (<- JR.call (<- JR.getField this "object3dProcessor") "drawObject_2" #[l_gl, (<- JR.getField this "rectangle")])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    let mut l_location : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "HealthBarAnimation" this #[l_layerInterface, l_location]
    let _ <- jfields this
    JR.setInherited this "HealthBarThreedAnimation" "basicColor" (<- JR.getField (<- JR.getField this "basicColorFactory_HealthBarThreedAnimation") "GREEN")
    JR.setInherited this "HealthBarThreedAnimation" "colorP" (<- JR.call (<- JR.getInherited this "HealthBarThreedAnimation" "basicColor") "intValue_0" #[])
    JR.setField this "rectangle" (<- JR.new "Rectangle" #[(JV.int 0), (JV.int 0), (JV.int 1), (JV.int 1), (<- JR.getInherited this "HealthBarThreedAnimation" "basicColor")])
    let _ := (<- JR.call (<- JR.getField this "rectangle") "setDoubleSidedEnabled_1" #[(JV.bool true)])
    let _ := (<- JR.call (<- JR.getField this "rectangle") "setNormalsEnabled_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "rectangle") "setTexturesEnabled_1" #[(JV.bool false)])
    pure this

initialize JR.registerClass {
    name := "HealthBarThreedAnimation",
    javaName := "org.allbinary.game.health.HealthBarThreedAnimation",
    super := "HealthBarAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("rectangle", JV.null), ("basicColorFactory_HealthBarThreedAnimation", JV.null), ("object3dProcessor", JV.null)],
    statics := #[],
    methods := #[
        ("updateColor_0", #[], false, m_updateColor_0), 
        ("updateSize_0", #[], false, m_updateSize_0), 
        ("onHealthChange_1", #["int"], false, m_onHealthChange_1), 
        ("paintThreedXYZ_4", #["Graphics", "int", "int", "int"], false, m_paintThreedXYZ_4), 
        ("jinit_2", #["AllBinaryLayer", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HealthBarThreedAnimation


