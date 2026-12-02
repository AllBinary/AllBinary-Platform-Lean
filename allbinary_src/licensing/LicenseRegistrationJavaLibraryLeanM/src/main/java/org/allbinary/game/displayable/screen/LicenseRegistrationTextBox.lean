-- Generated Code Do Not Modify
-- package org.allbinary.game.displayable.screen
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LicenseRegistrationTextBox

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_LicenseRegistrationTextBox" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "pleaseWaitPaintable" (<- JR.new "SimpleTextPaintable" #[(<- JR.getField (<- JR.getInherited this "LicenseRegistrationTextBox" "commonStrings") "PLEASE_WAIT"), (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "WHITE")])
    JR.setField this "paintable" (<- JR.callStatic "NullPaintable" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LicenseRegistrationTextBox" "DISPLAY_COMMAND" (<- JR.new "Command" #[(JV.str "Register"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getStatic "Command" "SCREEN"), (JV.int 3)])
    JR.setStatic "LicenseRegistrationTextBox" "SUBMIT_COMMAND" (<- JR.new "Command" #[(JV.str "Submit"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getStatic "Command" "SCREEN"), (JV.int 3)])
    pure JV.null


def m_initCommands_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cmdListener : JV := (JR.arg jargs 0)
    let _ := (<- JR.callInherited this "LicenseRegistrationTextBox" "removeAllCommands_0" #[])
    let _ := (<- JR.callInherited this "LicenseRegistrationTextBox" "addCommand_1" #[(<- JR.getField (<- JR.callStatic "GameCommandsFactory" "getInstance_0" #[]) "CLOSE_AND_SHOW_GAME_CANVAS")])
    let _ := (<- JR.callInherited this "LicenseRegistrationTextBox" "addCommand_1" #[(<- JR.getField (<- JR.callStatic "GameCommandsFactory" "getInstance_0" #[]) "TOGGLE_KEYBOARD")])
    let _ := (<- JR.callInherited this "LicenseRegistrationTextBox" "addCommand_1" #[(<- JR.getStatic "LicenseRegistrationTextBox" "SUBMIT_COMMAND")])
    let _ := (<- JR.callInherited this "LicenseRegistrationTextBox" "setCommandListener_1" #[l_cmdListener])
    pure JV.null


def m_open_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_virtualKeyboardEventHandler : JV := (<- JR.callStatic "VirtualKeyboardEventHandler" "getInstance_0" #[])
        let _ := (<- JR.call l_virtualKeyboardEventHandler "fireEvent_1" #[(<- JR.getField l_virtualKeyboardEventHandler "SHOW_EVENT")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_LicenseRegistrationTextBox") "put_4" #[(<- JR.getField (<- JR.getInherited this "LicenseRegistrationTextBox" "commonStrings") "EXCEPTION"), this, (JV.str "open"), l_e])
            pure ()
        else
            throw jex0
    let _ := (<- JR.callSuper "CustomTextBox" this "open_0" #[])
    JR.setField this "paintable" (<- JR.callStatic "NullPaintable" "getInstance_0" #[])
    let _ := (<- JR.callInherited this "LicenseRegistrationTextBox" "repaint_0" #[])
    pure JV.null


def m_close_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_virtualKeyboardEventHandler : JV := (<- JR.callStatic "VirtualKeyboardEventHandler" "getInstance_0" #[])
        let _ := (<- JR.call l_virtualKeyboardEventHandler "fireEvent_1" #[(<- JR.getField l_virtualKeyboardEventHandler "HIDE_EVENT")])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil_LicenseRegistrationTextBox") "put_4" #[(<- JR.getField (<- JR.getInherited this "LicenseRegistrationTextBox" "commonStrings") "EXCEPTION"), this, (JV.str "open"), l_e])
            pure ()
        else
            throw jex1
    JR.setField this "paintable" (<- JR.getField this "pleaseWaitPaintable")
    let _ := (<- JR.callInherited this "LicenseRegistrationTextBox" "repaint_0" #[])
    let _ := (<- JR.callSuper "CustomTextBox" this "close_0" #[])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "CustomTextBox" this "paint_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.getField this "paintable") "paint_1" #[l_graphics])
    pure JV.null


def m_submit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commandListener : JV := (<- JR.callInherited this "LicenseRegistrationTextBox" "getCustomCommandListener_0" #[])
    let _ := (<- JR.call l_commandListener "commandAction_2" #[(<- JR.getStatic "LicenseRegistrationTextBox" "SUBMIT_COMMAND"), this])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cmdListener : JV := (JR.arg jargs 0)
    let mut l_backgrounBasicColor : JV := (JR.arg jargs 1)
    let mut l_foregroundBasicColor : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "CustomTextBox" this #[l_cmdListener, (JV.str "Enter Registration Code:"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (JV.int 60), (<- JR.getStatic "TextField" "ANY"), (<- JR.callStatic "Font" "getDefaultFont_0" #[]), l_backgrounBasicColor, l_foregroundBasicColor]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LicenseRegistrationTextBox",
    javaName := "org.allbinary.game.displayable.screen.LicenseRegistrationTextBox",
    super := "CustomTextBox",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_LicenseRegistrationTextBox", JV.null), ("pleaseWaitPaintable", JV.null), ("paintable", JV.null)],
    statics := #[("DISPLAY_COMMAND", JV.null), ("SUBMIT_COMMAND", JV.null)],
    methods := #[
        ("initCommands_1", #["CommandListener"], false, m_initCommands_1), 
        ("open_0", #[], false, m_open_0), 
        ("close_0", #[], false, m_close_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("submit_0", #[], false, m_submit_0), 
        ("jinit_3", #["CommandListener", "BasicColor", "BasicColor"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LicenseRegistrationTextBox


