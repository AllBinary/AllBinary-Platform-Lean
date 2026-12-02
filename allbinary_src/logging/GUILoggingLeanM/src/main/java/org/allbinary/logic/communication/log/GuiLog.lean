-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.log
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GuiLog

def jfields (this : JV) : JM JV := do
    JR.setField this "logFormatUtil" (<- JR.callStatic "LogFormatUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GuiLog" "instance" (<- JR.new "GuiLog" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GuiLog" "instance")


def m_showDialog_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_msg : JV := (JR.arg jargs 0)
    let mut l_error : JV := (<- JR.new "JDialog" #[])
    let mut l_size : JV := (JR.asI (<- JR.mul (<- JR.call l_msg "length_0" #[]) (JV.int 9)))
    let mut l_x : JV := (JR.asI l_size)
    if JR.truth (<- JR.gt l_x (JV.int 550)) then
        l_x := (JR.asI (JV.int 550))
        pure ()
    let _ := (<- JR.call (<- JR.call l_error "getContentPane_0" #[]) "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 1)])])
    if JR.truth (<- JR.gt l_size (JV.int 255)) then
        let mut l_y : JV := (JR.asI (JV.int 550))
        let _ := (<- JR.call l_error "setSize_2" #[l_x, l_y])
        let _ := (<- JR.call (<- JR.call l_error "getContentPane_0" #[]) "add_1" #[(<- JR.new "JScrollPane" #[(<- JR.new "JTextArea" #[l_msg])])])
        pure ()
    else
        if JR.truth (<- JR.gt l_size (JV.int 0)) then
            let mut l_y : JV := (JR.asI (JV.int 50))
            let _ := (<- JR.call l_error "setSize_2" #[l_x, l_y])
            let _ := (<- JR.call (<- JR.call l_error "getContentPane_0" #[]) "add_1" #[(<- JR.new "JScrollPane" #[(<- JR.new "JLabel" #[l_msg])])])
            pure ()
    let _ := (<- JR.call l_error "show_0" #[])
    pure JV.null


def m_put_3_String_Any_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_specialMessage : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    let mut l_functionName : JV := (JR.arg jargs 2)
    return (<- JR.call this "put_4" #[l_specialMessage, l_anyType, l_functionName, JV.null])


def m_put_4_String_Any_String_Exception (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_specialMessage : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    let mut l_functionName : JV := (JR.arg jargs 2)
    let mut l_exception : JV := (JR.arg jargs 3)
    try
        let mut l_data : JV := (<- JR.call (<- JR.getField this "logFormatUtil") "get_4" #[l_specialMessage, (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getName_0" #[]), l_functionName, l_exception])
        let _ := (<- JR.call this "showDialog_1" #[l_data])
        let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[l_data])
        return l_data
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "put"), l_e])
            return (JV.str "Logging Error")
        else
            throw jex0
    pure JV.null


def m_put_3_String_String_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_specialMessage : JV := (JR.arg jargs 0)
    let mut l_className : JV := (JR.arg jargs 1)
    let mut l_functionName : JV := (JR.arg jargs 2)
    return (<- JR.call this "put_4" #[l_specialMessage, l_className, l_functionName, JV.null])


def m_put_4_String_String_String_Exception (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_specialMessage : JV := (JR.arg jargs 0)
    let mut l_className : JV := (JR.arg jargs 1)
    let mut l_functionName : JV := (JR.arg jargs 2)
    let mut l_exception : JV := (JR.arg jargs 3)
    try
        let mut l_data : JV := (<- JR.call (<- JR.getField this "logFormatUtil") "get_4" #[l_specialMessage, l_className, l_functionName, l_exception])
        let _ := (<- JR.call this "showDialog_1" #[l_data])
        let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[l_data])
        return l_data
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "put"), l_e])
            return (JV.str "Logging Error")
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GuiLog",
    javaName := "org.allbinary.logic.communication.log.GuiLog",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logFormatUtil", JV.null), ("commonStrings", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("showDialog_1", #["String"], false, m_showDialog_1), 
        ("put_3", #["String", "Any", "String"], false, m_put_3_String_Any_String), 
        ("put_4", #["String", "Any", "String", "Exception"], false, m_put_4_String_Any_String_Exception), 
        ("put_3", #["String", "String", "String"], false, m_put_3_String_String_String), 
        ("put_4", #["String", "String", "String", "Exception"], false, m_put_4_String_String_String_Exception), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GuiLog


