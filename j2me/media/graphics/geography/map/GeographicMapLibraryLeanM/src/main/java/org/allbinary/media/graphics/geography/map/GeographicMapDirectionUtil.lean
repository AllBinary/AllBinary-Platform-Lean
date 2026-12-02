-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicMapDirectionUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "MESSAGE" (JV.str "Cell Position should have been cached!!!")
    JR.setField this "ERROR" (JV.str "Error: ")
    JR.setField this "EQUAL" (JV.str " == ")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GeographicMapDirectionUtil" "instance" (<- JR.new "GeographicMapDirectionUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GeographicMapDirectionUtil" "instance")


def m_getDirectionFromCellPositionToAdjacentCellPosition_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromGeographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_toGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_fromColumn : JV := (JR.asI (<- JR.call l_fromGeographicMapCellPosition "getColumn_0" #[]))
    let mut l_fromRow : JV := (JR.asI (<- JR.call l_fromGeographicMapCellPosition "getRow_0" #[]))
    let mut l_goColumn : JV := (JR.asI (<- JR.call l_toGeographicMapCellPosition "getColumn_0" #[]))
    let mut l_goRow : JV := (JR.asI (<- JR.call l_toGeographicMapCellPosition "getRow_0" #[]))
    let mut l_directionFactory : JV := (<- JR.callStatic "DirectionFactory" "getInstance_0" #[])
    if JR.truth (<- JR.eq (<- JR.sub l_fromColumn (JV.int 1)) l_goColumn) then
        return (<- JR.getField l_directionFactory "LEFT")
    else
        if JR.truth (<- JR.eq (<- JR.add l_fromColumn (JV.int 1)) l_goColumn) then
            return (<- JR.getField l_directionFactory "RIGHT")
        else
            if JR.truth (<- JR.eq (<- JR.sub l_fromRow (JV.int 1)) l_goRow) then
                return (<- JR.getField l_directionFactory "UP")
            else
                if JR.truth (<- JR.eq (<- JR.add l_fromRow (JV.int 1)) l_goRow) then
                    return (<- JR.getField l_directionFactory "DOWN")
                else
                    if JR.truth (<- JR.eq l_fromGeographicMapCellPosition l_toGeographicMapCellPosition) then
                        return (<- JR.getField l_directionFactory "NO_DIRECTION")
                    else
                        if JR.truth (<- JR.cand (<- JR.eq l_fromRow l_goRow) (do pure (<- JR.eq l_fromColumn l_goColumn))) then
                            throw (<- JR.new "Exception" #[(<- JR.getField this "MESSAGE")])
    return (<- JR.getField l_directionFactory "NOT_BORDERED_WITH")


def m_getEightDirectionFromCellPositionToAdjacentCellPosition_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromGeographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_toGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_fromColumn : JV := (JR.asI (<- JR.call l_fromGeographicMapCellPosition "getColumn_0" #[]))
    let mut l_fromRow : JV := (JR.asI (<- JR.call l_fromGeographicMapCellPosition "getRow_0" #[]))
    let mut l_goColumn : JV := (JR.asI (<- JR.call l_toGeographicMapCellPosition "getColumn_0" #[]))
    let mut l_goRow : JV := (JR.asI (<- JR.call l_toGeographicMapCellPosition "getRow_0" #[]))
    let mut l_directionFactory : JV := (<- JR.callStatic "DirectionFactory" "getInstance_0" #[])
    if JR.truth (<- JR.eq l_fromRow l_goRow) then
        if JR.truth (<- JR.eq (<- JR.sub l_fromColumn (JV.int 1)) l_goColumn) then
            return (<- JR.getField l_directionFactory "LEFT")
        else
            if JR.truth (<- JR.eq (<- JR.add l_fromColumn (JV.int 1)) l_goColumn) then
                return (<- JR.getField l_directionFactory "RIGHT")
        pure ()
    else
        if JR.truth (<- JR.eq (<- JR.sub l_fromRow (JV.int 1)) l_goRow) then
            if JR.truth (<- JR.eq l_fromColumn l_goColumn) then
                return (<- JR.getField l_directionFactory "UP")
            if JR.truth (<- JR.eq (<- JR.sub l_fromColumn (JV.int 1)) l_goColumn) then
                return (<- JR.getField l_directionFactory "UP_LEFT")
            else
                if JR.truth (<- JR.eq (<- JR.add l_fromColumn (JV.int 1)) l_goColumn) then
                    return (<- JR.getField l_directionFactory "UP_RIGHT")
            pure ()
        else
            if JR.truth (<- JR.eq (<- JR.add l_fromRow (JV.int 1)) l_goRow) then
                if JR.truth (<- JR.eq l_fromColumn l_goColumn) then
                    return (<- JR.getField l_directionFactory "DOWN")
                if JR.truth (<- JR.eq (<- JR.sub l_fromColumn (JV.int 1)) l_goColumn) then
                    return (<- JR.getField l_directionFactory "DOWN_LEFT")
                else
                    if JR.truth (<- JR.eq (<- JR.add l_fromColumn (JV.int 1)) l_goColumn) then
                        return (<- JR.getField l_directionFactory "DOWN_RIGHT")
                pure ()
            else
                if JR.truth (<- JR.eq l_fromGeographicMapCellPosition l_toGeographicMapCellPosition) then
                    return (<- JR.getField l_directionFactory "NO_DIRECTION")
                else
                    if JR.truth (<- JR.cand (<- JR.eq l_fromRow l_goRow) (do pure (<- JR.eq l_fromColumn l_goColumn))) then
                        throw (<- JR.new "Exception" #[(<- JR.getField this "MESSAGE")])
    return (<- JR.getField l_directionFactory "NOT_BORDERED_WITH")


def m_getDirectionFromCellPositionToCellPosition_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromGeographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_toGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_fromColumn : JV := (JR.asI (<- JR.call l_fromGeographicMapCellPosition "getColumn_0" #[]))
    let mut l_fromRow : JV := (JR.asI (<- JR.call l_fromGeographicMapCellPosition "getRow_0" #[]))
    let mut l_goColumn : JV := (JR.asI (<- JR.call l_toGeographicMapCellPosition "getColumn_0" #[]))
    let mut l_goRow : JV := (JR.asI (<- JR.call l_toGeographicMapCellPosition "getRow_0" #[]))
    let mut l_directionFactory : JV := (<- JR.callStatic "DirectionFactory" "getInstance_0" #[])
    if JR.truth (<- JR.gt l_fromColumn l_goColumn) then
        return (<- JR.getField l_directionFactory "LEFT")
    else
        if JR.truth (<- JR.lt l_fromColumn l_goColumn) then
            return (<- JR.getField l_directionFactory "RIGHT")
        else
            if JR.truth (<- JR.gt l_fromRow l_goRow) then
                return (<- JR.getField l_directionFactory "UP")
            else
                if JR.truth (<- JR.lt l_fromRow l_goRow) then
                    return (<- JR.getField l_directionFactory "DOWN")
    let mut l_stringMaker : JV := (<- JR.new "StringMaker" #[])
    let mut l_string : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringMaker "append_1" #[(<- JR.callStatic "CellPosition" "toStringCellPosition_1" #[l_fromGeographicMapCellPosition])]) "append_1" #[(JV.str " == ")]) "append_1" #[(<- JR.callStatic "CellPosition" "toStringCellPosition_1" #[l_toGeographicMapCellPosition])]) "toString_0" #[])
    let _ := (<- JR.call l_stringMaker "delete_2" #[(JV.int 0), (<- JR.call l_stringMaker "length_0" #[])])
    throw (<- JR.new "Exception" #[(<- JR.call (<- JR.call (<- JR.call l_stringMaker "append_1" #[(JV.str "Error: ")]) "append_1" #[l_string]) "toString_0" #[])])


def m_getEightDirectionFromCellPositionToCellPosition_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fromGeographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_toGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_fromColumn : JV := (JR.asI (<- JR.call l_fromGeographicMapCellPosition "getColumn_0" #[]))
    let mut l_fromRow : JV := (JR.asI (<- JR.call l_fromGeographicMapCellPosition "getRow_0" #[]))
    let mut l_goColumn : JV := (JR.asI (<- JR.call l_toGeographicMapCellPosition "getColumn_0" #[]))
    let mut l_goRow : JV := (JR.asI (<- JR.call l_toGeographicMapCellPosition "getRow_0" #[]))
    let mut l_directionFactory : JV := (<- JR.callStatic "DirectionFactory" "getInstance_0" #[])
    if JR.truth (<- JR.eq l_fromGeographicMapCellPosition l_toGeographicMapCellPosition) then
        return (<- JR.getField l_directionFactory "NO_DIRECTION")
    else
        if JR.truth (<- JR.eq l_fromRow l_goRow) then
            if JR.truth (<- JR.gt l_fromColumn l_goColumn) then
                return (<- JR.getField l_directionFactory "LEFT")
            else
                if JR.truth (<- JR.lt l_fromColumn l_goColumn) then
                    return (<- JR.getField l_directionFactory "RIGHT")
            pure ()
        else
            if JR.truth (<- JR.gt l_fromRow l_goRow) then
                if JR.truth (<- JR.gt l_fromColumn l_goColumn) then
                    return (<- JR.getField l_directionFactory "UP_LEFT")
                else
                    if JR.truth (<- JR.lt l_fromColumn l_goColumn) then
                        return (<- JR.getField l_directionFactory "UP_RIGHT")
                    else
                        if JR.truth (<- JR.eq l_fromColumn l_goColumn) then
                            return (<- JR.getField l_directionFactory "UP")
                pure ()
            else
                if JR.truth (<- JR.lt l_fromRow l_goRow) then
                    if JR.truth (<- JR.gt l_fromColumn l_goColumn) then
                        return (<- JR.getField l_directionFactory "DOWN_LEFT")
                    else
                        if JR.truth (<- JR.lt l_fromColumn l_goColumn) then
                            return (<- JR.getField l_directionFactory "DOWN_RIGHT")
                        else
                            if JR.truth (<- JR.eq l_fromColumn l_goColumn) then
                                return (<- JR.getField l_directionFactory "DOWN")
                    pure ()
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "ERROR")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "CellPosition" "toStringCellPosition_1" #[l_fromGeographicMapCellPosition])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "EQUAL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "CellPosition" "toStringCellPosition_1" #[l_toGeographicMapCellPosition])])
    throw (<- JR.new "Exception" #[(<- JR.call l_stringBuffer "toString_0" #[])])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GeographicMapDirectionUtil",
    javaName := "org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("MESSAGE", JV.null), ("ERROR", JV.null), ("EQUAL", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getDirectionFromCellPositionToAdjacentCellPosition_2", #["GeographicMapCellPosition", "GeographicMapCellPosition"], false, m_getDirectionFromCellPositionToAdjacentCellPosition_2), 
        ("getEightDirectionFromCellPositionToAdjacentCellPosition_2", #["GeographicMapCellPosition", "GeographicMapCellPosition"], false, m_getEightDirectionFromCellPositionToAdjacentCellPosition_2), 
        ("getDirectionFromCellPositionToCellPosition_2", #["GeographicMapCellPosition", "GeographicMapCellPosition"], false, m_getDirectionFromCellPositionToCellPosition_2), 
        ("getEightDirectionFromCellPositionToCellPosition_2", #["GeographicMapCellPosition", "GeographicMapCellPosition"], false, m_getEightDirectionFromCellPositionToCellPosition_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicMapDirectionUtil


