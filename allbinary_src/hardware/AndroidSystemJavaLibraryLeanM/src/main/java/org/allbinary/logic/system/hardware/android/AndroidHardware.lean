-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.hardware.android
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidHardware

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "componentInterfaceVector" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "PROC_BUS_INPUT_DIRECTORY" (JV.str "/proc/bus/input/")
    JR.setField this "DEVICES" (<- JR.concat (<- JR.getField this "PROC_BUS_INPUT_DIRECTORY") (JV.str "devices/"))
    JR.setField this "MINHARDWARE" (JR.asI (JV.int 3))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filePath : JV := (JR.arg jargs 0)
    let mut l_lineNumberReader : JV := (<- JR.getStatic "NullCloseable" "NULL_CLOSEABLE")
    try
        l_lineNumberReader := (<- JR.call this "get_1" #[l_filePath])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (JV.str "Hardware Data: ") (<- JR.call this "toString_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT"), l_e])
            throw l_e
        else
            throw jex0
    finally
        if JR.truth (<- JR.ne l_lineNumberReader JV.null) then
            let _ := (<- JR.call l_lineNumberReader "close_0" #[])
            pure ()
        pure ()
    pure JV.null


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filePath : JV := (JR.arg jargs 0)
    JR.setField this "componentInterfaceVector" (<- JR.new "BasicArrayListD" #[])
    let mut l_pciFile : JV := (<- JR.new "FileReader" #[l_filePath])
    let mut l_lineNumberReader : JV := (<- JR.new "LineNumberReader" #[l_pciFile])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "File Found"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    let mut l_nextLine : JV := (<- JR.call l_lineNumberReader "readLine_0" #[])
    repeat
        if !(JR.truth (<- JR.ne l_nextLine JV.null)) then break
        l_nextLine := (<- JR.call l_lineNumberReader "readLine_0" #[])
        let _ := (<- JR.call (<- JR.getField this "componentInterfaceVector") "add_1" #[(<- JR.new "UnknownHardware" #[l_nextLine])])
        pure ()
    return l_lineNumberReader


def m_getComponent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "componentInterfaceVector") "get_1" #[l_index])


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuilder : JV := (<- JR.new "StringMaker" #[])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "componentInterfaceVector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_componentInterface : JV := (<- JR.call (<- JR.getField this "componentInterfaceVector") "get_1" #[l_index])
            let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.call l_componentInterface "toString_0" #[])])
            let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_stringBuilder "toString_0" #[])


def m_compareTo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hardwareInterface : JV := (JR.arg jargs 0)
    return (JV.bool true)


def m_difference_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hardwareInterface : JV := (JR.arg jargs 0)
    return (<- JR.getField (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "NULL_TABLE")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "init_1" #[(<- JR.getField this "DEVICES")])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "componentInterfaceVector") "size_0" #[]))
    if JR.truth (<- JR.lt l_size (<- JR.getField this "MINHARDWARE")) then
        throw (<- JR.new "Exception" #[(JV.str "Not Enough Data For A Valid License On Linux")])
    pure this

initialize JR.registerClass {
    name := "AndroidHardware",
    javaName := "org.allbinary.logic.system.hardware.android.AndroidHardware",
    super := "Object",
    interfaces := #["HardwareInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("componentInterfaceVector", JV.null), ("PROC_BUS_INPUT_DIRECTORY", JV.null), ("DEVICES", JV.null), ("MINHARDWARE", (JV.int 0))],
    statics := #[],
    methods := #[
        ("init_1", #["String"], false, m_init_1), 
        ("get_1", #["String"], false, m_get_1), 
        ("getComponent_1", #["int"], false, m_getComponent_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("compareTo_1", #["HardwareInterface"], false, m_compareTo_1), 
        ("difference_1", #["HardwareInterface"], false, m_difference_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidHardware


