-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.robot
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputRobotFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "hashtable" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "InputRobotFactory" "inputRobotFactory" (<- JR.new "InputRobotFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "InputRobotFactory" "inputRobotFactory")


def m_addListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_helpSetListenerInterface : JV := (JR.arg jargs 0)
    JR.setField this "helpSetListenerInterface" l_helpSetListenerInterface
    pure JV.null


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputRobotInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Adding InputRobotInterface: ") (<- JR.call l_inputRobotInterface "getName_0" #[])), this, (JV.str "add")])
    let _ := (<- JR.call (<- JR.call this "get_0" #[]) "put_2" #[(<- JR.call l_inputRobotInterface "getName_0" #[]), l_inputRobotInterface])
    let mut l_helpSet : JV := (<- JR.call l_inputRobotInterface "getHelpSet_0" #[])
    if JR.truth (<- JR.ne (<- JR.getField this "helpSetListenerInterface") JV.null) then
        if JR.truth (<- JR.ne l_helpSet JV.null) then
            if JR.truth (JR.not (<- JR.callStatic "JavaHelpSetNotifier" "isNotified_1" #[l_helpSet])) then
                let mut l_helpSetEvent : JV := (<- JR.new "HelpSetEvent" #[this, l_helpSet, (<- JR.getStatic "HelpSetEvent" "HELPSET_ADDED")])
                let _ := (<- JR.call (<- JR.getField this "helpSetListenerInterface") "helpSetAdded_1" #[l_helpSetEvent])
                pure ()
            pure ()
        else
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Null HelpSet For: ") (<- JR.call l_inputRobotInterface "getName_0" #[])), this, (JV.str "add")])
            pure ()
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "No HelpSet Listener"), this, (JV.str "add")])
        pure ()
    pure JV.null


def m_loadLibraries_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_set : JV := (<- JR.call (<- JR.call this "get_0" #[]) "keySet_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Loading Libraries"), this, (JV.str "loadLibraries")])
    let mut l_nameArray : JV := (<- JR.call l_set "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_nameArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_inputRobotInterface : JV := (<- JR.call (<- JR.callStatic "InputRobotFactory" "getInstance_0" #[]) "get_1" #[(<- JR.aget l_nameArray l_index)])
            let _ := (<- JR.callStatic "InputRobotFactory" "loadLibrary_1" #[l_inputRobotInterface])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_loadLibraries_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_collection : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let _ := (<- JR.call l_logUtil "putF_3" #[(JV.str "Loading Libraries"), (JV.str "InputRobotFactory"), (JV.str "loadLibraries")])
    let mut l_iterator : JV := (<- JR.call l_collection "iterator_0" #[])
    repeat
        if !(JR.truth (<- JR.call l_iterator "hasNext_0" #[])) then break
        let _ := (<- JR.callStatic "InputRobotFactory" "loadLibrary_1" #[(<- JR.call l_iterator "next_0" #[])])
        pure ()
    pure JV.null


def m_loadLibrary_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputRobotInterface : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    if JR.truth (<- JR.callStatic "InterfaceUtil" "isImplemented_2" #[(<- JR.classOf "SecuredNativeLibraryInterface"), l_inputRobotInterface]) then
        let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.concat (JV.str "Loading Library: ") (<- JR.call l_inputRobotInterface "getName_0" #[])), (JV.str "InputRobotFactory"), (JV.str "loadLibraries")])
        let mut l_securedNativeLibraryInterface : JV := l_inputRobotInterface
        let _ := (<- JR.call l_securedNativeLibraryInterface "load_0" #[])
        pure ()
    pure JV.null


def m_unloadLibraries_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Unloading Libraries"), this, (JV.str "unloadLibraries")])
    let mut l_set : JV := (<- JR.call (<- JR.call this "get_0" #[]) "keySet_0" #[])
    let mut l_inputRobotInterface : JV := JV.null
    let mut l_inputRobotArray : JV := (<- JR.call l_set "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_inputRobotArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_inputRobotInterface := (<- JR.call this "get_1" #[(<- JR.aget l_inputRobotArray l_index)])
            if JR.truth (<- JR.callStatic "InterfaceUtil" "isImplemented_2" #[(<- JR.classOf "SecuredNativeLibraryInterface"), l_inputRobotInterface]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Unloading Library: ") (<- JR.call l_inputRobotInterface "getName_0" #[])), this, (JV.str "unloadLibraries")])
                let mut l_securedNativeLibraryInterface : JV := l_inputRobotInterface
                let _ := (<- JR.call l_securedNativeLibraryInterface "unload_0" #[])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "hashtable")


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Getting Robot: ") l_name), this, (JV.str "getRobots")])
    return (<- JR.call (<- JR.getField this "hashtable") "get_1" #[l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    try
        let mut l_graphenv : JV := (<- JR.callStatic "GraphicsEnvironment" "getLocalGraphicsEnvironment_0" #[])
        let mut l_screens : JV := (<- JR.call l_graphenv "getScreenDevices_0" #[])
        let mut l_inputRobotInterface : JV := JV.null
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.alen l_screens))) then break
                l_inputRobotInterface := (<- JR.new "InputRobot" #[(<- JR.aget l_screens l_i)])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Adding Robot: ") (<- JR.call l_inputRobotInterface "getName_0" #[])), this, (JV.str "getRobots")])
                let _ := (<- JR.call (<- JR.call this "get_0" #[]) "put_2" #[(<- JR.call l_inputRobotInterface "getName_0" #[]), l_inputRobotInterface])
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Number Of Robots: ") (<- JR.call (<- JR.getField this "hashtable") "size_0" #[])), this, (JV.str "getRobots")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "InputRobotFactory",
    javaName := "org.allbinary.input.automation.robot.InputRobotFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("hashtable", JV.null), ("helpSetListenerInterface", JV.null)],
    statics := #[("inputRobotFactory", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("addListener_1", #["HelpSetListener"], false, m_addListener_1), 
        ("add_1", #["InputRobotInterface"], false, m_add_1), 
        ("loadLibraries_0", #[], false, m_loadLibraries_0), 
        ("loadLibraries_1", #["Collection"], true, m_loadLibraries_1), 
        ("loadLibrary_1", #["InputRobotInterface"], true, m_loadLibrary_1), 
        ("unloadLibraries_0", #[], false, m_unloadLibraries_0), 
        ("get_0", #[], false, m_get_0), 
        ("get_1", #["String"], false, m_get_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputRobotFactory


