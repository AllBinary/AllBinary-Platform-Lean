-- Generated Code Do Not Modify
-- package org.allbinary.logic.io
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LineReader

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "index" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_hasNext_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_nextIndex : JV := (JR.asI (<- JR.call (<- JR.getField this "string") "indexOf_2" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE"), (<- JR.getField this "index")]))
        if JR.truth (<- JR.eq l_nextIndex (JV.int (-1))) then
            return (JV.bool false)
        return (JV.bool true)
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "hasNext"), l_e])
            if true then
                pure ()
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_next_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_nextIndex : JV := (JR.asI (<- JR.call (<- JR.getField this "string") "indexOf_2" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE"), (<- JR.getField this "index")]))
        if JR.truth (<- JR.eq l_nextIndex (JV.int (-1))) then
            throw (<- JR.new "Exception" #[(JV.str "next() should have been called first")])
        let mut l_temp : JV := (<- JR.call (<- JR.getField this "string") "substring_2" #[(<- JR.getField this "index"), l_nextIndex])
        JR.setField this "index" (JR.asI (<- JR.add l_nextIndex (JV.int 1)))
        return l_temp
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "next"), l_e])
            if true then
                pure ()
            throw l_e
        else
            throw jex2
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileName : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    try
        let mut l_bytes : JV := (<- JR.newArray "B" 1 #[(JV.int 100000)])
        JR.setField this "fileName" l_fileName
        JR.setField this "idFile" (<- JR.new "AbFileInputStream" #[l_fileName])
        let _ := (<- JR.call (<- JR.getField this "idFile") "read_1" #[l_bytes])
        JR.setField this "string" (<- JR.new "String" #[l_bytes])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (JV.str "File: ") l_fileName), this, (JV.str "LineReader"), l_e])
            if true then
                pure ()
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "LineReader",
    javaName := "org.allbinary.logic.io.LineReader",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("fileName", JV.null), ("string", JV.null), ("index", (JV.int 0)), ("idFile", JV.null), ("idData", JV.null)],
    statics := #[],
    methods := #[
        ("hasNext_0", #[], false, m_hasNext_0), 
        ("next_0", #[], false, m_next_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LineReader


