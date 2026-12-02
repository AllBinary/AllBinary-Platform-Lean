-- Generated Code Do Not Modify
-- package org.allbinary.log
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LOGGING

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LOGGING" "logging" (<- JR.new "BasicArrayListD" #[])
    JR.setStatic "LOGGING" "GRAPHICSPAINT" (<- JR.new "LOGGING" #[(JV.str "Graphics Paint")])
    JR.setStatic "LOGGING" "GRAPHICSCREATION" (<- JR.new "LOGGING" #[(JV.str "Graphics Creation")])
    JR.setStatic "LOGGING" "GRAPHICSDELETION" (<- JR.new "LOGGING" #[(JV.str "Graphics Deletion")])
    JR.setStatic "LOGGING" "LOADINGERROR" (<- JR.new "LOGGING" #[(JV.str "Loading Error")])
    JR.setStatic "LOGGING" "MENUEVENT" (<- JR.new "LOGGING" #[(JV.str "Menu Action Event")])
    JR.setStatic "LOGGING" "MOUSEEVENT" (<- JR.new "LOGGING" #[(JV.str "Mouse Action Event")])
    JR.setStatic "LOGGING" "KEYEVENT" (<- JR.new "LOGGING" #[(JV.str "Keyboard Action Event")])
    JR.setStatic "LOGGING" "ACTIONEVENT" (<- JR.new "LOGGING" #[(JV.str "Action Event")])
    JR.setStatic "LOGGING" "ADJUSTMENTEVENT" (<- JR.new "LOGGING" #[(JV.str "Adjustment Action Event")])
    JR.setStatic "LOGGING" "COMPONENTEVENT" (<- JR.new "LOGGING" #[(JV.str "Component Action Event")])
    JR.setStatic "LOGGING" "CONTAINEREVENT" (<- JR.new "LOGGING" #[(JV.str "Container Action Event")])
    JR.setStatic "LOGGING" "FOCUSEVENT" (<- JR.new "LOGGING" #[(JV.str "Focus Action Event")])
    JR.setStatic "LOGGING" "HIERARCHYEVENT" (<- JR.new "LOGGING" #[(JV.str "Hierarchy Action Event")])
    JR.setStatic "LOGGING" "INPUTEVENT" (<- JR.new "LOGGING" #[(JV.str "Input Action Event")])
    JR.setStatic "LOGGING" "INVOCATIONEVENT" (<- JR.new "LOGGING" #[(JV.str "Invocation Action Event")])
    JR.setStatic "LOGGING" "ITEMEVENT" (<- JR.new "LOGGING" #[(JV.str "Item Action Event")])
    JR.setStatic "LOGGING" "PAINTEVENT" (<- JR.new "LOGGING" #[(JV.str "Paint Action Event")])
    JR.setStatic "LOGGING" "TEXTEVENT" (<- JR.new "LOGGING" #[(JV.str "Text Action Event")])
    JR.setStatic "LOGGING" "WINDOWEVENT" (<- JR.new "LOGGING" #[(JV.str "Window Action Event")])
    pure JV.null


def m_contains_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logType : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getStatic "LOGGING" "logging") "contains_1" #[(<- JR.call l_logType "toString_0" #[])])


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_value
    let _ := (<- JR.call (<- JR.getStatic "LOGGING" "logging") "add_1" #[l_value])
    pure this

initialize JR.registerClass {
    name := "LOGGING",
    javaName := "org.allbinary.log.LOGGING",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null)],
    statics := #[("logging", JV.null), ("GRAPHICSPAINT", JV.null), ("GRAPHICSCREATION", JV.null), ("GRAPHICSDELETION", JV.null), ("LOADINGERROR", JV.null), ("MENUEVENT", JV.null), ("MOUSEEVENT", JV.null), ("KEYEVENT", JV.null), ("ACTIONEVENT", JV.null), ("ADJUSTMENTEVENT", JV.null), ("COMPONENTEVENT", JV.null), ("CONTAINEREVENT", JV.null), ("FOCUSEVENT", JV.null), ("HIERARCHYEVENT", JV.null), ("INPUTEVENT", JV.null), ("INVOCATIONEVENT", JV.null), ("ITEMEVENT", JV.null), ("PAINTEVENT", JV.null), ("TEXTEVENT", JV.null), ("WINDOWEVENT", JV.null)],
    methods := #[
        ("contains_1", #["LOGGING"], true, m_contains_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LOGGING


