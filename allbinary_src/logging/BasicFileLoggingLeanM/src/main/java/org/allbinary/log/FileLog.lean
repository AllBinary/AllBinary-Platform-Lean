-- Generated Code Do Not Modify
-- package org.allbinary.log
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileLog

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FileLog" "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setStatic "FileLog" "extension" (<- JR.new "String" #[(JV.str "dat")])
    JR.setStatic "FileLog" "fileName" (<- JR.new "String" #[(<- JR.concat (JV.str "log.") (<- JR.getStatic "FileLog" "extension"))])
    JR.setStatic "FileLog" "backupFileName" (<- JR.call (<- JR.getStatic "FileLog" "fileName") "concat_1" #[(JV.str ".bak")])
    JR.setStatic "FileLog" "logFile" (<- JR.new "File" #[(<- JR.getStatic "FileLog" "logPath"), (<- JR.getStatic "FileLog" "fileName")])
    pure JV.null


def m_createLogFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        JR.setStatic "FileLog" "logFile" (<- JR.new "File" #[(<- JR.getStatic "FileLog" "logPath"), (<- JR.getStatic "FileLog" "fileName")])
        if JR.truth (JR.not (<- JR.getStatic "FileLog" "firstTime")) then
            JR.setStatic "FileLog" "fileOut" (<- JR.new "BufferedWriter" #[(<- JR.new "FileWriter" #[(<- JR.getStatic "FileLog" "logFile")])])
            pure ()
        else
            JR.setStatic "FileLog" "firstTime" (JV.bool false)
            let mut l_raFile : JV := (<- JR.new "RandomAccessFile" #[(<- JR.getStatic "FileLog" "logFile"), (JV.str "rw")])
            let _ := (<- JR.call l_raFile "seek_1" #[(<- JR.call l_raFile "length_0" #[])])
            JR.setStatic "FileLog" "fileOut" (<- JR.new "BufferedWriter" #[(<- JR.new "FileWriter" #[(<- JR.call l_raFile "getFD_0" #[])])])
            pure ()
        let mut l_canWrite : JV := (<- JR.call (<- JR.getStatic "FileLog" "logFile") "canWrite_0" #[])
        return l_canWrite
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (JV.str "Error Creating Log: ") l_e)])
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_createLogFileBackup_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringMaker : JV := (<- JR.new "StringMaker" #[])
        JR.setStatic "FileLog" "logFileBak" (<- JR.new "File" #[(<- JR.getStatic "FileLog" "logPath"), (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringMaker "append_1" #[(<- JR.getStatic "FileLog" "backupFileName")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "PERIOD")]) "appendint_1" #[(<- JR.getStatic "FileLog" "backupIndex")]) "toString_0" #[])])
        repeat
            if !(JR.truth (<- JR.call (<- JR.getStatic "FileLog" "logFileBak") "isFile_0" #[])) then break
            JR.setStatic "FileLog" "backupIndex" (JR.inc (<- JR.getStatic "FileLog" "backupIndex"))
            let _ := (<- JR.call l_stringMaker "delete_2" #[(JV.int 0), (<- JR.call l_stringMaker "length_0" #[])])
            JR.setStatic "FileLog" "logFileBak" (<- JR.new "File" #[(<- JR.getStatic "FileLog" "logPath"), (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringMaker "append_1" #[(<- JR.getStatic "FileLog" "backupFileName")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "PERIOD")]) "appendint_1" #[(<- JR.getStatic "FileLog" "backupIndex")]) "toString_0" #[])])
            pure ()
        let mut l_line : JV := (<- JR.new "String" #[])
        let mut l_tmpOut : JV := (<- JR.new "BufferedWriter" #[(<- JR.new "FileWriter" #[(<- JR.getStatic "FileLog" "logFileBak")])])
        let mut l_tmpIn : JV := (<- JR.new "BufferedReader" #[(<- JR.new "FileReader" #[(<- JR.getStatic "FileLog" "logFile")])])
        repeat
            if !(JR.truth (<- JR.call l_tmpIn "ready_0" #[])) then break
            l_line := (<- JR.call l_tmpIn "readLine_0" #[])
            let _ := (<- JR.call l_tmpOut "write_3" #[l_line, (JV.int 0), (<- JR.call l_line "length_0" #[])])
            let _ := (<- JR.call l_tmpOut "newLine_0" #[])
            pure ()
        let _ := (<- JR.call l_tmpOut "flush_0" #[])
        let _ := (<- JR.call l_tmpOut "close_0" #[])
        let _ := (<- JR.call l_tmpIn "close_0" #[])
        let _ := (<- JR.call (<- JR.getStatic "FileLog" "logFile") "delete_0" #[])
        return (JV.bool true)
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (JV.str "Error Creating Backup: ") l_e)])
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_put_3_String_Any_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_specialMessage : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    let mut l_functionName : JV := (JR.arg jargs 2)
    return (<- JR.callStatic "FileLog" "put_4" #[l_specialMessage, l_anyType, l_functionName, JV.null])


def m_put_4_String_Any_String_Throwable (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_specialMessage : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    let mut l_functionName : JV := (JR.arg jargs 2)
    let mut l_exception : JV := (JR.arg jargs 3)
    try
        if JR.truth (<- JR.eq (<- JR.getStatic "FileLog" "firstTime") (JV.bool true)) then
            let _ := (<- JR.callStatic "FileLog" "createLogFileBackup_0" #[])
            if JR.truth (<- JR.eq (<- JR.callStatic "FileLog" "createLogFile_0" #[]) (JV.bool false)) then
                return (<- JR.new "String" #[(JV.str "Log File Creation Error")])
            pure ()
        let mut l_length : JV := (JR.asJ (JR.toJ (<- JR.call (<- JR.getStatic "FileLog" "logFile") "length_0" #[])))
        if JR.truth (<- JR.gt l_length (<- JR.getStatic "FileLog" "logLength")) then
            if JR.truth (<- JR.cor (JR.not ((<- JR.callStatic "FileLog" "createLogFileBackup_0" #[]))) (do pure (<- JR.eq (<- JR.callStatic "FileLog" "createLogFile_0" #[]) (JV.bool false)))) then
                return (<- JR.new "String" #[(JV.str "Couldn't Create a Backup file")])
            pure ()
        let mut l_className : JV := (<- JR.new "String" #[(<- JR.getField (<- JR.getStatic "FileLog" "stringUtil") "NULL_STRING")])
        if JR.truth (<- JR.eq l_functionName JV.null) then
            l_functionName := (<- JR.new "String" #[(<- JR.getField (<- JR.getStatic "FileLog" "stringUtil") "NULL_STRING")])
            pure ()
        if JR.truth (<- JR.eq l_specialMessage JV.null) then
            l_specialMessage := (<- JR.new "String" #[(<- JR.getField (<- JR.getStatic "FileLog" "stringUtil") "NULL_STRING")])
            pure ()
        if JR.truth (<- JR.ne (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getName_0" #[]) JV.null) then
            l_className := (<- JR.new "String" #[(<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getName_0" #[])])
            pure ()
        let mut l_message : JV := (<- JR.call (<- JR.callStatic "LogFormatUtil" "getInstance_0" #[]) "get_4" #[l_className, l_functionName, l_specialMessage, l_exception])
        let _ := (<- JR.call (<- JR.getStatic "FileLog" "fileOut") "write_3" #[l_message, (JV.int 0), (<- JR.call l_message "length_0" #[])])
        let _ := (<- JR.call (<- JR.getStatic "FileLog" "fileOut") "newLine_0" #[])
        let _ := (<- JR.call (<- JR.getStatic "FileLog" "fileOut") "flush_0" #[])
        return (<- JR.new "String" #[(<- JR.concat (<- JR.getStatic "FileLog" "ORG_ALLBINARY") l_message)])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            return (<- JR.new "String" #[(<- JR.concat (JV.str "Error: ") l_e)])
        else
            throw jex2
    pure JV.null


def m_put_3_String_String_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_specialMessage : JV := (JR.arg jargs 0)
    let mut l_className : JV := (JR.arg jargs 1)
    let mut l_functionName : JV := (JR.arg jargs 2)
    return (<- JR.callStatic "FileLog" "put_4" #[l_specialMessage, l_className, l_functionName, JV.null])


def m_put_4_String_String_String_Exception (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_specialMessage : JV := (JR.arg jargs 0)
    let mut l_className : JV := (JR.arg jargs 1)
    let mut l_functionName : JV := (JR.arg jargs 2)
    let mut l_exception : JV := (JR.arg jargs 3)
    try
        if JR.truth (<- JR.eq (<- JR.getStatic "FileLog" "firstTime") (JV.bool true)) then
            let _ := (<- JR.callStatic "FileLog" "createLogFileBackup_0" #[])
            if JR.truth (<- JR.eq (<- JR.callStatic "FileLog" "createLogFile_0" #[]) (JV.bool false)) then
                return (<- JR.new "String" #[(JV.str "Log File Creation Error")])
            pure ()
        let mut l_length : JV := (JR.asJ (JR.toJ (<- JR.call (<- JR.getStatic "FileLog" "logFile") "length_0" #[])))
        if JR.truth (<- JR.gt l_length (<- JR.getStatic "FileLog" "logLength")) then
            if JR.truth (<- JR.cor (JR.not ((<- JR.callStatic "FileLog" "createLogFileBackup_0" #[]))) (do pure (<- JR.eq (<- JR.callStatic "FileLog" "createLogFile_0" #[]) (JV.bool false)))) then
                return (<- JR.new "String" #[(JV.str "Couldn't Create a Backup file")])
            pure ()
        if JR.truth (<- JR.eq l_functionName JV.null) then
            l_functionName := (<- JR.new "String" #[(<- JR.getField (<- JR.getStatic "FileLog" "stringUtil") "NULL_STRING")])
            pure ()
        if JR.truth (<- JR.eq l_specialMessage JV.null) then
            l_specialMessage := (<- JR.new "String" #[(<- JR.getField (<- JR.getStatic "FileLog" "stringUtil") "NULL_STRING")])
            pure ()
        let mut l_message : JV := (<- JR.call (<- JR.callStatic "LogFormatUtil" "getInstance_0" #[]) "get_4" #[l_className, l_functionName, l_specialMessage, l_exception])
        let _ := (<- JR.call (<- JR.getStatic "FileLog" "fileOut") "write_3" #[l_message, (JV.int 0), (<- JR.call l_message "length_0" #[])])
        let _ := (<- JR.call (<- JR.getStatic "FileLog" "fileOut") "newLine_0" #[])
        let _ := (<- JR.call (<- JR.getStatic "FileLog" "fileOut") "flush_0" #[])
        return (<- JR.new "String" #[(<- JR.concat (<- JR.getStatic "FileLog" "ORG_ALLBINARY") l_message)])
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            return (<- JR.new "String" #[(<- JR.concat (JV.str "Error: ") l_e)])
        else
            throw jex3
    pure JV.null


def m_getFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.concat (<- JR.getStatic "FileLog" "logPath") (<- JR.getStatic "FileLog" "fileName"))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FileLog",
    javaName := "org.allbinary.log.FileLog",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("stringUtil", JV.null), ("logLength", (JR.asJ (JV.int 33000000))), ("logPath", (JV.str "g:\\log\\")), ("extension", JV.null), ("fileName", JV.null), ("backupFileName", JV.null), ("ORG_ALLBINARY", (JV.str "org.allbinary: ")), ("firstTime", (JV.bool true)), ("logFile", JV.null), ("logFileBak", JV.null), ("fileOut", JV.null), ("backupIndex", (JV.int 0))],
    methods := #[
        ("createLogFile_0", #[], true, m_createLogFile_0), 
        ("createLogFileBackup_0", #[], true, m_createLogFileBackup_0), 
        ("put_3", #["String", "Any", "String"], true, m_put_3_String_Any_String), 
        ("put_4", #["String", "Any", "String", "Throwable"], true, m_put_4_String_Any_String_Throwable), 
        ("put_3", #["String", "String", "String"], true, m_put_3_String_String_String), 
        ("put_4", #["String", "String", "String", "Exception"], true, m_put_4_String_String_String_Exception), 
        ("getFilePath_0", #[], true, m_getFilePath_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileLog


