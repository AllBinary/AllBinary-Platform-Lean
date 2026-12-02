-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.geological.resources
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeologicalResourceInfoHudPaintable

def jfields (this : JV) : JM JV := do
    JR.setField this "fontHeight" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_updateMeasurement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "WaypointInfoHudPaintable" this "updateMeasurement_1" #[l_graphics])
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    JR.setField this "fontHeight" (JR.asI ((<- JR.mul (JV.int 2) (<- JR.call l_font "getHeight_0" #[]))))
    pure JV.null


def m_updateSelectionInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "WaypointInfoHudPaintable" this "updateSelectionInfo_0" #[])
    let mut l_rtsLayer : JV := (<- JR.getInherited this "GeologicalResourceInfoHudPaintable" "rtsLayerP")
    let mut l_list : JV := (<- JR.call (<- JR.getField l_rtsLayer "geographicMapCellPositionAreaBase") "getOccupyingGeographicMapCellPositionList_0" #[])
    let mut l_total : JV := (JR.asI (JV.int 0))
    if true then
        let mut l_index : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
        repeat
            let jtemp2 : JV := (JR.dec l_index)
            l_index := jtemp2
            
            if !(JR.truth (<- JR.ge jtemp2 (JV.int 0))) then break
            let mut l_geographicMapCellPosition : JV := (<- JR.call l_list "get_1" #[l_index])
            l_total := (JR.castLike l_total (<- JR.add l_total (<- JR.call (<- JR.call l_geographicMapCellPosition "getGeologicalResource_0" #[]) "getTotal_0" #[])))
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "keyvalueDrawString_GeologicalResourceInfoHudPaintable") "update_2" #[(<- JR.call (<- JR.callInherited this "GeologicalResourceInfoHudPaintable" "getPrimitiveLongUtil_0" #[]) "getCharArray_1" #[l_total]), (<- JR.call (<- JR.callInherited this "GeologicalResourceInfoHudPaintable" "getPrimitiveLongUtil_0" #[]) "getCurrentTotalDigits_0" #[])])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "WaypointInfoHudPaintable" this "paint_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.getField this "keyvalueDrawString_GeologicalResourceInfoHudPaintable") "paint_2" #[l_graphics, ((<- JR.add (<- JR.getInherited this "GeologicalResourceInfoHudPaintable" "y") (<- JR.getField this "fontHeight")))])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "WaypointInfoHudPaintable" this #[]
    let _ <- jfields this
    JR.setField this "keyvalueDrawString_GeologicalResourceInfoHudPaintable" (<- JR.new "KeyValueDrawCharArray" #[(<- JR.getStatic "GeologicalResourceInfoHudPaintable" "RESOURCES"), (<- JR.getInherited this "GeologicalResourceInfoHudPaintable" "textX")])
    pure this

initialize JR.registerClass {
    name := "GeologicalResourceInfoHudPaintable",
    javaName := "org.allbinary.game.layer.geological.resources.GeologicalResourceInfoHudPaintable",
    super := "WaypointInfoHudPaintable",
    interfaces := #[],
    isInterface := false,
    fields := #[("keyvalueDrawString_GeologicalResourceInfoHudPaintable", JV.null), ("fontHeight", (JV.int 0))],
    statics := #[("RESOURCES", (JV.str "Resources: "))],
    methods := #[
        ("updateMeasurement_1", #["Graphics"], false, m_updateMeasurement_1), 
        ("updateSelectionInfo_0", #[], false, m_updateSelectionInfo_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeologicalResourceInfoHudPaintable


