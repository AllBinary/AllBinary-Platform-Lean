-- Generated Code Do Not Modify
-- package org.allbinary.logic.io
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SmallDelete

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_deleteAtStart_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_start : JV := (JR.arg jargs 0)
    let mut l_end : JV := (JR.arg jargs 1)
    try
        let mut l_beginIndex : JV := (JR.asI (JV.int 0))
        let mut l_endIndex : JV := (JR.asI (JV.int 0))
        l_beginIndex := (JR.asI (<- JR.call (<- JR.getField this "string") "indexOf_1" #[l_start]))
        l_endIndex := (JR.asI (<- JR.call (<- JR.getField this "string") "indexOf_1" #[l_end]))
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt l_endIndex l_beginIndex) (do pure (<- JR.ge l_beginIndex (JV.int 0)))) (do pure (<- JR.ge l_endIndex (JV.int 0)))) (do pure (<- JR.lt l_beginIndex (JV.int 10)))) (do pure (<- JR.lt l_endIndex (JV.int 525)))) then
            let mut l_text : JV := (<- JR.call (<- JR.getField this "string") "substring_2" #[l_endIndex, (<- JR.call (<- JR.getField this "string") "length_0" #[])])
            let mut l_idFile : JV := (<- JR.new "FileOutputStream" #[(<- JR.getField this "fileName")])
            let mut l_idOutData : JV := (<- JR.new "DataOutputStream" #[l_idFile])
            let _ := (<- JR.call l_idOutData "writeBytes_1" #[l_text])
            return (JV.bool true)
        return (JV.bool false)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "IDLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "deleteAtStart"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_deleteBetween_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_start : JV := (JR.arg jargs 0)
    let mut l_end : JV := (JR.arg jargs 1)
    let mut l_newText : JV := (JR.arg jargs 2)
    try
        let mut l_beginIndex : JV := (JR.asI (JV.int 0))
        let mut l_endIndex : JV := (JR.asI (JV.int 0))
        l_beginIndex := (JR.asI (<- JR.call (<- JR.getField this "string") "indexOf_1" #[l_start]))
        l_endIndex := (JR.asI (<- JR.call (<- JR.getField this "string") "indexOf_1" #[l_end]))
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt l_endIndex l_beginIndex) (do pure (<- JR.ge l_beginIndex (JV.int 0)))) (do pure (<- JR.ge l_endIndex (JV.int 0)))) (do pure (<- JR.lt l_beginIndex (JV.int 50)))) (do pure (<- JR.lt l_endIndex (JV.int 425)))) then
            let mut l_newStart : JV := (<- JR.call (<- JR.getField this "string") "substring_2" #[(JV.int 0), l_beginIndex])
            let mut l_text : JV := (<- JR.call (<- JR.getField this "string") "substring_2" #[(<- JR.add l_endIndex (<- JR.call l_end "length_0" #[])), (<- JR.call (<- JR.getField this "string") "length_0" #[])])
            let mut l_idFile : JV := (<- JR.new "FileOutputStream" #[(<- JR.getField this "fileName")])
            let mut l_idOutData : JV := (<- JR.new "DataOutputStream" #[l_idFile])
            let _ := (<- JR.call l_idOutData "writeBytes_1" #[(<- JR.concat (<- JR.concat l_newStart l_newText) l_text)])
            return (JV.bool true)
        return (JV.bool false)
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "IDLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "deleteAtStart"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileName : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "fileName" l_fileName
    JR.setField this "string" (<- JR.call (<- JR.callStatic "AbFileSystem" "getInstance_0" #[]) "readAsString_1" #[l_fileName])
    pure this

initialize JR.registerClass {
    name := "SmallDelete",
    javaName := "org.allbinary.logic.io.SmallDelete",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("fileName", JV.null), ("string", JV.null)],
    statics := #[],
    methods := #[
        ("deleteAtStart_2", #["String", "String"], false, m_deleteAtStart_2), 
        ("deleteBetween_3", #["String", "String", "String"], false, m_deleteBetween_3), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SmallDelete


