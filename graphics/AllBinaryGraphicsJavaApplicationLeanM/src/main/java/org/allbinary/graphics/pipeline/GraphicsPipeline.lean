-- Generated Code Do Not Modify
-- package org.allbinary.graphics.pipeline
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GraphicsPipeline

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_rotateTheta_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aTheta : JV := (JR.asD (JR.arg jargs 0))
    let mut l_newVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getInherited this "GraphicsPipeline" "pointBasicArrayList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_secondPoint : JV := (<- JR.call (<- JR.getInherited this "GraphicsPipeline" "pointBasicArrayList") "get_1" #[l_index])
            let mut l_secondX : JV := (JR.asD (<- JR.sub ((<- JR.mul (JR.toD (<- JR.call l_secondPoint "getX_0" #[])) (<- JR.callStatic "Math" "cos_1" #[l_aTheta]))) ((<- JR.mul (JR.toD (<- JR.call l_secondPoint "getY_0" #[])) (<- JR.callStatic "Math" "sin_1" #[l_aTheta])))))
            let mut l_secondY : JV := (JR.asD (<- JR.add ((<- JR.mul (JR.toD (<- JR.call l_secondPoint "getX_0" #[])) (<- JR.callStatic "Math" "sin_1" #[l_aTheta]))) ((<- JR.mul (JR.toD (<- JR.call l_secondPoint "getY_0" #[])) (<- JR.callStatic "Math" "cos_1" #[l_aTheta])))))
            let mut l_point : JV := (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[((JR.toI l_secondX)), ((JR.toI l_secondY))])
            let _ := (<- JR.call l_newVector "add_1" #[l_point])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.setInherited this "GraphicsPipeline" "pointBasicArrayList" l_newVector
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_points : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicGraphicsPipeline" this #[l_points]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GraphicsPipeline",
    javaName := "org.allbinary.graphics.pipeline.GraphicsPipeline",
    super := "BasicGraphicsPipeline",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("rotateTheta_1", #["double"], false, m_rotateTheta_1), 
        ("jinit_1", #["BasicArrayList"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GraphicsPipeline


