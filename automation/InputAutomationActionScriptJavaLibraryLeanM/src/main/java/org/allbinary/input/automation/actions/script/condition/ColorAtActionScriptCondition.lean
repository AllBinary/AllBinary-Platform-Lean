-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ColorAtActionScriptCondition

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_ColorAtActionScriptCondition" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "colorRangeInterface" (<- JR.new "ColorRange" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "colorAtActionScriptConditionJPanel" (<- JR.new "ColorAtActionScriptConditionJPanel" #[this])
    pure JV.null


def m_getPoint_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "point")


def m_setPoint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    JR.setField this "point" l_point
    pure JV.null


def m_showDialog_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "colorAtActionScriptConditionJPanel") "getColorAtActionJDialog_0" #[]) "setVisible_1" #[(JV.bool true)])
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "LOCATION_X"), (<- JR.callStatic "Integer" "toString_1" #[(<- JR.getField (<- JR.call this "getPoint_0" #[]) "x")])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "LOCATION_Y"), (<- JR.callStatic "Integer" "toString_1" #[(<- JR.getField (<- JR.call this "getPoint_0" #[]) "y")])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "MIN_RED"), (<- JR.callStatic "Integer" "toString_1" #[(<- JR.call (<- JR.call this "getColorRangeInterface_0" #[]) "getMinRed_0" #[])])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "MAX_RED"), (<- JR.callStatic "Integer" "toString_1" #[(<- JR.call (<- JR.call this "getColorRangeInterface_0" #[]) "getMaxRed_0" #[])])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "MIN_GREEN"), (<- JR.callStatic "Integer" "toString_1" #[(<- JR.call (<- JR.call this "getColorRangeInterface_0" #[]) "getMinGreen_0" #[])])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "MAX_GREEN"), (<- JR.callStatic "Integer" "toString_1" #[(<- JR.call (<- JR.call this "getColorRangeInterface_0" #[]) "getMaxGreen_0" #[])])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "MIN_BLUE"), (<- JR.callStatic "Integer" "toString_1" #[(<- JR.call (<- JR.call this "getColorRangeInterface_0" #[]) "getMinBlue_0" #[])])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "MAX_BLUE"), (<- JR.callStatic "Integer" "toString_1" #[(<- JR.call (<- JR.call this "getColorRangeInterface_0" #[]) "getMaxBlue_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "logUtil_ColorAtActionScriptCondition") "putF_3" #[(<- JR.concat (JV.str "HashMap: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "toHashMap()")])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.callSuper "BasicProfileActionScriptCondition" this "toXmlNode_1" #[l_document])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNodeWithValueNodes_3" #[l_document, (<- JR.getStatic "ColorAtActionScriptConditionData" "NAME"), (<- JR.call this "toHashMap_0" #[])])])
    return l_node


def m_shouldProcess_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_capturedBufferedImageCacheable : JV := (<- JR.call ((<- JR.callStatic "CapturedBufferedImagesCacheSingleton" "getInstance_0" #[])) "get_1" #[(<- JR.callStatic "Long" "valueOf_1" #[l_frame])])
    let mut l_bufferedImage : JV := (<- JR.call l_capturedBufferedImageCacheable "getBufferedImage_0" #[])
    let mut l_automaticCacheInterface : JV := (<- JR.callStatic "ColorCacheFactory" "getInstance_0" #[])
    let mut l_colorInteger : JV := (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call l_bufferedImage "getRGB_2" #[(<- JR.getField (<- JR.call this "getPoint_0" #[]) "x"), (<- JR.getField (<- JR.call this "getPoint_0" #[]) "y")])])
    let mut l_colorCacheable : JV := (<- JR.call l_automaticCacheInterface "get_1" #[l_colorInteger])
    let mut l_color : JV := (<- JR.call l_colorCacheable "getColor_0" #[])
    if JR.truth (<- JR.call (<- JR.getField this "colorRangeInterface") "isInRange_1" #[l_color]) then
        return (<- JR.callSuper "BasicProfileActionScriptCondition" this "shouldProcess_1" #[l_frame])
    return (JV.bool false)


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_message : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "getPoint(): ")]) "append_1" #[(<- JR.call (<- JR.call this "getPoint_0" #[]) "toString_0" #[])]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")]) "append_1" #[(<- JR.call (<- JR.call this "getColorRangeInterface_0" #[]) "toString_0" #[])]) "toString_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil_ColorAtActionScriptCondition") "putF_3" #[l_message, this, (JV.str "log")])
    pure JV.null


def m_getColorRangeInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "colorRangeInterface")


def m_setColorRangeInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_colorRangeInterface : JV := (JR.arg jargs 0)
    JR.setField this "colorRangeInterface" l_colorRangeInterface
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicProfileActionScriptCondition" this #[(<- JR.getStatic "ColorAtActionScriptCondition" "NAME"), l_node]
    let _ <- jfields this
    JR.setField this "point" (<- JR.new "Point" #[(JV.int 0), (JV.int 0)])
    let mut l_actionNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "NAME"), (<- JR.call l_node "getChildNodes_0" #[])])
    if JR.truth (<- JR.ne l_actionNode JV.null) then
        let mut l_nodeList : JV := (<- JR.call l_actionNode "getChildNodes_0" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
                let mut l_childNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "LOCATION_X")]) (JV.int 0)) then
                    let mut l_locationX : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                    JR.setField (<- JR.getField this "point") "x" (JR.asI (<- JR.callStatic "Integer" "valueOf_1" #[l_locationX]))
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "LOCATION_Y")]) (JV.int 0)) then
                        let mut l_locationY : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                        JR.setField (<- JR.getField this "point") "y" (JR.asI (<- JR.callStatic "Integer" "valueOf_1" #[l_locationY]))
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "MIN_RED")]) (JV.int 0)) then
                            let mut l_string : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                            let _ := (<- JR.call (<- JR.call this "getColorRangeInterface_0" #[]) "setMinRed_1" #[(<- JR.callStatic "Integer" "valueOf_1" #[l_string])])
                            pure ()
                        else
                            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "MAX_RED")]) (JV.int 0)) then
                                let mut l_string : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                                let _ := (<- JR.call (<- JR.call this "getColorRangeInterface_0" #[]) "setMaxRed_1" #[(<- JR.callStatic "Integer" "valueOf_1" #[l_string])])
                                pure ()
                            else
                                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "MIN_GREEN")]) (JV.int 0)) then
                                    let mut l_string : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                                    let _ := (<- JR.call (<- JR.call this "getColorRangeInterface_0" #[]) "setMinGreen_1" #[(<- JR.callStatic "Integer" "valueOf_1" #[l_string])])
                                    pure ()
                                else
                                    if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "MAX_GREEN")]) (JV.int 0)) then
                                        let mut l_string : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                                        let _ := (<- JR.call (<- JR.call this "getColorRangeInterface_0" #[]) "setMaxGreen_1" #[(<- JR.callStatic "Integer" "valueOf_1" #[l_string])])
                                        pure ()
                                    else
                                        if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "MIN_BLUE")]) (JV.int 0)) then
                                            let mut l_string : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                                            let _ := (<- JR.call (<- JR.call this "getColorRangeInterface_0" #[]) "setMinBlue_1" #[(<- JR.callStatic "Integer" "valueOf_1" #[l_string])])
                                            pure ()
                                        else
                                            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_childNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "ColorAtActionScriptConditionData" "MAX_BLUE")]) (JV.int 0)) then
                                                let mut l_string : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_childNode])
                                                let _ := (<- JR.call (<- JR.call this "getColorRangeInterface_0" #[]) "setMaxBlue_1" #[(<- JR.callStatic "Integer" "valueOf_1" #[l_string])])
                                                pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    else
        throw (<- JR.new "Exception" #[(JV.str "Color At Action Script Condition Node Null")])
    let _ := (<- JR.call this "init_0" #[])
    pure this


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BasicProfileActionScriptCondition" this #[(<- JR.getStatic "ColorAtActionScriptCondition" "NAME")]
    let _ <- jfields this
    JR.setField this "point" (<- JR.new "Point" #[(JV.int 0), (JV.int 0)])
    let _ := (<- JR.call this "init_0" #[])
    pure this

initialize JR.registerClass {
    name := "ColorAtActionScriptCondition",
    javaName := "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition",
    super := "BasicProfileActionScriptCondition",
    interfaces := #["ColorAtActionScriptConditionInterface"],
    isInterface := false,
    fields := #[("logUtil_ColorAtActionScriptCondition", JV.null), ("colorAtActionScriptConditionJPanel", JV.null), ("point", JV.null), ("colorRangeInterface", JV.null)],
    statics := #[("NAME", (JV.str "If Color At"))],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("getPoint_0", #[], false, m_getPoint_0), 
        ("setPoint_1", #["Point"], false, m_setPoint_1), 
        ("showDialog_0", #[], false, m_showDialog_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("shouldProcess_1", #["long"], false, m_shouldProcess_1), 
        ("log_0", #[], false, m_log_0), 
        ("getColorRangeInterface_0", #[], false, m_getColorRangeInterface_0), 
        ("setColorRangeInterface_1", #["ColorRangeInterface"], false, m_setColorRangeInterface_1), 
        ("jinit_1", #["Node"], false, jinit_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ColorAtActionScriptCondition


