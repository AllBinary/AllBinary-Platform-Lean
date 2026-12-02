-- Generated Code Do Not Modify
-- package org.allbinary.thread
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageThreadPool

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_ImageThreadPool" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ImageThreadPool" "instance" (<- JR.new "ImageThreadPool" #[(JV.str "ImageLoader"), (JV.int 1), (<- JR.getStatic "ThreadPool" "NORMAL_PRIORITY")])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ImageThreadPool" "instance")


def m_runTask_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_task : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "ThreadPool" this "runTask_1" #[l_task])
    pure JV.null


def m_startTask_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_task : JV := (JR.arg jargs 0)
    pure JV.null


def m_completedTask_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_task : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_poolName : JV := (JR.arg jargs 0)
    let mut l_numThreads : JV := (JR.asI (JR.arg jargs 1))
    let mut l_priority : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "ThreadPool" this #[l_poolName, l_numThreads, l_priority]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageThreadPool",
    javaName := "org.allbinary.thread.ImageThreadPool",
    super := "ThreadPool",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_ImageThreadPool", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("runTask_1", #["Runnable"], false, m_runTask_1), 
        ("startTask_1", #["Runnable"], false, m_startTask_1), 
        ("completedTask_1", #["Runnable"], false, m_completedTask_1), 
        ("jinit_3", #["String", "int", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageThreadPool


