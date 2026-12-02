-- Generated Code Do Not Modify
-- package org.allbinary.business.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InitInfo

def jfields (this : JV) : JM JV := do
    JR.setField this "TESTING" (JV.str "TESTING")
    JR.setField this "MAINPATH" (JV.str "MAINPATH")
    JR.setField this "TESTHTMLPATH" (JV.str "TESTHTMLPATH")
    JR.setField this "testing" JV.null
    JR.setField this "mainPath" JV.null
    JR.setField this "testHtmlPath" JV.null
    JR.setField this "hasRead" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "InitInfo" "instance" (<- JR.new "InitInfo" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "InitInfo" "instance")


def m_set_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_initInfoEntity : JV := (<- JR.new "InitInfoEntity" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADER")]) then
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(JV.str "created entity"), (JV.str "InitInfo"), (JV.str "set()")])
            pure ()
        if JR.truth (JR.not (<- JR.call l_initInfoEntity "is_0" #[])) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADER")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(JV.str "adding"), (JV.str "InitInfo"), (JV.str "set()")])
                pure ()
            let _ := (<- JR.call l_initInfoEntity "add_0" #[])
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADER")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(JV.str "update"), (JV.str "InitInfo"), (JV.str "set()")])
                pure ()
            let _ := (<- JR.call l_initInfoEntity "update_0" #[])
            pure ()
        JR.setField this "hasRead" (JV.bool false)
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(JV.str "error"), (JV.str "InitInfo"), (JV.str "set()"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    try
        JR.setField this "testing" (<- JR.call l_hashMap "get_1" #[(<- JR.getField this "TESTING")])
        JR.setField this "mainPath" (<- JR.new "AbPath" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField this "MAINPATH")]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        JR.setField this "testHtmlPath" (<- JR.new "AbPath" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField this "TESTHTMLPATH")]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(JV.str "error"), (JV.str "InitInfo"), (JV.str "set()"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        JR.setField this "testing" JV.null
        JR.setField this "mainPath" JV.null
        JR.setField this "testHtmlPath" JV.null
        let mut l_initInfoEntity : JV := (<- JR.new "InitInfoEntity" #[])
        let _ := (<- JR.call l_initInfoEntity "get_0" #[])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(JV.str "error"), (JV.str "InitInfo"), (JV.str "set()"), l_e])
                pure ()
            return JV.null
        else
            throw jex2
    pure JV.null


def m_setHasRead_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "hasRead" l_value
    pure JV.null


def m_updateIfNeeded_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (JR.not (<- JR.getField this "hasRead")) then
            JR.setField this "hasRead" (JV.bool true)
            let _ := (<- JR.call this "get_0" #[])
            pure ()
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(JV.str "error"), (JV.str "InitInfo"), (JV.str "updateIfNeeded()"), l_e])
                pure ()
            return JV.null
        else
            throw jex3
    pure JV.null


def m_isTesting_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "updateIfNeeded_0" #[])
        return (<- JR.call (<- JR.callStatic "BooleanUtil" "getInstance_0" #[]) "getFromString_1" #[(<- JR.getField this "testing")])
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(JV.str "error"), (JV.str "InitInfo"), (JV.str "updateIfNeeded()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex4
    pure JV.null


def m_getTesting_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "updateIfNeeded_0" #[])
    return (<- JR.getField this "testing")


def m_getTestHtmlPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "updateIfNeeded_0" #[])
    if JR.truth (<- JR.ne (<- JR.getField this "testHtmlPath") JV.null) then
        return (<- JR.call (<- JR.getField this "testHtmlPath") "toString_0" #[])
    else
        return JV.null
    pure JV.null


def m_getMainPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "updateIfNeeded_0" #[])
    if JR.truth (<- JR.ne (<- JR.getField this "mainPath") JV.null) then
        return (<- JR.call (<- JR.getField this "mainPath") "toString_0" #[])
    else
        return JV.null
    pure JV.null


def m_setTesting_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "testing" l_value
    pure JV.null


def m_setTestHtmlPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "testHtmlPath" l_value
    pure JV.null


def m_setMainPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "mainPath" l_value
    pure JV.null


def m_isMainPathValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abPath : JV := (JR.arg jargs 0)
    return (JV.bool true)


def m_isTestHtmlPathValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abPath : JV := (JR.arg jargs 0)
    return (JV.bool true)


def m_isTestingValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_testing : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.callStatic "BooleanUtil" "getInstance_0" #[]) "isStringBoolean_1" #[l_testing])


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField this "TESTING"), (<- JR.call this "getTesting_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField this "MAINPATH"), (<- JR.call this "getMainPath_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField this "TESTHTMLPATH"), (<- JR.call this "getTestHtmlPath_0" #[])])
    return l_hashMap


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InitInfo",
    javaName := "org.allbinary.business.init.InitInfo",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("TESTING", JV.null), ("MAINPATH", JV.null), ("TESTHTMLPATH", JV.null), ("testing", JV.null), ("mainPath", JV.null), ("testHtmlPath", JV.null), ("hasRead", (JV.bool false))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("set_0", #[], false, m_set_0), 
        ("set_1", #["HashMap"], false, m_set_1), 
        ("get_0", #[], false, m_get_0), 
        ("setHasRead_1", #["boolean"], false, m_setHasRead_1), 
        ("updateIfNeeded_0", #[], false, m_updateIfNeeded_0), 
        ("isTesting_0", #[], false, m_isTesting_0), 
        ("getTesting_0", #[], false, m_getTesting_0), 
        ("getTestHtmlPath_0", #[], false, m_getTestHtmlPath_0), 
        ("getMainPath_0", #[], false, m_getMainPath_0), 
        ("setTesting_1", #["String"], false, m_setTesting_1), 
        ("setTestHtmlPath_1", #["AbPath"], false, m_setTestHtmlPath_1), 
        ("setMainPath_1", #["AbPath"], false, m_setMainPath_1), 
        ("isMainPathValid_1", #["AbPath"], false, m_isMainPathValid_1), 
        ("isTestHtmlPathValid_1", #["AbPath"], false, m_isTestHtmlPathValid_1), 
        ("isTestingValid_1", #["String"], false, m_isTestingValid_1), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InitInfo


