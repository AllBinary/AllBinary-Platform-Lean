-- Generated Code Do Not Modify
-- package org.allbinary.business.installer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DeleteCloud

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_delete_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_prePath : JV := (JR.arg jargs 0)
    let mut l_current : JV := (JR.asI (JR.arg jargs 1))
    let mut l_total : JV := (JR.asI (JR.arg jargs 2))
    try
        if JR.truth (<- JR.call (<- JR.callStatic "AbIOSystem" "getInstance_0" #[]) "isType_1" #[(JV.str "com.vobject.appengine.java.io")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_prePath])
            let mut l_path : JV := (<- JR.new "AbPath" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
            let mut l_file : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[l_path])
            let mut l_fileBasicArrayList : JV := (<- JR.call (<- JR.callStatic "Directory" "getInstance_0" #[]) "search_2" #[l_file, (JV.bool true)])
            let mut l_size : JV := (JR.asI (<- JR.call l_fileBasicArrayList "size_0" #[]))
            let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Searched: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_path "toFileSystemString_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " BasicArrayList: ")])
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
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "initialize()")])
            let mut l_nextFile : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI l_start)
                repeat
                    if !(JR.truth (<- JR.lt l_index l_end)) then break
                    l_nextFile := (<- JR.call l_fileBasicArrayList "get_1" #[l_index])
                    try
                        if JR.truth (<- JR.lt (<- JR.call (<- JR.call l_nextFile "getPath_0" #[]) "indexOf_1" #[(<- JR.getField (<- JR.callStatic "FileUploadData" "getInstance_0" #[]) "FILE")]) (JV.int 0)) then
                            let _ := (<- JR.call l_nextFile "delete_0" #[])
                            pure ()
                        pure ()
                    catch jex1 =>
                        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
                            let mut l_e : JV := jex1
                            pure ()
                        else
                            throw jex1
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Deleted Files From Cloud"), this, (JV.str "initialize()")])
            pure ()
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Unable to copy installer files into cloud"), this, (JV.str "initialize()"), l_e])
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DeleteCloud",
    javaName := "org.allbinary.business.installer.DeleteCloud",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("delete_3", #["String", "int", "int"], false, m_delete_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DeleteCloud


