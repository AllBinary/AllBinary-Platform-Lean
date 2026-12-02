-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "renderStrings" (<- JR.callStatic "RendererStrings" "getInstance_0" #[])
    JR.setField this "canvasStrings" (<- JR.callStatic "CanvasStrings" "getInstance_0" #[])
    JR.setField this "displayInfoSingleton" (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "preResourceImageUtil" (<- JR.callStatic "PreResourceImageUtil" "getInstance_0" #[])
    JR.setField this "lockObject" (<- JR.new "SynchObject" #[])
    JR.setField this "anyType" (<- JR.new "SynchObject" #[])
    JR.setField this "list" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "runnableList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "created" (JV.bool false)
    JR.setField this "surfaceCreatedAndInitialized" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OpenGLUtil" "instance" (<- JR.new "OpenGLUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OpenGLUtil" "instance")


def m_onSurfaceCreated_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    try
        if JR.truth (JR.not (<- JR.getField this "created")) then
            JR.setField this "created" (JV.bool true)
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START_LABEL") (<- JR.call (<- JR.callStatic "OpenGLCapabilities" "getInstance_0" #[]) "toString_0" #[])), this, (<- JR.getField (<- JR.getField this "renderStrings") "ON_SURFACE_CREATED")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "renderStrings") "ON_SURFACE_CREATED"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_onSurfaceCreated_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_loadTextures : JV := (JR.arg jargs 1)
    try
        let _ := (<- JR.call l_loadTextures "load_1" #[l_gl])
        let _ := (<- JR.call (<- JR.callStatic "OpenGLLogUtil" "getInstance_0" #[]) "logError_1" #[l_gl])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "renderStrings") "ON_SURFACE_CREATED"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_onSurfaceChanged_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_graphics : JV := (JR.arg jargs 1)
    if JR.truth (JR.not (<- JR.getField this "surfaceCreatedAndInitialized")) then
        let _ := (<- JR.call l_graphics "init_0" #[])
        JR.setField this "surfaceCreatedAndInitialized" (JV.bool true)
        pure ()
    let _ := (<- JR.call l_graphics "update_0" #[])
    let mut l_progressCanvas : JV := (<- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
    let _ := (<- JR.call l_progressCanvas "update_1" #[l_graphics])
    let _ := (<- JR.call ((<- JR.callStatic "OpenGLImageCacheFactory" "getInstance_0" #[])) "update_1" #[l_gl])
    let _ := (<- JR.call this "processRunnables_0" #[])
    let _ := (<- JR.call this "set_1" #[l_gl])
    pure JV.null


def m_addImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_encapsulateImage : JV := (<- JR.call (<- JR.getField this "preResourceImageUtil") "encapsulate_1" #[l_image])
    if JR.truth (<- JR.ne l_encapsulateImage l_image) then
        if true then
            let _ := (<- JR.call (<- JR.getField this "list") "add_1" #[l_encapsulateImage])
            pure ()
        return l_encapsulateImage
    return l_image


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    if true then
        let _ := (<- JR.call (<- JR.getField this "list") "clear_0" #[])
        pure ()
    pure JV.null


def m_addRunnable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_runnable : JV := (JR.arg jargs 0)
    if true then
        if JR.truth (JR.not (<- JR.call (<- JR.getField this "runnableList") "contains_1" #[l_runnable])) then
            let _ := (<- JR.call (<- JR.getField this "runnableList") "add_1" #[l_runnable])
            let _ := (<- JR.call (<- JR.getField this "displayInfoSingleton") "add_1" #[(<- JR.getField (<- JR.getField this "canvasStrings") "SCALED_IMAGES")])
            pure ()
        pure ()
    pure JV.null


def m_processRunnables_0 (this : JV) (jargs : Array JV) : JM JV := do
    if true then
        let mut l_runnable : JV := JV.null
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "runnableList") "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_runnable := (<- JR.call (<- JR.getField this "runnableList") "get_1" #[l_index])
                let _ := (<- JR.call l_runnable "run_0" #[])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.getField this "runnableList") "clear_0" #[])
        pure ()
    pure JV.null


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "list") "size_0" #[]))
    let mut l_image : JV := JV.null
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index2 l_size)) then break
            l_image := (<- JR.call (<- JR.getField this "list") "get_1" #[l_index2])
            let _ := (<- JR.call l_image "set_1" #[l_gl])
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OpenGLUtil",
    javaName := "org.allbinary.graphics.opengles.OpenGLUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("renderStrings", JV.null), ("canvasStrings", JV.null), ("displayInfoSingleton", JV.null), ("preResourceImageUtil", JV.null), ("lockObject", JV.null), ("anyType", JV.null), ("list", JV.null), ("runnableList", JV.null), ("created", (JV.bool false)), ("surfaceCreatedAndInitialized", (JV.bool false))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("onSurfaceCreated_1", #["GL10"], false, m_onSurfaceCreated_1), 
        ("onSurfaceCreated_2", #["GL10", "LoadTextures"], false, m_onSurfaceCreated_2), 
        ("onSurfaceChanged_2", #["GL10", "OpenGLESGraphics"], false, m_onSurfaceChanged_2), 
        ("addImage_1", #["Image"], false, m_addImage_1), 
        ("clear_0", #[], false, m_clear_0), 
        ("addRunnable_1", #["Runnable"], false, m_addRunnable_1), 
        ("processRunnables_0", #[], false, m_processRunnables_0), 
        ("set_1", #["GL10"], false, m_set_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLUtil


