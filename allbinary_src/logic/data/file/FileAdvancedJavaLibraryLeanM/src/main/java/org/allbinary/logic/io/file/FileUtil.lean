-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "directory" (<- JR.callStatic "Directory" "getInstance_0" #[])
    JR.setField this "logConfigTypeFactory" (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "streamUtil" (<- JR.callStatic "StreamUtil" "getInstance_0" #[])
    JR.setField this "WRITE_LABEL" (JV.str "Write file: ")
    JR.setField this "DATA_LABEL" (JV.str " data: ")
    JR.setField this "WRITE_METHOD" (JV.str "write")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FileUtil" "instance" (<- JR.new "FileUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "FileUtil" "instance")


def m_write_2_InputStream_AbFile (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputStream : JV := (JR.arg jargs 0)
    let mut l_file : JV := (JR.arg jargs 1)
    let mut l_dataOutputStream : JV := (<- JR.call (<- JR.callStatic "DataOutputStreamFactory" "getInstance_0" #[]) "getInstanceForAbFile_1" #[l_file])
    let _ := (<- JR.call this "write_2" #[l_inputStream, l_dataOutputStream])
    pure JV.null


def m_write_2_InputStream_AbDataOutputStream (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputStream : JV := (JR.arg jargs 0)
    let mut l_dataOutputStream : JV := (JR.arg jargs 1)
    try
        l_dataOutputStream := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "get_3" #[l_inputStream, l_dataOutputStream, (<- JR.newArray "B" 1 #[(JV.int 16384)])])
        let _ := (<- JR.call l_dataOutputStream "flush_0" #[])
        pure ()
    finally
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_dataOutputStream])
        pure ()
    pure JV.null


def m_write_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputStream : JV := (JR.arg jargs 0)
    let mut l_dataOutputStream : JV := (JR.arg jargs 1)
    let mut l_buffer : JV := (JR.arg jargs 2)
    try
        l_dataOutputStream := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "get_3" #[l_inputStream, l_dataOutputStream, l_buffer])
        let _ := (<- JR.call l_dataOutputStream "flush_0" #[])
        pure ()
    finally
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_dataOutputStream])
        pure ()
    pure JV.null


def m_copy_2_AbFileInputStream_AbDataOutputStream (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dataInputStream : JV := (JR.arg jargs 0)
    let mut l_dataOutputStream : JV := (JR.arg jargs 1)
    try
        l_dataOutputStream := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "get_3" #[l_dataInputStream, l_dataOutputStream, (<- JR.newArray "B" 1 #[(JV.int 16384)])])
        let _ := (<- JR.call l_dataOutputStream "flush_0" #[])
        pure ()
    finally
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_dataOutputStream])
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_dataInputStream])
        pure ()
    pure JV.null


def m_fixPath_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    let mut l_realPath : JV := (JR.arg jargs 2)
    let mut l_cloud : JV := (JR.arg jargs 3)
    let mut l_beginIndex : JV := (JR.asI (<- JR.add (<- JR.call (<- JR.call l_file "getPath_0" #[]) "indexOf_1" #[l_cloud]) (<- JR.call l_cloud "length_0" #[])))
    let mut l_endIndex : JV := (JR.asI (<- JR.call (<- JR.call l_file "getPath_0" #[]) "indexOf_1" #[(<- JR.call l_file "getName_0" #[])]))
    let mut l_fixedPathString : JV := (<- JR.concat (<- JR.call l_realPath "toFileSystemString_0" #[]) (<- JR.call (<- JR.call l_file "getPath_0" #[]) "substring_2" #[l_beginIndex, l_endIndex]))
    let mut l_fixedPath : JV := (<- JR.new "AbPath" #[l_fixedPathString, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let _ := (<- JR.call (<- JR.getField this "directory") "create_1" #[l_fixedPath])
    let mut l_string : JV := (<- JR.call l_fixedPath "toFileSystemString_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_string, this, (JV.str "fixPath")])
        pure ()
    let mut l_outPath : JV := (<- JR.new "AbPath" #[l_string, (<- JR.call l_file "getName_0" #[])])
    return l_outPath


def m_copyToCloud_4_AbFile_AbPath_AbPath_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    let mut l_realPath : JV := (JR.arg jargs 2)
    let mut l_cloud : JV := (JR.arg jargs 3)
    let _ := (<- JR.call this "copyToCloud_6" #[l_file, l_path, l_realPath, l_cloud, (JV.bool false), (JV.bool false)])
    pure JV.null


def m_copyToCloud_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_path : JV := (JR.arg jargs 1)
    let mut l_realPath : JV := (JR.arg jargs 2)
    let mut l_cloud : JV := (JR.arg jargs 3)
    let mut l_overwriteNewer : JV := (JR.arg jargs 4)
    let mut l_overwriteAll : JV := (JR.arg jargs 5)
    try
        let mut l_outPath : JV := (<- JR.call this "fixPath_4" #[l_file, l_path, l_realPath, l_cloud])
        let mut l_outFile : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[l_outPath])
        if JR.truth (JR.not (<- JR.call this "copyPrepare_4" #[l_file, l_outFile, l_overwriteNewer, l_overwriteAll])) then
            return JV.null
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Out File: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_outFile "getPath_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " In File: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_file "getPath_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to cloud.")])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), (JV.str "copyToCloud")])
                pure ()
            pure ()
        let mut l_dataOutputStream : JV := (<- JR.call (<- JR.callStatic "DataOutputStreamFactory" "getInstance_0" #[]) "getInstanceForAbFile_1" #[l_outFile])
        let mut l_fileInputStream : JV := (<- JR.new "AbFileLocalInputStream" #[l_file])
        let _ := (<- JR.call this "copy_2" #[l_fileInputStream, l_dataOutputStream])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILEERROR")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Error Copying File File: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_file "toString_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to cloud.")])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), (JV.str "copyToCloud"), l_e])
                pure ()
            throw l_e
        else
            throw jex3
    pure JV.null


def m_copyToCloud_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_outFile : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "copyToCloud_4" #[l_file, l_outFile, (JV.bool false), (JV.bool false)])
    pure JV.null


def m_copyToCloud_4_AbFile_AbFile_boolean_boolean (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_outFile : JV := (JR.arg jargs 1)
    let mut l_overwriteNewer : JV := (JR.arg jargs 2)
    let mut l_overwriteAll : JV := (JR.arg jargs 3)
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if JR.truth (JR.not (<- JR.call this "copyPrepare_4" #[l_file, l_outFile, l_overwriteNewer, l_overwriteAll])) then
            return JV.null
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Out File: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_outFile "getPath_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " In File: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_file "getPath_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to cloud.")])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), (JV.str "copyToCloud")])
                pure ()
            pure ()
        let mut l_dataOutputStream : JV := (<- JR.call (<- JR.callStatic "DataOutputStreamFactory" "getInstance_0" #[]) "getInstanceForAbFile_1" #[l_outFile])
        let mut l_fileInputStream : JV := (<- JR.new "AbFileLocalInputStream" #[l_file])
        let _ := (<- JR.call this "copy_2" #[l_fileInputStream, l_dataOutputStream])
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILEERROR")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Error Copying File File: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_file "toString_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to cloud.")])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), (JV.str "copyToCloud"), l_e])
                pure ()
            throw l_e
        else
            throw jex4
    pure JV.null


def m_copyPrepare_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromFile : JV := (JR.arg jargs 0)
    let mut l_toFile : JV := (JR.arg jargs 1)
    let mut l_overwriteNewer : JV := (JR.arg jargs 2)
    let mut l_overwriteAll : JV := (JR.arg jargs 3)
    if JR.truth (<- JR.call l_toFile "exists_0" #[]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if JR.truth l_overwriteAll then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Overwriting File: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_toFile "getPath_0" #[])])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), (JV.str "copyFile")])
                pure ()
            let _ := (<- JR.call l_toFile "delete_0" #[])
            let _ := (<- JR.call l_toFile "createNewFile_0" #[])
            pure ()
        else
            if JR.truth (<- JR.cand (<- JR.lt (<- JR.call l_toFile "lastModified_0" #[]) (<- JR.call l_fromFile "lastModified_0" #[])) (do pure l_overwriteNewer)) then
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
                    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Newer by: ")])
                    let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(<- JR.sub (<- JR.call l_fromFile "lastModified_0" #[]) (<- JR.call l_toFile "lastModified_0" #[]))])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "ms ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Copying File: ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_toFile "getPath_0" #[])])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), (JV.str "copyFile")])
                    pure ()
                let _ := (<- JR.call l_toFile "delete_0" #[])
                let _ := (<- JR.call l_toFile "createNewFile_0" #[])
                pure ()
            else
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
                    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "File Already Exists")])
                    if JR.truth l_overwriteNewer then
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " And Is Not Older")])
                        pure ()
                    else
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " And Not A In Overwrite Mode")])
                        pure ()
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "COLON_SEP")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_toFile "getPath_0" #[])])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), (JV.str "copyFile")])
                    pure ()
                return (JV.bool false)
        pure ()
    else
        let _ := (<- JR.call l_toFile "createNewFile_0" #[])
        pure ()
    return (JV.bool true)


def m_copyFile_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromFile : JV := (JR.arg jargs 0)
    let mut l_toFile : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "copyFile_4" #[l_fromFile, l_toFile, (JV.bool false), (JV.bool false)])
    pure JV.null


def m_copyFile_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromFile : JV := (JR.arg jargs 0)
    let mut l_toFile : JV := (JR.arg jargs 1)
    let mut l_overwriteNewer : JV := (JR.arg jargs 2)
    let mut l_overwriteAll : JV := (JR.arg jargs 3)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Copying ")])
            let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(JR.toJ (<- JR.call l_fromFile "length_0" #[]))])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " bytes from File: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fromFile "getPath_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_toFile "getPath_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), (JV.str "copyFile")])
            pure ()
        if JR.truth (JR.not (<- JR.call this "copyPrepare_4" #[l_fromFile, l_toFile, l_overwriteNewer, l_overwriteAll])) then
            return JV.null
        let mut l_dataOutputStream : JV := (<- JR.call (<- JR.callStatic "DataOutputStreamFactory" "getInstance_0" #[]) "getInstanceForAbFile_1" #[l_toFile])
        let mut l_fileInputStream : JV := (<- JR.callStatic "AbFileInputStream" "createFromAbFile_1" #[l_fromFile])
        let _ := (<- JR.call this "copy_2" #[l_fileInputStream, l_dataOutputStream])
        pure ()
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILEERROR")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Error Copying File fromFile: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fromFile "toString_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_toFile "toString_0" #[])])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), (JV.str "copyFile"), l_e])
                pure ()
            throw l_e
        else
            throw jex5
    pure JV.null


def m_getNewDirectory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromFile : JV := (JR.arg jargs 0)
    let mut l_newDirectory : JV := (<- JR.call l_fromFile "getPath_0" #[])
    let mut l_separatorChar : JV := (<- JR.getField (<- JR.callStatic "FilePathData" "getInstance_0" #[]) "PATH_START")
    if JR.truth (<- JR.call (<- JR.callStatic "AbIOSystem" "getInstance_0" #[]) "isType_1" #[(JV.str "com.vobject.appengine.java.io")]) then
        l_separatorChar := (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")
        pure ()
    let mut l_lastIndex : JV := (JR.asI (<- JR.call l_newDirectory "lastIndexOf_1" #[l_separatorChar]))
    if JR.truth (<- JR.ge l_lastIndex (<- JR.call l_newDirectory "length_0" #[])) then
        l_newDirectory := (<- JR.call l_newDirectory "substring_2" #[(JV.int 0), (<- JR.sub (<- JR.call l_newDirectory "length_0" #[]) (JV.int 1))])
        l_lastIndex := (JR.asI (<- JR.call l_newDirectory "lastIndexOf_1" #[l_separatorChar]))
        pure ()
    return (<- JR.call l_newDirectory "substring_2" #[l_lastIndex, (<- JR.call l_newDirectory "length_0" #[])])


def m_copyDirectoryPortion_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromDirectoryAbPath : JV := (JR.arg jargs 0)
    let mut l_toDirectoryAbPath : JV := (JR.arg jargs 1)
    let mut l_overwriteNewer : JV := (JR.arg jargs 2)
    let mut l_overwriteAll : JV := (JR.arg jargs 3)
    let mut l_current : JV := (JR.asI (JR.arg jargs 4))
    let mut l_total : JV := (JR.asI (JR.arg jargs 5))
    let mut l_file : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[l_fromDirectoryAbPath])
    if JR.truth (JR.not (<- JR.call l_file "isDirectory_0" #[])) then
        throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Not a directory: ") (<- JR.call l_file "getPath_0" #[]))])
    let mut l_fileList : JV := (<- JR.call (<- JR.getField this "directory") "search_2" #[l_file, (JV.bool true)])
    let mut l_size : JV := (JR.asI (<- JR.call l_fileList "size_0" #[]))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Searched: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_file "getPath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Total: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_size])
    let mut l_portion : JV := (JR.asI (<- JR.add (<- JR.div l_size l_total) (JV.int 1)))
    let mut l_start : JV := (JR.asI (<- JR.mul l_portion l_current))
    let mut l_end : JV := (JR.asI (<- JR.add l_start l_portion))
    if JR.truth (<- JR.gt l_end l_size) then
        l_end := (JR.asI l_size)
        pure ()
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Section: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_start])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " - ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_end])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), (JV.str "copySomeFilesToDirectory()")])
        pure ()
    let mut l_nextFile : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI l_start)
        repeat
            if !(JR.truth (<- JR.lt l_index l_end)) then break
            l_nextFile := (<- JR.call l_fileList "get_1" #[l_index])
            if JR.truth (<- JR.call l_nextFile "isDirectory_0" #[]) then
                pure ()
            else
                let mut l_path : JV := (<- JR.call (<- JR.new "AbPath" #[(<- JR.call l_nextFile "getPath_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]) "getPath_0" #[])
                let mut l_beginIndex : JV := (JR.asI (<- JR.call (<- JR.call l_fromDirectoryAbPath "getPath_0" #[]) "length_0" #[]))
                if JR.truth (<- JR.lt (<- JR.call l_path "indexOf_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])]) (JV.int 0)) then
                    l_beginIndex := (JR.castLike l_beginIndex (<- JR.sub l_beginIndex (<- JR.call (<- JR.call (<- JR.new "AbPath" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]) "getPath_0" #[]) "length_0" #[])))
                    pure ()
                let mut l_newPath : JV := (<- JR.concat (<- JR.call l_toDirectoryAbPath "toFileSystemString_0" #[]) (<- JR.call l_path "substring_1" #[l_beginIndex]))
                let mut l_toFile : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[(<- JR.new "AbPath" #[l_newPath, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])])
                let _ := (<- JR.call this "copyFile_4" #[l_nextFile, l_toFile, l_overwriteNewer, l_overwriteAll])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_copyDirectory_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromFile : JV := (JR.arg jargs 0)
    let mut l_to : JV := (JR.arg jargs 1)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Copying Directory from: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fromFile "getPath_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_to "getPath_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), (JV.str "copyDirectory")])
            pure ()
        let mut l_newDirectory : JV := (<- JR.callStatic "FileUtil" "getNewDirectory_1" #[l_fromFile])
        let mut l_newDirectoryAbPath : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.concat (<- JR.call l_to "getPath_0" #[]) (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")) l_newDirectory), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        if JR.truth (JR.not (<- JR.call (<- JR.getField this "directory") "create_1" #[l_newDirectoryAbPath])) then
            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Failed to create directory: ") l_newDirectoryAbPath)])
        let mut l_fileArray : JV := (<- JR.callStatic "FileWrapperUtil" "wrapFiles_1" #[(<- JR.call l_fromFile "listFiles_0" #[])])
        let mut l_size : JV := (JR.asI (<- JR.alen l_fileArray))
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Copying ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_size])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " files from: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fromFile "getPath_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_to "getPath_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), (JV.str "copyDirectory")])
            pure ()
        let mut l_file : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_file := (<- JR.aget l_fileArray l_index)
                if JR.truth (<- JR.call l_file "isFile_0" #[]) then
                    let _ := (<- JR.call this "copyFile_2" #[l_file, (<- JR.callStatic "AbFile" "createAbFilePathAndName_2" #[(<- JR.call l_newDirectoryAbPath "toString_0" #[]), (<- JR.call l_file "getName_0" #[])])])
                    pure ()
                else
                    if JR.truth (<- JR.call l_file "isDirectory_0" #[]) then
                        let _ := (<- JR.call this "copyDirectory_2" #[l_file, (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[l_newDirectoryAbPath])])
                        pure ()
                    else
                        throw (<- JR.new "Exception" #[(JV.str "File Copy Error")])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILEERROR")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Error Copying Directory fromFile: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fromFile "toString_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_to "toString_0" #[])])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), (JV.str "copyDirectory"), l_e])
                pure ()
            throw l_e
        else
            throw jex6
    pure JV.null


def m_copy_2_AbPath_AbPath (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromAbPath : JV := (JR.arg jargs 0)
    let mut l_to : JV := (JR.arg jargs 1)
    let mut l_COPY : JV := (JV.str "copy")
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Copying AbPaths from: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fromAbPath "toString_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_to "toString_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), l_COPY])
            pure ()
        if JR.truth (<- JR.eq l_fromAbPath JV.null) then
            throw (<- JR.new "Exception" #[(JV.str "Cannot Copy From A Null Location")])
        if JR.truth (<- JR.eq l_to JV.null) then
            throw (<- JR.new "Exception" #[(JV.str "Cannot Copy To A Null Location")])
        let mut l_fromLocationFile : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[l_fromAbPath])
        let mut l_toLocationFile : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[l_to])
        if JR.truth (<- JR.call l_fromLocationFile "isFile_0" #[]) then
            if JR.truth (<- JR.call l_toLocationFile "isDirectory_0" #[]) then
                let mut l_file : JV := (<- JR.callStatic "AbFile" "createAbFileWithChild_2" #[l_toLocationFile, (<- JR.call l_fromLocationFile "getName_0" #[])])
                let _ := (<- JR.call this "copyFile_2" #[l_fromLocationFile, l_file])
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
                    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Copied file=")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fromLocationFile "getName_0" #[])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " from: ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fromLocationFile "getPath_0" #[])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to: ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_toLocationFile "getPath_0" #[])])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), l_COPY])
                    pure ()
                pure ()
            else
                let _ := (<- JR.call this "copyFile_2" #[l_fromLocationFile, l_toLocationFile])
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
                    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Copied file with new name ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " from: ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fromLocationFile "getPath_0" #[])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to: ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_toLocationFile "getPath_0" #[])])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), l_COPY])
                    pure ()
                pure ()
            pure ()
        else
            if JR.truth (<- JR.cand (<- JR.call l_fromLocationFile "isDirectory_0" #[]) (do pure (<- JR.call l_toLocationFile "isDirectory_0" #[]))) then
                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_fromAbPath "toFileSystemString_0" #[]) "charAt_1" #[(<- JR.sub (<- JR.call (<- JR.call l_fromAbPath "toFileSystemString_0" #[]) "length_0" #[]) (JV.int 1))]) (<- JR.getStatic "File" "separatorChar")) then
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Copying subdirectories"), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), l_COPY])
                        pure ()
                    let mut l_fileArray : JV := (<- JR.callStatic "FileWrapperUtil" "wrapFiles_1" #[(<- JR.call l_fromLocationFile "listFiles_0" #[])])
                    if true then
                        let mut l_index : JV := (JR.asI (JV.int 0))
                        repeat
                            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_fileArray))) then break
                            let mut l_file : JV := (<- JR.aget l_fileArray l_index)
                            if JR.truth (<- JR.call l_file "isFile_0" #[]) then
                                let mut l_aFile : JV := (<- JR.callStatic "AbFile" "createAbFileWithChild_2" #[l_toLocationFile, (<- JR.call l_file "getName_0" #[])])
                                let _ := (<- JR.call this "copyFile_2" #[l_file, l_aFile])
                                pure ()
                            else
                                if JR.truth (<- JR.call l_file "isDirectory_0" #[]) then
                                    let _ := (<- JR.call this "copyDirectory_2" #[l_file, l_toLocationFile])
                                    pure ()
                                else
                                    throw (<- JR.new "Exception" #[(JV.str "File Copy Error")])
                            l_index := (JR.inc l_index)
                            pure ()
                        pure ()
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Copied subdirectories"), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), l_COPY])
                        pure ()
                    pure ()
                else
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Copyinhg directory"), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), l_COPY])
                        pure ()
                    let _ := (<- JR.call this "copyDirectory_2" #[l_fromLocationFile, l_toLocationFile])
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILE")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Copied directory"), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), l_COPY])
                        pure ()
                    pure ()
                pure ()
        return (JV.bool true)
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.getField this "logConfigTypeFactory") "FILEERROR")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Error Copying fromAbPath: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_fromAbPath "toString_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_to "toString_0" #[])])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callStatic "FileUtil" "getInstance_0" #[]), l_COPY, l_e])
                pure ()
            throw l_e
        else
            throw jex7
    pure JV.null


def m_shouldSkip_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_skipFiles : JV := (JR.arg jargs 1)
    let mut l_size : JV := (JR.asI (<- JR.alen l_skipFiles))
    let mut l_skipFile : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_skipFile := (<- JR.aget l_skipFiles l_index)
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_file "getPath_0" #[]) "compareTo_1" #[l_skipFile]) (JV.int 0)) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def m_write_2_String_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filePath : JV := (JR.arg jargs 0)
    let mut l_string : JV := (JR.arg jargs 1)
    let mut l_dataOutputStream : JV := JV.null
    try
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "WRITE_LABEL")]) "append_1" #[l_filePath]) "append_1" #[(<- JR.getField this "DATA_LABEL")]) "append_1" #[l_string]) "toString_0" #[]), this, (<- JR.getField this "WRITE_METHOD")])
        let mut l_fileInputStreamFactory : JV := (<- JR.callStatic "FileStreamFactory" "getInstance_0" #[])
        let mut l_fileOutputStream : JV := (<- JR.call l_fileInputStreamFactory "getFileOutputStreamInstance_2" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_filePath])
        l_dataOutputStream := (<- JR.new "AbDataOutputStream" #[l_fileOutputStream])
        let _ := (<- JR.call l_dataOutputStream "write_3" #[(<- JR.call l_string "getBytes_0" #[]), (JV.int 0), (<- JR.call l_string "length_0" #[])])
        let _ := (<- JR.call l_dataOutputStream "flush_0" #[])
        pure ()
    finally
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_dataOutputStream])
        pure ()
    pure JV.null


def m_loadFileAsList_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_max : JV := (JR.asI (JR.arg jargs 1))
    let mut l_byteArray1 : JV := (JR.arg jargs 2)
    return (<- JR.call (<- JR.callStatic "FileUtil2" "getInstance_0" #[]) "loadFileAsList_3" #[l_file, l_max, l_byteArray1])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FileUtil",
    javaName := "org.allbinary.logic.io.file.FileUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("directory", JV.null), ("logConfigTypeFactory", JV.null), ("commonStrings", JV.null), ("streamUtil", JV.null), ("WRITE_LABEL", JV.null), ("DATA_LABEL", JV.null), ("WRITE_METHOD", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("write_2", #["InputStream", "AbFile"], false, m_write_2_InputStream_AbFile), 
        ("write_2", #["InputStream", "AbDataOutputStream"], false, m_write_2_InputStream_AbDataOutputStream), 
        ("write_3", #["InputStream", "AbDataOutputStream", "byteArr"], false, m_write_3), 
        ("copy_2", #["AbFileInputStream", "AbDataOutputStream"], false, m_copy_2_AbFileInputStream_AbDataOutputStream), 
        ("fixPath_4", #["AbFile", "AbPath", "AbPath", "String"], false, m_fixPath_4), 
        ("copyToCloud_4", #["AbFile", "AbPath", "AbPath", "String"], false, m_copyToCloud_4_AbFile_AbPath_AbPath_String), 
        ("copyToCloud_6", #["AbFile", "AbPath", "AbPath", "String", "boolean", "boolean"], false, m_copyToCloud_6), 
        ("copyToCloud_2", #["AbFile", "AbFile"], false, m_copyToCloud_2), 
        ("copyToCloud_4", #["AbFile", "AbFile", "boolean", "boolean"], false, m_copyToCloud_4_AbFile_AbFile_boolean_boolean), 
        ("copyPrepare_4", #["AbFile", "AbFile", "boolean", "boolean"], false, m_copyPrepare_4), 
        ("copyFile_2", #["AbFile", "AbFile"], false, m_copyFile_2), 
        ("copyFile_4", #["AbFile", "AbFile", "boolean", "boolean"], false, m_copyFile_4), 
        ("getNewDirectory_1", #["AbFile"], true, m_getNewDirectory_1), 
        ("copyDirectoryPortion_6", #["AbPath", "AbPath", "boolean", "boolean", "int", "int"], false, m_copyDirectoryPortion_6), 
        ("copyDirectory_2", #["AbFile", "AbFile"], false, m_copyDirectory_2), 
        ("copy_2", #["AbPath", "AbPath"], false, m_copy_2_AbPath_AbPath), 
        ("shouldSkip_2", #["AbFile", "StringArr"], false, m_shouldSkip_2), 
        ("write_2", #["String", "String"], false, m_write_2_String_String), 
        ("loadFileAsList_3", #["AbFile", "int", "byteArr"], false, m_loadFileAsList_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileUtil


