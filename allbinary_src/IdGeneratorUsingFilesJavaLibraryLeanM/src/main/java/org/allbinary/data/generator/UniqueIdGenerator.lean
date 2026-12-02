-- Generated Code Do Not Modify
-- package org.allbinary.data.generator
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UniqueIdGenerator

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "id" (JR.asJ (JV.long 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initialize_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    try
        let _ := (<- JR.call (<- JR.getField this "newFile") "createNewFile_0" #[])
        let mut l_idData : JV := (<- JR.call (<- JR.callStatic "DataOutputStreamFactory" "getInstance_0" #[]) "getInstanceForAbFile_1" #[(<- JR.getField this "newFile")])
        let _ := (<- JR.call l_idData "writeLong_1" #[l_value])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "IDLOGGING")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "initialize"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_setFile_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filePathName : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    JR.setField this "newFile" (<- JR.callStatic "AbFile" "createAbFile_1" #[l_filePathName])
    pure JV.null


def m_getNext_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_idData : JV := JV.null
    let mut l_idOutData : JV := JV.null
    try
        let mut l_idFile : JV := (<- JR.callStatic "AbFileInputStream" "createFromAbFile_1" #[(<- JR.getField this "newFile")])
        l_idData := (<- JR.new "AbDataInputStream" #[l_idFile])
        JR.setField this "id" (JR.asJ (<- JR.call l_idData "readLong_0" #[]))
        let mut l_idOutFile : JV := (<- JR.callStatic "AbFileOutputStream" "createFromAbFile_1" #[(<- JR.getField this "newFile")])
        l_idOutData := (<- JR.new "AbDataOutputStream" #[l_idOutFile])
        let _ := (<- JR.call l_idOutData "writeLong_1" #[(<- JR.add (<- JR.getField this "id") (JV.long 1))])
        let mut l_idLong : JV := (<- JR.new "Long" #[(<- JR.getField this "id")])
        return (<- JR.call l_idLong "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "IDLOGGING")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "getNext"), l_e])
                pure ()
            return (JV.str "Error")
        else
            throw jex1
    finally
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_idData])
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_idOutData])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UniqueIdGenerator",
    javaName := "org.allbinary.data.generator.UniqueIdGenerator",
    super := "Object",
    interfaces := #["IdGeneratorInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("newFile", JV.null), ("id", (JV.long 0))],
    statics := #[("EXT", (JV.str ".unq"))],
    methods := #[
        ("initialize_1", #["int"], false, m_initialize_1), 
        ("setFile_2", #["String", "String"], false, m_setFile_2), 
        ("getNext_0", #[], false, m_getNext_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UniqueIdGenerator


