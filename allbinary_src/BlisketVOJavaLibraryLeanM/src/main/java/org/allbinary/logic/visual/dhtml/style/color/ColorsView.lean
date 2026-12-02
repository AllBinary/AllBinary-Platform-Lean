-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.style.color
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ColorsView

def jfields (this : JV) : JM JV := do
    JR.setField this "commonPhoneStrings" (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[])
    JR.setField this "HEXRADIX" (JR.asI (JV.int 16))
    JR.setField this "MAX" (JR.asI (JV.int 255))
    JR.setField this "delta" (JR.asI (JV.int 20))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getColorNode_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_redIndex : JV := (JR.asI (JR.arg jargs 1))
    let mut l_greenIndex : JV := (JR.asI (JR.arg jargs 2))
    let mut l_blueIndex : JV := (JR.asI (JR.arg jargs 3))
    let mut l_hexColorStringBuffer : JV := (<- JR.new "StringMaker" #[])
    if JR.truth (<- JR.lt l_redIndex (<- JR.getField this "HEXRADIX")) then
        let _ := (<- JR.call l_hexColorStringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonPhoneStrings") "ZERO")])
        pure ()
    let _ := (<- JR.call l_hexColorStringBuffer "append_1" #[(<- JR.callStatic "Integer" "toString_2" #[l_redIndex, (<- JR.getField this "HEXRADIX")])])
    if JR.truth (<- JR.lt l_greenIndex (<- JR.getField this "HEXRADIX")) then
        let _ := (<- JR.call l_hexColorStringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonPhoneStrings") "ZERO")])
        pure ()
    let _ := (<- JR.call l_hexColorStringBuffer "append_1" #[(<- JR.callStatic "Integer" "toString_2" #[l_greenIndex, (<- JR.getField this "HEXRADIX")])])
    if JR.truth (<- JR.lt l_blueIndex (<- JR.getField this "HEXRADIX")) then
        let _ := (<- JR.call l_hexColorStringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonPhoneStrings") "ZERO")])
        pure ()
    let _ := (<- JR.call l_hexColorStringBuffer "append_1" #[(<- JR.callStatic "Integer" "toString_2" #[l_blueIndex, (<- JR.getField this "HEXRADIX")])])
    let mut l_colorNode : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "ColorData" "getInstance_0" #[]) "NAME"), (<- JR.call l_hexColorStringBuffer "toString_0" #[])])
    return l_colorNode


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "ColorsData" "getInstance_0" #[]) "NAME"), (JV.str "RGB Colors In Hex")])
    let mut l_blackNode : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "ColorData" "getInstance_0" #[]) "NAME"), (JV.str "000000")])
    let _ := (<- JR.call l_node "appendChild_1" #[l_blackNode])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.getField this "MAX"))) then break
            let mut l_hexColorStringBuffer : JV := (<- JR.new "StringMaker" #[])
            if JR.truth (<- JR.lt l_index (<- JR.getField this "HEXRADIX")) then
                let _ := (<- JR.call l_hexColorStringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonPhoneStrings") "ZERO")])
                pure ()
            let _ := (<- JR.call l_hexColorStringBuffer "append_1" #[(<- JR.callStatic "Integer" "toString_2" #[l_index, (<- JR.getField this "HEXRADIX")])])
            if JR.truth (<- JR.lt l_index (<- JR.getField this "HEXRADIX")) then
                let _ := (<- JR.call l_hexColorStringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonPhoneStrings") "ZERO")])
                pure ()
            let _ := (<- JR.call l_hexColorStringBuffer "append_1" #[(<- JR.callStatic "Integer" "toString_2" #[l_index, (<- JR.getField this "HEXRADIX")])])
            if JR.truth (<- JR.lt l_index (<- JR.getField this "HEXRADIX")) then
                let _ := (<- JR.call l_hexColorStringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonPhoneStrings") "ZERO")])
                pure ()
            let _ := (<- JR.call l_hexColorStringBuffer "append_1" #[(<- JR.callStatic "Integer" "toString_2" #[l_index, (<- JR.getField this "HEXRADIX")])])
            let mut l_colorNode : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "ColorData" "getInstance_0" #[]) "NAME"), (<- JR.call l_hexColorStringBuffer "toString_0" #[])])
            let _ := (<- JR.call l_node "appendChild_1" #[l_colorNode])
            l_index := (JR.castLike l_index (<- JR.add l_index (<- JR.getField this "delta")))
            pure ()
        pure ()
    let mut l_whiteNode : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "ColorData" "getInstance_0" #[]) "NAME"), (JV.str "FFFFFF")])
    let _ := (<- JR.call l_node "appendChild_1" #[l_whiteNode])
    if true then
        let mut l_blueIndex : JV := (JR.asI (<- JR.div (<- JR.getField this "MAX") (JV.int 2)))
        repeat
            if !(JR.truth (<- JR.lt l_blueIndex (<- JR.getField this "MAX"))) then break
            if true then
                let mut l_greenIndex : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_greenIndex (<- JR.div (<- JR.getField this "MAX") (JV.int 2)))) then break
                    if true then
                        let mut l_redIndex : JV := (JR.asI (JV.int 0))
                        repeat
                            if !(JR.truth (<- JR.lt l_redIndex (<- JR.div (<- JR.getField this "MAX") (JV.int 2)))) then break
                            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call this "getColorNode_4" #[l_document, l_redIndex, l_greenIndex, l_blueIndex])])
                            l_redIndex := (JR.castLike l_redIndex (<- JR.add l_redIndex (<- JR.getField this "delta")))
                            pure ()
                        pure ()
                    l_greenIndex := (JR.castLike l_greenIndex (<- JR.add l_greenIndex (<- JR.getField this "delta")))
                    pure ()
                pure ()
            l_blueIndex := (JR.castLike l_blueIndex (<- JR.add l_blueIndex (<- JR.getField this "delta")))
            pure ()
        pure ()
    if true then
        let mut l_redIndex : JV := (JR.asI (<- JR.div (<- JR.getField this "MAX") (JV.int 2)))
        repeat
            if !(JR.truth (<- JR.lt l_redIndex (<- JR.getField this "MAX"))) then break
            if true then
                let mut l_greenIndex : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_greenIndex (<- JR.div (<- JR.getField this "MAX") (JV.int 2)))) then break
                    if true then
                        let mut l_blueIndex : JV := (JR.asI (JV.int 0))
                        repeat
                            if !(JR.truth (<- JR.lt l_blueIndex (<- JR.div (<- JR.getField this "MAX") (JV.int 2)))) then break
                            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call this "getColorNode_4" #[l_document, l_redIndex, l_greenIndex, l_blueIndex])])
                            l_blueIndex := (JR.castLike l_blueIndex (<- JR.add l_blueIndex (<- JR.getField this "delta")))
                            pure ()
                        pure ()
                    l_greenIndex := (JR.castLike l_greenIndex (<- JR.add l_greenIndex (<- JR.getField this "delta")))
                    pure ()
                pure ()
            l_redIndex := (JR.castLike l_redIndex (<- JR.add l_redIndex (<- JR.getField this "delta")))
            pure ()
        pure ()
    if true then
        let mut l_greenIndex : JV := (JR.asI (<- JR.div (<- JR.getField this "MAX") (JV.int 2)))
        repeat
            if !(JR.truth (<- JR.lt l_greenIndex (<- JR.getField this "MAX"))) then break
            if true then
                let mut l_redIndex : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_redIndex (<- JR.div (<- JR.getField this "MAX") (JV.int 2)))) then break
                    if true then
                        let mut l_blueIndex : JV := (JR.asI (JV.int 0))
                        repeat
                            if !(JR.truth (<- JR.lt l_blueIndex (<- JR.div (<- JR.getField this "MAX") (JV.int 2)))) then break
                            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call this "getColorNode_4" #[l_document, l_redIndex, l_greenIndex, l_blueIndex])])
                            l_blueIndex := (JR.castLike l_blueIndex (<- JR.add l_blueIndex (<- JR.getField this "delta")))
                            pure ()
                        pure ()
                    l_redIndex := (JR.castLike l_redIndex (<- JR.add l_redIndex (<- JR.getField this "delta")))
                    pure ()
                pure ()
            l_greenIndex := (JR.castLike l_greenIndex (<- JR.add l_greenIndex (<- JR.getField this "delta")))
            pure ()
        pure ()
    if true then
        let mut l_greenIndex : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_greenIndex (<- JR.getField this "MAX"))) then break
            if true then
                let mut l_redIndex : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_redIndex (<- JR.getField this "MAX"))) then break
                    if true then
                        let mut l_blueIndex : JV := (JR.asI (JV.int 0))
                        repeat
                            if !(JR.truth (<- JR.lt l_blueIndex (<- JR.getField this "MAX"))) then break
                            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call this "getColorNode_4" #[l_document, l_redIndex, l_greenIndex, l_blueIndex])])
                            l_blueIndex := (JR.castLike l_blueIndex (<- JR.add l_blueIndex (<- JR.mul (JV.int 2) (<- JR.getField this "delta"))))
                            pure ()
                        pure ()
                    l_redIndex := (JR.castLike l_redIndex (<- JR.add l_redIndex (<- JR.mul (JV.int 2) (<- JR.getField this "delta"))))
                    pure ()
                pure ()
            l_greenIndex := (JR.castLike l_greenIndex (<- JR.add l_greenIndex (<- JR.mul (JV.int 2) (<- JR.getField this "delta"))))
            pure ()
        pure ()
    return l_node


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ColorsView",
    javaName := "org.allbinary.logic.visual.dhtml.style.color.ColorsView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("commonPhoneStrings", JV.null), ("HEXRADIX", (JV.int 0)), ("MAX", (JV.int 0)), ("delta", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getColorNode_4", #["Document", "int", "int", "int"], false, m_getColorNode_4), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ColorsView


