-- Generated Code Do Not Modify
-- package org.allbinary.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_JOGL11

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_glBindBuffer_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_buffer : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glBindBuffer_2" #[l_target, l_buffer])
    pure JV.null


def m_glBufferData_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_size : JV := (JR.asI (JR.arg jargs 1))
    let mut l_data : JV := (JR.arg jargs 2)
    let mut l_usage : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glBufferData_4" #[l_target, l_size, l_data, l_usage])
    pure JV.null


def m_glBufferSubData_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_offset : JV := (JR.asI (JR.arg jargs 1))
    let mut l_size : JV := (JR.asI (JR.arg jargs 2))
    let mut l_data : JV := (JR.arg jargs 3)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glBufferSubData_4" #[l_target, l_offset, l_size, l_data])
    pure JV.null


def m_glClipPlanef_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_plane : JV := (JR.asI (JR.arg jargs 0))
    let mut l_equation : JV := (JR.arg jargs 1)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glClipPlanef_3" #[l_plane, l_equation, l_offset])
    pure JV.null


def m_glClipPlanef_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_plane : JV := (JR.asI (JR.arg jargs 0))
    let mut l_equation : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glClipPlanef_2" #[l_plane, l_equation])
    pure JV.null


def m_glColor4ub_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_red : JV := (JR.asB (JR.arg jargs 0))
    let mut l_green : JV := (JR.asB (JR.arg jargs 1))
    let mut l_blue : JV := (JR.asB (JR.arg jargs 2))
    let mut l_alpha : JV := (JR.asB (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glColor4ub_4" #[l_red, l_green, l_blue, l_alpha])
    pure JV.null


def m_glColorPointer_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (JR.arg jargs 0))
    let mut l_type : JV := (JR.asI (JR.arg jargs 1))
    let mut l_stride : JV := (JR.asI (JR.arg jargs 2))
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glColorPointer_4" #[l_size, l_type, l_stride, l_offset])
    pure JV.null


def m_glDeleteBuffers_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_n : JV := (JR.asI (JR.arg jargs 0))
    let mut l_buffers : JV := (JR.arg jargs 1)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glDeleteBuffers_3" #[l_n, l_buffers, l_offset])
    pure JV.null


def m_glDeleteBuffers_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_n : JV := (JR.asI (JR.arg jargs 0))
    let mut l_buffers : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glDeleteBuffers_2" #[l_n, l_buffers])
    pure JV.null


def m_glDrawElements_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mode : JV := (JR.asI (JR.arg jargs 0))
    let mut l_count : JV := (JR.asI (JR.arg jargs 1))
    let mut l_type : JV := (JR.asI (JR.arg jargs 2))
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glDrawElements_4" #[l_mode, l_count, l_type, l_offset])
    pure JV.null


def m_glGenBuffers_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_n : JV := (JR.asI (JR.arg jargs 0))
    let mut l_buffers : JV := (JR.arg jargs 1)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGenBuffers_3" #[l_n, l_buffers, l_offset])
    pure JV.null


def m_glGenBuffers_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_n : JV := (JR.asI (JR.arg jargs 0))
    let mut l_buffers : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGenBuffers_2" #[l_n, l_buffers])
    pure JV.null


def m_glGetBufferParameteriv_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetBufferParameteriv_4" #[l_target, l_pname, l_params, l_offset])
    pure JV.null


def m_glGetBufferParameteriv_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetBufferParameteriv_3" #[l_target, l_pname, l_params])
    pure JV.null


def m_glGetClipPlanef_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pname : JV := (JR.asI (JR.arg jargs 0))
    let mut l_eqn : JV := (JR.arg jargs 1)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetClipPlanef_3" #[l_pname, l_eqn, l_offset])
    pure JV.null


def m_glGetClipPlanef_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pname : JV := (JR.asI (JR.arg jargs 0))
    let mut l_eqn : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetClipPlanef_2" #[l_pname, l_eqn])
    pure JV.null


def m_glGetFloatv_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pname : JV := (JR.asI (JR.arg jargs 0))
    let mut l_params : JV := (JR.arg jargs 1)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetFloatv_3" #[l_pname, l_params, l_offset])
    pure JV.null


def m_glGetFloatv_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pname : JV := (JR.asI (JR.arg jargs 0))
    let mut l_params : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetFloatv_2" #[l_pname, l_params])
    pure JV.null


def m_glGetLightfv_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_light : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetLightfv_4" #[l_light, l_pname, l_params, l_offset])
    pure JV.null


def m_glGetLightfv_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_light : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetLightfv_3" #[l_light, l_pname, l_params])
    pure JV.null


def m_glGetMaterialfv_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_face : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetMaterialfv_4" #[l_face, l_pname, l_params, l_offset])
    pure JV.null


def m_glGetMaterialfv_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_face : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetMaterialfv_3" #[l_face, l_pname, l_params])
    pure JV.null


def m_glGetTexEnviv_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_env : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetTexEnviv_4" #[l_env, l_pname, l_params, l_offset])
    pure JV.null


def m_glGetTexEnviv_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_env : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetTexEnviv_3" #[l_env, l_pname, l_params])
    pure JV.null


def m_glGetTexParameterfv_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetTexParameterfv_4" #[l_target, l_pname, l_params, l_offset])
    pure JV.null


def m_glGetTexParameterfv_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetTexParameterfv_3" #[l_target, l_pname, l_params])
    pure JV.null


def m_glGetTexParameteriv_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetTexParameteriv_4" #[l_target, l_pname, l_params, l_offset])
    pure JV.null


def m_glGetTexParameteriv_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glGetTexParameteriv_3" #[l_target, l_pname, l_params])
    pure JV.null


def m_glIsBuffer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buffer : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "gl11") "glIsBuffer_1" #[l_buffer])


def m_glIsEnabled_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cap : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "gl11") "glIsEnabled_1" #[l_cap])


def m_glIsTexture_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_texture : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "gl11") "glIsTexture_1" #[l_texture])


def m_glNormalPointer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.asI (JR.arg jargs 0))
    let mut l_stride : JV := (JR.asI (JR.arg jargs 1))
    let mut l_offset : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glNormalPointer_3" #[l_type, l_stride, l_offset])
    pure JV.null


def m_glPointParameterf_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pname : JV := (JR.asI (JR.arg jargs 0))
    let mut l_param : JV := (JR.asF (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glPointParameterf_2" #[l_pname, l_param])
    pure JV.null


def m_glPointParameterfv_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pname : JV := (JR.asI (JR.arg jargs 0))
    let mut l_params : JV := (JR.arg jargs 1)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glPointParameterfv_3" #[l_pname, l_params, l_offset])
    pure JV.null


def m_glPointParameterfv_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pname : JV := (JR.asI (JR.arg jargs 0))
    let mut l_params : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glPointParameterfv_2" #[l_pname, l_params])
    pure JV.null


def m_glTexCoordPointer_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (JR.arg jargs 0))
    let mut l_type : JV := (JR.asI (JR.arg jargs 1))
    let mut l_stride : JV := (JR.asI (JR.arg jargs 2))
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glTexCoordPointer_4" #[l_size, l_type, l_stride, l_offset])
    pure JV.null


def m_glTexEnvi_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_param : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glTexEnvi_3" #[l_target, l_pname, l_param])
    pure JV.null


def m_glTexEnviv_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glTexEnviv_4" #[l_target, l_pname, l_params, l_offset])
    pure JV.null


def m_glTexEnviv_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glTexEnviv_3" #[l_target, l_pname, l_params])
    pure JV.null


def m_glTexParameterfv_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glTexParameterfv_4" #[l_target, l_pname, l_params, l_offset])
    pure JV.null


def m_glTexParameterfv_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glTexParameterfv_3" #[l_target, l_pname, l_params])
    pure JV.null


def m_glTexParameteri_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_param : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glTexParameteri_3" #[l_target, l_pname, l_param])
    pure JV.null


def m_glTexParameteriv_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glTexParameteriv_4" #[l_target, l_pname, l_params, l_offset])
    pure JV.null


def m_glTexParameteriv_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "gl11") "glTexParameteriv_3" #[l_target, l_pname, l_params])
    pure JV.null


def m_glTexParameterxv_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_target : JV := (JR.asI (JR.arg jargs 0))
    let mut l_pname : JV := (JR.asI (JR.arg jargs 1))
    let mut l_params : JV := (JR.arg jargs 2)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glTexParameteriv_4" #[l_target, l_pname, l_params, l_offset])
    pure JV.null


def m_glVertexPointer_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (JR.arg jargs 0))
    let mut l_type : JV := (JR.asI (JR.arg jargs 1))
    let mut l_stride : JV := (JR.asI (JR.arg jargs 2))
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "gl11") "glVertexPointer_4" #[l_size, l_type, l_stride, l_offset])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let _ <- JR.thisInit "JOGL11" this #[l_gl, l_gl]
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_gl2 : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "JOGL10" this #[l_gl, l_gl2]
    let _ <- jfields this
    JR.setField this "gl11" (<- JR.callInherited this "JOGL11" "getJOGLGL_0" #[])
    pure this

initialize JR.registerClass {
    name := "JOGL11",
    javaName := "org.allbinary.opengles.JOGL11",
    super := "JOGL10",
    interfaces := #["GL11"],
    isInterface := false,
    fields := #[("gl11", JV.null)],
    statics := #[],
    methods := #[
        ("glBindBuffer_2", #["int", "int"], false, m_glBindBuffer_2), 
        ("glBufferData_4", #["int", "int", "Buffer", "int"], false, m_glBufferData_4), 
        ("glBufferSubData_4", #["int", "int", "int", "Buffer"], false, m_glBufferSubData_4), 
        ("glClipPlanef_3", #["int", "floatArr", "int"], false, m_glClipPlanef_3), 
        ("glClipPlanef_2", #["int", "FloatBuffer"], false, m_glClipPlanef_2), 
        ("glColor4ub_4", #["byte", "byte", "byte", "byte"], false, m_glColor4ub_4), 
        ("glColorPointer_4", #["int", "int", "int", "int"], false, m_glColorPointer_4), 
        ("glDeleteBuffers_3", #["int", "intArr", "int"], false, m_glDeleteBuffers_3), 
        ("glDeleteBuffers_2", #["int", "IntBuffer"], false, m_glDeleteBuffers_2), 
        ("glDrawElements_4", #["int", "int", "int", "int"], false, m_glDrawElements_4), 
        ("glGenBuffers_3", #["int", "intArr", "int"], false, m_glGenBuffers_3), 
        ("glGenBuffers_2", #["int", "IntBuffer"], false, m_glGenBuffers_2), 
        ("glGetBufferParameteriv_4", #["int", "int", "intArr", "int"], false, m_glGetBufferParameteriv_4), 
        ("glGetBufferParameteriv_3", #["int", "int", "IntBuffer"], false, m_glGetBufferParameteriv_3), 
        ("glGetClipPlanef_3", #["int", "floatArr", "int"], false, m_glGetClipPlanef_3), 
        ("glGetClipPlanef_2", #["int", "FloatBuffer"], false, m_glGetClipPlanef_2), 
        ("glGetFloatv_3", #["int", "floatArr", "int"], false, m_glGetFloatv_3), 
        ("glGetFloatv_2", #["int", "FloatBuffer"], false, m_glGetFloatv_2), 
        ("glGetLightfv_4", #["int", "int", "floatArr", "int"], false, m_glGetLightfv_4), 
        ("glGetLightfv_3", #["int", "int", "FloatBuffer"], false, m_glGetLightfv_3), 
        ("glGetMaterialfv_4", #["int", "int", "floatArr", "int"], false, m_glGetMaterialfv_4), 
        ("glGetMaterialfv_3", #["int", "int", "FloatBuffer"], false, m_glGetMaterialfv_3), 
        ("glGetTexEnviv_4", #["int", "int", "intArr", "int"], false, m_glGetTexEnviv_4), 
        ("glGetTexEnviv_3", #["int", "int", "IntBuffer"], false, m_glGetTexEnviv_3), 
        ("glGetTexParameterfv_4", #["int", "int", "floatArr", "int"], false, m_glGetTexParameterfv_4), 
        ("glGetTexParameterfv_3", #["int", "int", "FloatBuffer"], false, m_glGetTexParameterfv_3), 
        ("glGetTexParameteriv_4", #["int", "int", "intArr", "int"], false, m_glGetTexParameteriv_4), 
        ("glGetTexParameteriv_3", #["int", "int", "IntBuffer"], false, m_glGetTexParameteriv_3), 
        ("glIsBuffer_1", #["int"], false, m_glIsBuffer_1), 
        ("glIsEnabled_1", #["int"], false, m_glIsEnabled_1), 
        ("glIsTexture_1", #["int"], false, m_glIsTexture_1), 
        ("glNormalPointer_3", #["int", "int", "int"], false, m_glNormalPointer_3), 
        ("glPointParameterf_2", #["int", "float"], false, m_glPointParameterf_2), 
        ("glPointParameterfv_3", #["int", "floatArr", "int"], false, m_glPointParameterfv_3), 
        ("glPointParameterfv_2", #["int", "FloatBuffer"], false, m_glPointParameterfv_2), 
        ("glTexCoordPointer_4", #["int", "int", "int", "int"], false, m_glTexCoordPointer_4), 
        ("glTexEnvi_3", #["int", "int", "int"], false, m_glTexEnvi_3), 
        ("glTexEnviv_4", #["int", "int", "intArr", "int"], false, m_glTexEnviv_4), 
        ("glTexEnviv_3", #["int", "int", "IntBuffer"], false, m_glTexEnviv_3), 
        ("glTexParameterfv_4", #["int", "int", "floatArr", "int"], false, m_glTexParameterfv_4), 
        ("glTexParameterfv_3", #["int", "int", "FloatBuffer"], false, m_glTexParameterfv_3), 
        ("glTexParameteri_3", #["int", "int", "int"], false, m_glTexParameteri_3), 
        ("glTexParameteriv_4", #["int", "int", "intArr", "int"], false, m_glTexParameteriv_4), 
        ("glTexParameteriv_3", #["int", "int", "IntBuffer"], false, m_glTexParameteriv_3), 
        ("glTexParameterxv_4", #["int", "int", "intArr", "int"], false, m_glTexParameterxv_4), 
        ("glVertexPointer_4", #["int", "int", "int", "int"], false, m_glVertexPointer_4), 
        ("jinit_1", #["GL"], false, jinit_1), 
        ("jinit_2", #["GL", "GL2"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_JOGL11


