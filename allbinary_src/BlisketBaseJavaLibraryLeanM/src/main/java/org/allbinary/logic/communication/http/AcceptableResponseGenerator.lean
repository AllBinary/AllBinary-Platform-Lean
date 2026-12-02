-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AcceptableResponseGenerator

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AcceptableResponseGenerator" "instance" (<- JR.new "AcceptableResponseGenerator" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AcceptableResponseGenerator" "instance")


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_httpServletRequest : JV := (JR.arg jargs 0)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    try
        let mut l_acceptableResponseUtil : JV := (<- JR.callStatic "AcceptableResponseUtil" "getInstance_0" #[])
        let mut l_acceptable : JV := (<- JR.call l_httpServletRequest "getHeader_1" #[(JV.str "accept")])
        let mut l_result : JV := (<- JR.call l_acceptableResponseUtil "getTagName_1" #[(JV.int 0)])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTP")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Request Type: ") l_acceptable), this, (<- JR.getField l_commonStrings "GET")])
            pure ()
        if JR.truth (<- JR.ne l_acceptable JV.null) then
            let mut l_size : JV := (JR.asI (<- JR.call l_acceptableResponseUtil "size_0" #[]))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    if JR.truth (<- JR.eq (<- JR.call l_acceptable "compareTo_1" #[(<- JR.call l_acceptableResponseUtil "get_1" #[l_index])]) (JV.int 0)) then
                        l_result := (<- JR.call l_acceptableResponseUtil "getTagName_1" #[l_index])
                        pure ()
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTP")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Response Type: ") l_result), this, (<- JR.getField l_commonStrings "GET")])
            pure ()
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "GET"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AcceptableResponseGenerator",
    javaName := "org.allbinary.logic.communication.http.AcceptableResponseGenerator",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("get_1", #["HttpServletRequest"], false, m_get_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AcceptableResponseGenerator


