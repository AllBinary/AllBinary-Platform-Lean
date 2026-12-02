-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.log
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FrameLog

def jfields (this : JV) : JM JV := do
    JR.setField this "infoStringBuffer" (<- JR.new "StringMaker" #[])
    JR.setField this "actionsStringBuffer" (<- JR.new "StringMaker" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FrameLog" "frameBytes" (<- JR.call (<- JR.new "String" #[(JV.str "Frame: ")]) "getBytes_0" #[])
    JR.setStatic "FrameLog" "info" (<- JR.call (<- JR.new "String" #[(JV.str "Info: \n")]) "getBytes_0" #[])
    JR.setStatic "FrameLog" "actions" (<- JR.call (<- JR.new "String" #[(JV.str "Actions: \n")]) "getBytes_0" #[])
    pure JV.null


def m_addInfo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_infoString : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "infoStringBuffer") "append_1" #[l_infoString])
    pure JV.null


def m_addActions_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vectorOfStrings : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (<- JR.call l_vectorOfStrings "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call this "addAction_1" #[(<- JR.call l_vectorOfStrings "get_1" #[l_index])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_addAction_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_action : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "actionsStringBuffer") "append_1" #[l_action])
    let _ := (<- JR.call (<- JR.getField this "actionsStringBuffer") "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
    pure JV.null


def m_write_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filePathStringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(<- JR.getStatic "ImageOutputData" "SAVE_PATH")])
    let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(<- JR.callStatic "LongUtil" "fillIn_1" #[(<- JR.call (<- JR.getField this "frame") "toString_0" #[])])])
    let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(JV.str ".txt")])
    let mut l_filePath : JV := (<- JR.call l_filePathStringBuffer "toString_0" #[])
    let mut l_fileOutputStream : JV := (<- JR.new "FileOutputStream" #[(<- JR.new "File" #[l_filePath])])
    let _ := (<- JR.call l_fileOutputStream "write_1" #[(<- JR.getStatic "FrameLog" "frameBytes")])
    let _ := (<- JR.call l_fileOutputStream "write_1" #[(<- JR.call (<- JR.call (<- JR.call this "getFrame_0" #[]) "toString_0" #[]) "getBytes_0" #[])])
    let _ := (<- JR.call l_fileOutputStream "write_1" #[(JV.char 10)])
    let _ := (<- JR.call l_fileOutputStream "write_1" #[(<- JR.getStatic "FrameLog" "info")])
    let _ := (<- JR.call l_fileOutputStream "write_1" #[(<- JR.call (<- JR.call (<- JR.getField this "infoStringBuffer") "toString_0" #[]) "getBytes_0" #[])])
    let _ := (<- JR.call l_fileOutputStream "write_1" #[(JV.char 10)])
    let _ := (<- JR.call l_fileOutputStream "write_1" #[(<- JR.getStatic "FrameLog" "actions")])
    let _ := (<- JR.call l_fileOutputStream "write_1" #[(<- JR.call (<- JR.call (<- JR.getField this "actionsStringBuffer") "toString_0" #[]) "getBytes_0" #[])])
    let _ := (<- JR.call l_fileOutputStream "close_0" #[])
    pure JV.null


def m_getFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "frame")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "frame" l_frame
    pure this

initialize JR.registerClass {
    name := "FrameLog",
    javaName := "org.allbinary.input.automation.log.FrameLog",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("frame", JV.null), ("infoStringBuffer", JV.null), ("actionsStringBuffer", JV.null)],
    statics := #[("frameBytes", JV.null), ("info", JV.null), ("actions", JV.null)],
    methods := #[
        ("addInfo_1", #["String"], false, m_addInfo_1), 
        ("addActions_1", #["BasicArrayList"], false, m_addActions_1), 
        ("addAction_1", #["String"], false, m_addAction_1), 
        ("write_0", #[], false, m_write_0), 
        ("getFrame_0", #[], false, m_getFrame_0), 
        ("jinit_1", #["Long"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FrameLog


