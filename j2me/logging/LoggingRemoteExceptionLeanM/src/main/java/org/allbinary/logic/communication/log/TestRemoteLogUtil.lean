-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.log
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TestRemoteLogUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    let _ := (<- JR.new "TestRemoteLogUtil" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.callStatic "Globals" "getInstance_0" #[]) "init_2" #[(<- JR.call (<- JR.callInherited this "TestRemoteLogUtil" "getClass_0" #[]) "getClassLoader_0" #[]), (<- JR.getStatic "TestRemoteLogUtil" "PATH")])
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), (JV.str "Test"), (JV.str "TestClass"), (<- JR.new "Exception" #[(JV.str "Pretend Exception")])])
    pure this

initialize JR.registerClass {
    name := "TestRemoteLogUtil",
    javaName := "org.allbinary.logic.communication.log.TestRemoteLogUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("PATH", (JV.str "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"))],
    methods := #[
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TestRemoteLogUtil


