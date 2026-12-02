-- Generated Code Do Not Modify
-- package org.allbinary.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GLUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "BYTES_PER_FLOAT" (JR.asI (JV.int 4))
    JR.setField this "NULL_FLOAT_BUFFER" (<- JR.call (<- JR.callStatic "ByteBuffer" "allocateDirect_1" #[(JV.int 0)]) "asFloatBuffer_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GLUtil" "instance" (<- JR.new "GLUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GLUtil" "instance")


def m_makeFloatBuffer3_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_p_a : JV := (JR.asF (JR.arg jargs 0))
    let mut l_p_b : JV := (JR.asF (JR.arg jargs 1))
    let mut l_p_c : JV := (JR.asF (JR.arg jargs 2))
    let mut l_b : JV := (<- JR.callStatic "ByteBuffer" "allocateDirect_1" #[(<- JR.mul (JV.int 3) (<- JR.getField this "BYTES_PER_FLOAT"))])
    let _ := (<- JR.call l_b "order_1" #[(<- JR.callStatic "ByteOrder" "nativeOrder_0" #[])])
    let mut l_buffer : JV := (<- JR.call l_b "asFloatBuffer_0" #[])
    let _ := (<- JR.call l_buffer "put_1" #[l_p_a])
    let _ := (<- JR.call l_buffer "put_1" #[l_p_b])
    let _ := (<- JR.call l_buffer "put_1" #[l_p_c])
    let _ := (<- JR.call this "position_2" #[l_buffer, (JV.int 0)])
    return l_buffer


def m_makeFloatBuffer4_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_p_a : JV := (JR.asF (JR.arg jargs 0))
    let mut l_p_b : JV := (JR.asF (JR.arg jargs 1))
    let mut l_p_c : JV := (JR.asF (JR.arg jargs 2))
    let mut l_p_d : JV := (JR.asF (JR.arg jargs 3))
    let mut l_b : JV := (<- JR.callStatic "ByteBuffer" "allocateDirect_1" #[(<- JR.mul (JV.int 4) (<- JR.getField this "BYTES_PER_FLOAT"))])
    let _ := (<- JR.call l_b "order_1" #[(<- JR.callStatic "ByteOrder" "nativeOrder_0" #[])])
    let mut l_buffer : JV := (<- JR.call l_b "asFloatBuffer_0" #[])
    let _ := (<- JR.call l_buffer "put_1" #[l_p_a])
    let _ := (<- JR.call l_buffer "put_1" #[l_p_b])
    let _ := (<- JR.call l_buffer "put_1" #[l_p_c])
    let _ := (<- JR.call l_buffer "put_1" #[l_p_d])
    let _ := (<- JR.call this "position_2" #[l_buffer, (JV.int 0)])
    return l_buffer


def m_makeFloatBuffer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_byteBuffer : JV := (JR.arg jargs 0)
    let mut l_b : JV := (<- JR.callStatic "ByteBuffer" "allocateDirect_1" #[(<- JR.mul (<- JR.call l_byteBuffer "limit_0" #[]) (<- JR.getField this "BYTES_PER_FLOAT"))])
    let _ := (<- JR.call l_b "order_1" #[(<- JR.callStatic "ByteOrder" "nativeOrder_0" #[])])
    let mut l_buffer : JV := (<- JR.call l_b "asFloatBuffer_0" #[])
    let mut l_unsigned : JV := (JR.asI (JV.int 0))
    let mut l_v : JV := (JR.asF (JV.float 0.0))
    repeat
        if !(JR.truth (<- JR.call l_byteBuffer "hasRemaining_0" #[])) then break
        l_unsigned := (JR.asI (<- JR.band ((JR.toI (<- JR.call l_byteBuffer "get_0" #[]))) (JV.int (JR.wrapI 0xFF))))
        l_v := (JR.asF (<- JR.div ((JR.toF l_unsigned)) (JV.float 255.0)))
        let _ := (<- JR.call l_buffer "put_1" #[l_v])
        pure ()
    let _ := (<- JR.call this "position_2" #[l_buffer, (JV.int 0)])
    return l_buffer


def m_position_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buffer : JV := (JR.arg jargs 0)
    let mut l_newPosition : JV := (JR.asI (JR.arg jargs 1))
    return (<- JR.call l_buffer "position_1" #[l_newPosition])


def m_rotateUVs_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_uvs : JV := (JR.arg jargs 0)
    let mut l_angleDegrees : JV := (JR.asF (JR.arg jargs 1))
    let mut l_pivotU : JV := (JR.asF (JR.arg jargs 2))
    let mut l_pivotV : JV := (JR.asF (JR.arg jargs 3))
    let mut l_angleRad : JV := (JR.asD (<- JR.callStatic "Math" "toRadians_1" #[(JR.toD l_angleDegrees)]))
    let mut l_cosA : JV := (JR.asD (<- JR.callStatic "Math" "cos_1" #[l_angleRad]))
    let mut l_sinA : JV := (JR.asD (<- JR.callStatic "Math" "sin_1" #[l_angleRad]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_uvs))) then break
            let mut l_u : JV := (JR.asF (<- JR.aget l_uvs l_i))
            let mut l_v : JV := (JR.asF (<- JR.aget l_uvs (<- JR.add l_i (JV.int 1))))
            let mut l_du : JV := (JR.asF (<- JR.sub l_u l_pivotU))
            let mut l_dv : JV := (JR.asF (<- JR.sub l_v l_pivotV))
            let mut l_ru : JV := (JR.asF (<- JR.add (JR.toF ((<- JR.sub (<- JR.mul (JR.toD l_du) l_cosA) (<- JR.mul (JR.toD l_dv) l_sinA)))) l_pivotU))
            let mut l_rv : JV := (JR.asF (<- JR.add (JR.toF ((<- JR.add (<- JR.mul (JR.toD l_du) l_sinA) (<- JR.mul (JR.toD l_dv) l_cosA)))) l_pivotV))
            JR.aset l_uvs l_i (JR.asF l_ru)
            JR.aset l_uvs (<- JR.add l_i (JV.int 1)) (JR.asF l_rv)
            l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 2)))
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GLUtil",
    javaName := "org.allbinary.opengles.GLUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("BYTES_PER_FLOAT", (JV.int 0)), ("NULL_FLOAT_BUFFER", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("makeFloatBuffer3_3", #["float", "float", "float"], false, m_makeFloatBuffer3_3), 
        ("makeFloatBuffer4_4", #["float", "float", "float", "float"], false, m_makeFloatBuffer4_4), 
        ("makeFloatBuffer_1", #["ByteBuffer"], false, m_makeFloatBuffer_1), 
        ("position_2", #["Buffer", "int"], false, m_position_2), 
        ("rotateUVs_4", #["floatArr", "float", "float", "float"], false, m_rotateUVs_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GLUtil


