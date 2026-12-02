-- Generated Code Do Not Modify
-- package org.allbinary.graphics.canvas.transition.progress
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LazyProgressCanvas

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_start_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "ProgressCanvas" this "start_0" #[])
    JR.setInherited this "LazyProgressCanvas" "hasPainted" (JV.bool false)
    pure JV.null


def m_end_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getInherited this "LazyProgressCanvas" "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "LazyProgressCanvas" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "LazyProgressCanvas" "commonStrings") "END_METHOD_NAME")])
        let _ := (<- JR.callInherited this "LazyProgressCanvas" "endActual_0" #[])
        JR.setInherited this "LazyProgressCanvas" "paintable" (<- JR.getInherited this "LazyProgressCanvas" "GAUGE_PAINTABLE")
        let _ := (<- JR.call (<- JR.callStatic "ImageCacheFactory" "getInstance_0" #[]) "runTask_0" #[])
        let _ := (<- JR.call (<- JR.callStatic "ImageCacheFactory" "getInstance_0" #[]) "progressEnded_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getInherited this "LazyProgressCanvas" "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "LazyProgressCanvas" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "LazyProgressCanvas" "commonStrings") "END_METHOD_NAME")])
            pure ()
        else
            throw jex0
    pure JV.null


def m_inGame_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setInherited this "LazyProgressCanvas" "inGameProcessor" (<- JR.callStatic "Processor" "getInstance_0" #[])
    pure JV.null


def m_endFromInitialLazyLoadingComplete_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "ProgressCanvas" this "endFromInitialLazyLoadingComplete_0" #[])
    JR.setInherited this "LazyProgressCanvas" "paintable" (<- JR.callStatic "NullPaintable" "getInstance_0" #[])
    pure JV.null


def m_endIfPaintedSinceStart_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cand (<- JR.eq (<- JR.getInherited this "LazyProgressCanvas" "paintable") (<- JR.getInherited this "LazyProgressCanvas" "GAUGE_PAINTABLE")) (do pure (<- JR.getInherited this "LazyProgressCanvas" "hasPainted"))) then
        let _ := (<- JR.call this "endFromInitialLazyLoadingComplete_0" #[])
        pure ()
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_title : JV := (JR.arg jargs 0)
    let mut l_backgroundBasicColor : JV := (JR.arg jargs 1)
    let mut l_foregroundBasicColor : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "ProgressCanvas" this #[l_title, l_backgroundBasicColor, l_foregroundBasicColor]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LazyProgressCanvas",
    javaName := "org.allbinary.graphics.canvas.transition.progress.LazyProgressCanvas",
    super := "ProgressCanvas",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("start_0", #[], false, m_start_0), 
        ("end_0", #[], false, m_end_0), 
        ("inGame_0", #[], false, m_inGame_0), 
        ("endFromInitialLazyLoadingComplete_0", #[], false, m_endFromInitialLazyLoadingComplete_0), 
        ("endIfPaintedSinceStart_0", #[], false, m_endIfPaintedSinceStart_0), 
        ("jinit_3", #["String", "BasicColor", "BasicColor"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LazyProgressCanvas


