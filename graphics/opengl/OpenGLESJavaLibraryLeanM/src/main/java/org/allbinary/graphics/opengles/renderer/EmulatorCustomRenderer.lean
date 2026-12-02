-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles.renderer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EmulatorCustomRenderer

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "renderStrings" (<- JR.callStatic "RendererStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onSurfaceCreated_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_eglConfig : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "renderStrings") "ON_SURFACE_CREATED")])
    let mut l_initEmulatorFactory : JV := (<- JR.callStatic "InitEmulatorFactory" "getInstance_0" #[])
    if JR.truth (JR.not (<- JR.call l_initEmulatorFactory "isInitEmulator_0" #[])) then
        try
            let mut l_WAIT_FOR_EMULATOR : JV := (JV.str "Waiting on Emulator Initialization")
            repeat
                if !(JR.truth (JR.not (<- JR.call l_initEmulatorFactory "isInitEmulator_0" #[]))) then break
                let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[l_WAIT_FOR_EMULATOR, this, (<- JR.getField (<- JR.getField this "renderStrings") "ON_SURFACE_CREATED")])
                let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 180)])
                pure ()
            pure ()
        catch jex0 =>
            if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
                let mut l_e : JV := jex0
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "renderStrings") "ON_SURFACE_CREATED"), l_e])
                pure ()
            else
                throw jex0
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "EmulatorCustomRenderer",
    javaName := "org.allbinary.graphics.opengles.renderer.EmulatorCustomRenderer",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("renderStrings", JV.null)],
    statics := #[],
    methods := #[
        ("onSurfaceCreated_2", #["GL10", "EGLConfig"], false, m_onSurfaceCreated_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_EmulatorCustomRenderer


