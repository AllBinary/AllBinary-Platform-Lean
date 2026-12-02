-- Generated Code Do Not Modify
-- package org.allbinary.logic.io
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SmallInsert

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_atBeginning_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_text : JV := (JR.arg jargs 0)
    try
        let mut l_idFile : JV := (<- JR.new "FileOutputStream" #[(<- JR.getField this "fileName")])
        let mut l_idOutData : JV := (<- JR.new "DataOutputStream" #[l_idFile])
        let _ := (<- JR.call l_idOutData "writeBytes_1" #[(<- JR.concat l_text (<- JR.getField this "string"))])
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "IDLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "insertAtBeginning"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_after_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_text : JV := (JR.arg jargs 0)
    let mut l_after : JV := (JR.arg jargs 1)
    try
        let mut l_index : JV := (JR.asI (<- JR.call (<- JR.getField this "string") "indexOf_1" #[l_after]))
        if JR.truth (<- JR.lt l_index (JV.int 0)) then
            let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "No such start: ") l_after) (JV.str " in: ")) (<- JR.getField this "string"))])
            return (JV.bool false)
        l_index := (JR.asI (<- JR.add l_index (<- JR.call l_after "length_0" #[])))
        let mut l_start : JV := (<- JR.call (<- JR.getField this "string") "substring_2" #[(JV.int 0), l_index])
        let mut l_end : JV := (<- JR.call (<- JR.getField this "string") "substring_2" #[(<- JR.add l_index (JV.int 1)), (<- JR.call (<- JR.getField this "string") "length_0" #[])])
        let mut l_idFile : JV := (<- JR.new "FileOutputStream" #[(<- JR.getField this "fileName")])
        let mut l_idOutData : JV := (<- JR.new "DataOutputStream" #[l_idFile])
        let _ := (<- JR.call l_idOutData "writeBytes_1" #[(<- JR.concat (<- JR.concat l_start l_text) l_end)])
        let _ := (<- JR.call l_idOutData "close_0" #[])
        let _ := (<- JR.call l_idFile "close_0" #[])
        return (JV.bool true)
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "IDLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "after"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_atEnd_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_text : JV := (JR.arg jargs 0)
    try
        let mut l_idFile : JV := (<- JR.new "FileOutputStream" #[(<- JR.getField this "fileName")])
        let mut l_idOutData : JV := (<- JR.new "DataOutputStream" #[l_idFile])
        let _ := (<- JR.call l_idOutData "writeBytes_1" #[(<- JR.concat (<- JR.getField this "string") l_text)])
        return (JV.bool true)
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "IDLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "insertAtEnd"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex2
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileName : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "fileName" l_fileName
    JR.setField this "string" (<- JR.call (<- JR.callStatic "AbFileSystem" "getInstance_0" #[]) "readAsString_1" #[l_fileName])
    pure this

initialize JR.registerClass {
    name := "SmallInsert",
    javaName := "org.allbinary.logic.io.SmallInsert",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("fileName", JV.null), ("string", JV.null)],
    statics := #[],
    methods := #[
        ("atBeginning_1", #["String"], false, m_atBeginning_1), 
        ("after_2", #["String", "String"], false, m_after_2), 
        ("atEnd_1", #["String"], false, m_atEnd_1), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SmallInsert


