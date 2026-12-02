-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ScrollMapDownGameInputProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_gameKeyEvent : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getInherited this "ScrollMapDownGameInputProcessor" "scrollMapPlayerGameInput") "down_0" #[])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scrollMapPlayerGameInput : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "ScrollMapGameInputProcessor" this #[l_scrollMapPlayerGameInput]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ScrollMapDownGameInputProcessor",
    javaName := "org.allbinary.game.input.ScrollMapDownGameInputProcessor",
    super := "ScrollMapGameInputProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("processEvent_2", #["AllBinaryLayerManager", "GameKeyEvent"], false, m_processEvent_2), 
        ("jinit_1", #["ScrollMapPlayerGameInput"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ScrollMapDownGameInputProcessor


