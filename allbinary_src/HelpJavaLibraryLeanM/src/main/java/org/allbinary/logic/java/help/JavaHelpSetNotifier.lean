-- Generated Code Do Not Modify
-- package org.allbinary.logic.java.help
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_JavaHelpSetNotifier

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "JavaHelpSetNotifier" "vector" (<- JR.new "BasicArrayListD" #[])
    pure JV.null


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "JavaHelpSetNotifier" "vector")


def m_isNotified_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_helpSet : JV := (JR.arg jargs 0)
    let mut l_isNotified : JV := (JV.bool false)
    let mut l_url : JV := (<- JR.call l_helpSet "getHelpSetURL_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getStatic "JavaHelpSetNotifier" "vector") "size_0" #[]))
    let mut l_urlArray : JV := (<- JR.call (<- JR.getStatic "JavaHelpSetNotifier" "vector") "toArray_0" #[])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_nextURL : JV := (<- JR.aget l_urlArray l_i)
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_url "toString_0" #[]) "compareTo_1" #[(<- JR.call l_nextURL "toString_0" #[])]) (JV.int 0)) then
                l_isNotified := (JV.bool true)
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getStatic "JavaHelpSetNotifier" "vector") "add_1" #[l_url])
    return l_isNotified


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "JavaHelpSetNotifier",
    javaName := "org.allbinary.logic.java.help.JavaHelpSetNotifier",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("vector", JV.null)],
    methods := #[
        ("get_0", #[], true, m_get_0), 
        ("isNotified_1", #["HelpSet"], true, m_isNotified_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_JavaHelpSetNotifier


