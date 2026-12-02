-- Generated Code Do Not Modify
-- package org.allbinary.logic.java.help
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_JavaHelpUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "point" (<- JR.new "Point" #[(JV.int 0), (JV.int 0)])
    JR.setField this "dimension" (<- JR.new "Dimension" #[(JV.int 640), (JV.int 480)])
    JR.setField this "contextSensitiveHelpActionEvent" (<- JR.new "ActionEvent" #[(<- JR.new "JLabel" #[]), (<- JR.getStatic "ActionEvent" "ACTION_FIRST"), JV.null])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "JavaHelpUtil" "instance" (<- JR.new "JavaHelpUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "JavaHelpUtil" "instance")


def m_getHelpSet_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filePath : JV := (JR.arg jargs 0)
    try
        let mut l_helpSetURI : JV := (<- JR.call (<- JR.new "File" #[l_filePath]) "toURI_0" #[])
        let mut l_helpSetURL : JV := (<- JR.call l_helpSetURI "toURL_0" #[])
        return (<- JR.call this "getHelpSet_1" #[l_helpSetURL])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), (<- JR.callStatic "JavaHelpUtil" "getInstance_0" #[]), (JV.str "set"), l_e])
            return JV.null
        else
            throw jex0
    pure JV.null


def m_getHelpSet_1_URL (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_url : JV := (JR.arg jargs 0)
    try
        return (<- JR.new "HelpSet" #[JV.null, l_url])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), (<- JR.callStatic "JavaHelpUtil" "getInstance_0" #[]), (JV.str "set"), l_e])
            return JV.null
        else
            throw jex1
    pure JV.null


def m_show_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_helpSet : JV := (JR.arg jargs 0)
    try
        let mut l_helpBroker : JV := (<- JR.call l_helpSet "createHelpBroker_0" #[])
        let _ := (<- JR.call l_helpBroker "setLocation_1" #[(<- JR.getField this "point")])
        let _ := (<- JR.call l_helpBroker "setSize_1" #[(<- JR.getField this "dimension")])
        let _ := (<- JR.call (<- JR.new "CSH_DisplayHelpFromSource" #[l_helpBroker]) "actionPerformed_1" #[(<- JR.getField this "contextSensitiveHelpActionEvent")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "CSH Action"), (<- JR.callStatic "JavaHelpUtil" "getInstance_0" #[]), (JV.str "show")])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), (<- JR.callStatic "JavaHelpUtil" "getInstance_0" #[]), (JV.str "show"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    try
        let mut l_javaHelpUtil : JV := (<- JR.callStatic "JavaHelpUtil" "getInstance_0" #[])
        let _ := (<- JR.call l_javaHelpUtil "show_1" #[(<- JR.call l_javaHelpUtil "getHelpSet_1" #[(JV.str "G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs")])])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            pure ()
        else
            throw jex3
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "JavaHelpUtil",
    javaName := "org.allbinary.logic.java.help.JavaHelpUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("point", JV.null), ("dimension", JV.null), ("contextSensitiveHelpActionEvent", JV.null), ("commonStrings", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getHelpSet_1", #["String"], false, m_getHelpSet_1_String), 
        ("getHelpSet_1", #["URL"], false, m_getHelpSet_1_URL), 
        ("show_1", #["HelpSet"], false, m_show_1), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_JavaHelpUtil


