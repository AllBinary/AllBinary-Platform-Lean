-- Generated Code Do Not Modify
-- package org.allbinary.thread
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ConcurrentImageLoadingProcessor

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_runTask_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "runnable") "isRunning_0" #[])) then
        let _ := (<- JR.call (<- JR.callStatic "ImageThreadPool" "getInstance_0" #[]) "runTask_1" #[(<- JR.getField this "runnable")])
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BaseImageLoadingProcessor" this #[]
    let _ <- jfields this
    JR.setField this "runnable" (<- JR.newWith "ConcurrentImageLoadingProcessor_ImageCacheRunnable" this #[] #[l_imageCache])
    pure this

initialize JR.registerClass {
    name := "ConcurrentImageLoadingProcessor",
    javaName := "org.allbinary.thread.ConcurrentImageLoadingProcessor",
    super := "BaseImageLoadingProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("runnable", JV.null)],
    statics := #[],
    methods := #[
        ("runTask_0", #[], false, m_runTask_0), 
        ("jinit_1", #["ImageCache"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ConcurrentImageLoadingProcessor


namespace jclass_ConcurrentImageLoadingProcessor_ImageCacheRunnable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let _ := (<- JR.callInherited this "ConcurrentImageLoadingProcessor_ImageCacheRunnable" "setRunning_1" #[(JV.bool true)])
        let _ := (<- JR.call (<- JR.getField this "imageCache") "waitForLoadNow_0" #[])
        let _ := (<- JR.call (<- JR.getField this "imageCache") "loadImages_0" #[])
        let _ := (<- JR.call (<- JR.getField this "imageCache") "loadRemainingAnimations_0" #[])
        let _ := (<- JR.callInherited this "ConcurrentImageLoadingProcessor_ImageCacheRunnable" "setRunning_1" #[(JV.bool false)])
        let mut l_progressCanvas : JV := (<- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
        if JR.truth (JR.not (<- JR.getField l_progressCanvas "inProgress")) then
            let _ := (<- JR.call l_progressCanvas "endFromInitialLazyLoadingComplete_0" #[])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callInherited this "ConcurrentImageLoadingProcessor_ImageCacheRunnable" "setRunning_1" #[(JV.bool false)])
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "ABRunnable" this #[]
    let _ <- jfields this
    JR.setField this "imageCache" l_imageCache
    pure this

initialize JR.registerClass {
    name := "ConcurrentImageLoadingProcessor_ImageCacheRunnable",
    javaName := "org.allbinary.thread.ConcurrentImageLoadingProcessor$ImageCacheRunnable",
    super := "ABRunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("imageCache", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_1", #["ImageCache"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ConcurrentImageLoadingProcessor_ImageCacheRunnable


