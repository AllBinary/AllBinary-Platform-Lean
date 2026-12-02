-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file.zip
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ZipFileUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ZipFileUtil" "instance" (<- JR.new "ZipFileUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ZipFileUtil" "instance")


def m_create_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_outFilename : JV := (JR.arg jargs 0)
    let mut l_fileBasicArrayList : JV := (JR.arg jargs 1)
    try
        let mut l_zipFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[l_outFilename])
        if JR.truth (<- JR.call l_zipFile "exists_0" #[]) then
            let _ := (<- JR.call l_zipFile "delete_0" #[])
            pure ()
        let _ := (<- JR.call l_zipFile "createNewFile_0" #[])
        let mut l_outputStream : JV := (<- JR.new "ZipOutputStream" #[(<- JR.callStatic "AbFileOutputStream" "createFromAbFile_1" #[l_zipFile])])
        let mut l_streamUtil : JV := (<- JR.callStatic "StreamUtil" "getInstance_0" #[])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let mut l_byteArray : JV := (<- JR.newArray "B" 1 #[(JV.int 16384)])
        let mut l_fileInputStream : JV := JV.null
        let mut l_size : JV := (JR.asI (<- JR.call l_fileBasicArrayList "size_0" #[]))
        let mut l_current : JV := (JR.asI (JV.int 0))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_size)) then break
                let mut l_file : JV := (<- JR.call l_fileBasicArrayList "get_1" #[l_i])
                if JR.truth (<- JR.call l_file "isDirectory_0" #[]) then
                    pure ()
                else
                    if JR.truth (<- JR.call l_file "isFile_0" #[]) then
                        let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                        let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_current])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Creating Zip File Entry: ")])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_file "getPath_0" #[])])
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "create()")])
                        try
                            l_fileInputStream := (<- JR.callStatic "AbFileInputStream" "createFromAbFile_1" #[l_file])
                            let _ := (<- JR.call l_outputStream "putNextEntry_1" #[(<- JR.new "ZipEntry" #[(<- JR.call l_file "getPath_0" #[])])])
                            let _ := (<- JR.call l_streamUtil "get_3" #[l_fileInputStream, l_outputStream, l_byteArray])
                            let _ := (<- JR.call l_outputStream "closeEntry_0" #[])
                            let _ := (<- JR.call l_streamUtil "close_1" #[l_fileInputStream])
                            pure ()
                        catch jex1 =>
                            if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
                                let mut l_e : JV := jex1
                                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Skipping File (Probably Local): ") (<- JR.call l_file "getPath_0" #[])), this, (JV.str "create()")])
                                pure ()
                            else
                                throw jex1
                        pure ()
                l_current := (JR.inc l_current)
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        let _ := (<- JR.call l_streamUtil "close_1" #[l_outputStream])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "create"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_unzip_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let mut l_zipFile : JV := (JR.arg jargs 1)
    let mut l_fileName : JV := (JR.arg jargs 2)
    let mut l_buffer : JV := (<- JR.newArray "B" 1 #[(JV.int 16384)])
    let mut l_inputStream : JV := JV.null
    try
        l_inputStream := (<- JR.new "ZipInputStream" #[(<- JR.callStatic "AbFileInputStream" "createFromAbFile_1" #[l_zipFile])])
        let mut l_zipEntry : JV := JV.null
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let mut l_fileUtil : JV := (<- JR.callStatic "FileUtil" "getInstance_0" #[])
        repeat
            l_zipEntry := (<- JR.call l_inputStream "getNextEntry_0" #[])
            
            if !(JR.truth (<- JR.ne (l_zipEntry) JV.null)) then break
            let mut l_entryName : JV := (<- JR.call l_zipEntry "getName_0" #[])
            if JR.truth (<- JR.call l_zipEntry "isDirectory_0" #[]) then
                pure ()
            else
                let mut l_entryFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.concat l_path l_entryName)])
                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "ZipEntry Name: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_entryName])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " isFile: ")])
                let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call l_entryFile "isFile_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " isDirectory: ")])
                let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call l_entryFile "isDirectory_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " getParent: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_entryFile "getParent_0" #[])])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "unzip")])
                let mut l_dataOutputStream : JV := (<- JR.call (<- JR.callStatic "DataOutputStreamFactory" "getInstance_0" #[]) "getInstanceForAbFile_1" #[l_entryFile])
                let _ := (<- JR.call l_fileUtil "write_3" #[l_inputStream, l_dataOutputStream, l_buffer])
                pure ()
            let _ := (<- JR.call l_inputStream "closeEntry_0" #[])
            pure ()
        pure ()
    finally
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_inputStream])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ZipFileUtil",
    javaName := "org.allbinary.logic.io.file.zip.ZipFileUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("create_2", #["String", "BasicArrayList"], false, m_create_2), 
        ("unzip_3", #["String", "AbFile", "String"], false, m_unzip_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ZipFileUtil


