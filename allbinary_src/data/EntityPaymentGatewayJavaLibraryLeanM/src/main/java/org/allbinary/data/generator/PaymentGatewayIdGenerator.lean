-- Generated Code Do Not Modify
-- package org.allbinary.data.generator
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentGatewayIdGenerator

def jfields (this : JV) : JM JV := do
    JR.setField this "IDFILE" (JV.str "paymentgatewayId")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "UniqueIdGenerator" this #[]
    let _ <- jfields this
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "INIT_PATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "IDFILE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "UniqueIdGenerator" "EXT")])
    let _ := (<- JR.callSuper "UniqueIdGenerator" this "setFile_2" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getField this "IDFILE")])
    pure this

initialize JR.registerClass {
    name := "PaymentGatewayIdGenerator",
    javaName := "org.allbinary.data.generator.PaymentGatewayIdGenerator",
    super := "UniqueIdGenerator",
    interfaces := #[],
    isInterface := false,
    fields := #[("IDFILE", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentGatewayIdGenerator


