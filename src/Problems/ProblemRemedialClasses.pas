unit ProblemRemedialClasses;

{------------------------------------------------------------------------------+
+-< Original filename: ProblemRemedialClasses.pas                              |
|   Original project: RekenTest 4.4                                            |
|   Release date: 22-Feb-2021                                                  |
|   (c) Copyright 2002-2016 by Hendrik Jan Runhaar. All rights reserved.     >-+
|                                                                              |
+-< This Source Code Form is subject to the terms of the                       |
|   Mozilla Public License, v. 2.0. If a copy of the MPL was not distributed   |
|   with this file, You can obtain one at https://mozilla.org/MPL/2.0/       >-+
+------------------------------------------------------------------------------}

{$I ..\RtDefines.inc}

interface

uses
  SysUtils,
  Classes,
  Contnrs,
  StrUtils,
  ProblemRemedialTypes,
  ProblemValueClasses,
  //ProblemEngineClasses,
  ProblemValueTypes;

type
  TRemedialProblemsBuilder = class(TProblemList)
  private
    FBuilderOptions: TCustomRemedialOptions;
    // TODO -cRefactoring: Supply answer as parameter with BuildAddProblems, BuildSubtractProblems etc. methods
    FSourceAnswer: TProblemValue;
    hoEdit1: TProblemValue;
    hoEdit2: TProblemValue;
    FTempAnswer: TProblemValue;
    ho1: TProblemValue;
    ho2: TProblemValue;
    hoA: TProblemValue;

    procedure ClearHelperObjects;

    function GetItemCount: Integer;

    procedure BuildAddProblems(const AValueA, AValueB: TProblemValue; const AnswerUnitSize: TPvUnitRange);
    procedure BuildSubtractProblems(const AValueA, AValueB: TProblemValue; const AnswerUnitSize: TPvUnitRange);
    procedure BuildMultiplyProblems(const AValueA, AValueB: TProblemValue; const AnswerUnitSize: TPvUnitRange);
    procedure BuildDivideProblems(const AValueA, AValueB: TProblemValue; const AnswerUnitSize: TPvUnitRange);

    procedure CreateExtraRemedialProblems(const ASource: TProblem);
  protected
    procedure AddProblemList(const ASourceList: TProblemList);
  public
    procedure AfterConstruction; override;
    procedure BeforeDestruction; override;

    procedure CreateRemedialProblems(const ASource: TProblem; const AnswerUnitSize: TPvUnitRange);

    property oBuilderOptions: TCustomRemedialOptions read FBuilderOptions;

    property iItemCount: integer read GetItemCount;
  end;

implementation

procedure TRemedialProblemsBuilder.AfterConstruction;
begin
  inherited;

  FBuilderOptions := TCustomRemedialOptions.Create;

  hoEdit1 := TProblemValue.Create;
  hoEdit2 := TProblemValue.Create;
  FSourceAnswer := TProblemValue.Create;
  FTempAnswer := TProblemValue.Create;
  ho1 := TProblemValue.Create;
  ho2 := TProblemValue.Create;
  hoA := TProblemValue.Create;
end;

procedure TRemedialProblemsBuilder.BeforeDestruction;
begin
  FreeAndNil(FBuilderOptions);

  FreeAndNil(hoEdit1);
  FreeAndNil(hoEdit2);
  FreeAndNil(FSourceAnswer);
  FreeAndNil(FTempAnswer);
  FreeAndNil(ho1);
  FreeAndNil(ho2);
  FreeAndNil(hoA);

  inherited;
end;

procedure TRemedialProblemsBuilder.ClearHelperObjects;
begin
  hoEdit1.Clear;
  hoEdit2.Clear;
  FTempAnswer.Clear;
  ho1.Clear;
  ho2.Clear;
  hoA.Clear;
end;

function TRemedialProblemsBuilder.GetItemCount: Integer;
begin
  Result := Count;
end;

procedure TRemedialProblemsBuilder.BuildAddProblems(const AValueA, AValueB: TProblemValue; const AnswerUnitSize: TPvUnitRange);
var
  lst: TProblemList;
  sValue1, sValue2: string;
  sValue1Edit, sValue2Edit: string;
  i, iMinLength: Integer;
  iValue1, iValue2: Integer;

  procedure _AddSimpleValuesLeft;
  var
    i: Integer;
  begin
    ClearHelperObjects;

    sValue1 := IntToStr(AValueA.iValue);

    iMinLength := Length(sValue1);

    for i := 1 to iMinLength do
    begin
      sValue1Edit := Copy(sValue1, iMinLength - i + 1, 1);

      iValue1 := StrToInt(sValue1Edit) * Power10(i - 1);

      hoEdit2.CopyValues(AValueB);

      hoEdit1.CopyValues(AValueA);
      hoEdit1.iValue := iValue1;

      // no 0 as answer nor as values
      if (hoEdit2.iValue = 0) or (iValue1 = 0) then
        Continue;

      lst.CreateAndAddNewItem(PT_ADD, hoEdit1, hoEdit2);
    end;
  end;

  procedure _AddSimpleValuesRight;
  var
    i: Integer;
  begin
    ClearHelperObjects;

    sValue2 := IntToStr(AValueB.iValue);

    iMinLength := Length(sValue2);

    for i := 1 to iMinLength do
    begin
      sValue2Edit := Copy(sValue2, iMinLength - i + 1, 1);

      iValue2 := StrToInt(sValue2Edit) * Power10(i - 1);

      hoEdit1.CopyValues(AValueA);

      hoEdit2.CopyValues(AValueB);
      hoEdit2.iValue := iValue2;

      // no 0 as answer nor as values
      if (hoEdit1.iValue = 0) or (iValue2 = 0) then
        Continue;

      lst.CreateAndAddNewItem(PT_ADD, hoEdit1, hoEdit2);
    end;
  end;

  procedure _AddEndValuesLeft;
  var
    i: Integer;
  begin
    ClearHelperObjects;

    sValue1 := IntToStr(AValueA.iValue);

    iMinLength := Length(sValue1);

    for i := 1 to iMinLength do
    begin
      sValue1Edit := Copy(sValue1, iMinLength - i + 1, MAXINT);

      // no 0 as answer nor as values
      if (sValue1Edit[1] = '0') then
        Continue;

      iValue1 := StrToInt(sValue1Edit);

      hoEdit2.CopyValues(AValueB);

      hoEdit1.CopyValues(AValueA);
      hoEdit1.iValue := iValue1;

      // no 0 as answer nor as values
      if (hoEdit2.iValue = 0) or (iValue1 = 0) then
        Continue;

      lst.CreateAndAddNewItem(PT_ADD, hoEdit1, hoEdit2);
    end;
  end;

  procedure _AddEndValuesRight;
  var
    i: Integer;
  begin
    ClearHelperObjects;

    sValue2 := IntToStr(AValueB.iValue);

    iMinLength := Length(sValue2);

    for i := 1 to iMinLength do
    begin
      sValue2Edit := Copy(sValue2, iMinLength - i + 1, MAXINT);

      // no 0 as answer nor as values
      if (sValue2Edit[1] = '0') then
        Continue;

      iValue2 := StrToInt(sValue2Edit);

      hoEdit1.CopyValues(AValueA);

      hoEdit2.CopyValues(AValueB);
      hoEdit2.iValue := iValue2;

      // no 0 as answer nor as values
      if (hoEdit1.iValue = 0) or (iValue2 = 0) then
        Continue;

      lst.CreateAndAddNewItem(PT_ADD, hoEdit1, hoEdit2);
    end;
  end;

  procedure _AddSimpleAnswerRight;
  var
    iValue1Base: Integer;
    sValue1Add: string;
    i, iLength: Integer;
  begin
    ClearHelperObjects;

    sValue1 := IntToStr(AValueA.iValue);
    sValue2 := IntToStr(AValueB.iValue);

    iValue1Base := 0;

    if Length(sValue1) < Length(sValue2) then
    begin
      iValue1Base := StrToInt(Copy(sValue2, 1, Length(sValue2) - Length(sValue1)));

      iValue1Base := iValue1Base * Power10(Length(sValue1));

      sValue2 := RightStr(sValue2, Length(sValue1));
    end;

    iLength := Length(sValue2);

    for i := 1 to iLength do
    begin
      sValue1Edit := sValue1;
      sValue1Add := sValue2;
      sValue2Edit := sValue2;
      sValue2Edit := sValue2Edit[iLength + 1 - i];
      sValue1Add[iLength + 1 - i] := '0';

      iValue1 := StrToInt(sValue1Edit) + StrToInt(sValue1Add) + iValue1Base;
      iValue2 := StrToInt(sValue2Edit) * Power10(i - 1);

      hoEdit1.CopyValues(AValueA);
      hoEdit1.iValue := iValue1;

      hoEdit2.CopyValues(AValueB);
      hoEdit2.iValue := iValue2;

      // no 0 as answer nor as values
      if (iValue1 = 0) or (iValue2 = 0) then
        Continue;

      lst.CreateAndAddNewItem(PT_ADD, hoEdit1, hoEdit2);
    end;
  end;

  procedure _AddSimpleAnswerLeft;
  var
    iValue2Base: Integer;
    sValue2Add: string;
    i, iLength: Integer;
  begin
    ClearHelperObjects;

    sValue1 := IntToStr(AValueA.iValue);
    sValue2 := IntToStr(AValueB.iValue);

    iValue2Base := 0;
    if Length(sValue2) < Length(sValue1) then
    begin
      iValue2Base := StrToInt(Copy(sValue1, 1, Length(sValue1) - Length(sValue2)));

      iValue2Base := iValue2Base * Power10(Length(sValue2));

      sValue1 := RightStr(sValue1, Length(sValue2));
    end;

    iLength := Length(sValue1);

    for i := 1 to iLength do
    begin
      sValue2Edit := sValue2;
      sValue2Add := sValue1;
      sValue1Edit := sValue1;
      sValue1Edit := sValue1Edit[iLength + 1 - i];
      sValue2Add[iLength + 1 - i] := '0';

      iValue1 := StrToInt(sValue1Edit) * Power10(i - 1);
      iValue2 := StrToInt(sValue2Edit) + StrToInt(sValue2Add) + iValue2Base;

      hoEdit1.CopyValues(AValueA);
      hoEdit1.iValue := iValue1;

      hoEdit2.CopyValues(AValueB);
      hoEdit2.iValue := iValue2;

      // no 0 as answer nor as values
      if (iValue1 = 0) or (iValue2 = 0) then
        Continue;

      lst.CreateAndAddNewItem(PT_ADD, hoEdit1, hoEdit2);
    end;

  end;

  procedure _AddEndAnswerRight;
  var
    i, iLength: Integer;
  begin
    ClearHelperObjects;

    sValue1 := IntToStr(AValueA.iValue);
    sValue2 := IntToStr(AValueB.iValue);

    if Length(sValue1) < Length(sValue2) then
      sValue2 := RightStr(sValue2, Length(sValue1));

    iLength := Length(sValue2);

    for i := 1 to iLength do
    begin
      sValue2Edit := RightStr(sValue2, i);

      ho1.SetAnswerForValues(PT_ADD, AValueA, AValueB);

      ho2.CopyValues(AValueB);
      ho2.iValue := StrToInt(sValue2Edit);

      hoA.SetAnswerForValues(PT_SUBTRACT, ho1, ho2);

      hoEdit1.CopyValues(hoA);
      hoEdit2.CopyValues(ho2);

      // no 0 as answer nor as values
      if (hoEdit1.iValue = 0) or (hoEdit2.iValue = 0) then
        Continue;

      lst.CreateAndAddNewItem(PT_ADD, hoEdit1, hoEdit2);
    end;
  end;

  procedure _AddEndAnswerLeft;
  var
    i, iLength: Integer;
  begin
    ClearHelperObjects;

    sValue1 := IntToStr(AValueA.iValue);
    sValue2 := IntToStr(AValueB.iValue);

    if Length(sValue2) < Length(sValue1) then
      sValue1 := RightStr(sValue1, Length(sValue2));

    iLength := Length(sValue1);

    for i := 1 to iLength do
    begin
      sValue1Edit := RightStr(sValue1, i);

      ho2.SetAnswerForValues(PT_ADD, AValueA, AValueB);

      ho1.CopyValues(AValueA);
      ho1.iValue := StrToInt(sValue1Edit);

      hoA.SetAnswerForValues(PT_SUBTRACT, ho2, ho1);

      hoEdit1.CopyValues(ho1);
      hoEdit2.CopyValues(hoA);

      // no 0 as answer nor as values
      if (hoEdit1.iValue = 0) or (hoEdit2.iValue = 0) then
        Continue;

      lst.CreateAndAddNewItem(PT_ADD, hoEdit1, hoEdit2);
    end;
  end;

  procedure _AddFractionOnlyValuesBoth;
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    // remove values: 3 1/2 + 1 1/4 ->  3 + 1
    ClearHelperObjects;

    if (AValueA.eStyle = vsFraction) or (AValueB.eStyle = vsFraction) then
    begin
      ho1.CopyValues(AValueA);
      ho1.ClearFraction;
      ho2.CopyValues(AValueB);
      ho2.ClearFraction;

      if (ho1.iValue > MAX_MULTIPLICATIONTABLE_TOTAL) or (ho2.iValue > MAX_MULTIPLICATIONTABLE_TOTAL) then
        lst.CreateAndAddNewItem(PT_ADD, ho1, ho2);
    end
  end;

  procedure _AddFractionOnlyFractionBoth;
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    // remove values: 3 1/2 + 1 1/4 ->  1/2 + 1/4
    ClearHelperObjects;

    if (AValueA.eStyle = vsFraction) and (AValueB.eStyle = vsFraction) then
    begin
      ho1.CopyValues(AValueA);
      ho1.iValue := 0;
      ho1.iDecimals := 0;
      ho2.CopyValues(AValueB);
      ho2.iValue := 0;
      ho2.iDecimals := 0;

      lst.CreateAndAddNewItem(PT_ADD, ho1, ho2);
    end
  end;

  procedure _AddFractionOnlyFractionRight;
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    ClearHelperObjects;

    // 1 1/8 + 1 5/8 = 2 1/8 +   5/8
    if (AValueA.eStyle = vsFraction) and (AValueB.eStyle = vsFraction) then
      if (AValueA.iValue > 0) and (AValueB.iValue > 0) then
      begin
        hoEdit1.CopyValues(AValueA);
        hoEdit2.CopyValues(AValueB);
        hoEdit2.eStyle := vsNormal;

        // 1 1/2 -> 2 1/2
        ho1.SetAnswerForValues(PT_ADD, AValueA, hoEdit2);

        // 1 3/4 -> 3/4
        ho2.SetAnswerForValues(PT_SUBTRACT, AValueB, hoEdit2);

        lst.CreateAndAddNewItem(PT_ADD, ho1, ho2);
      end;
  end;

  procedure _AddFractionEqualizeDenominators;
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    // unsimplified 3 1/2 + 1 1/4 = 3 2/4 + 1 1/4
    ClearHelperObjects;

    if (AValueA.eStyle = vsFraction) and (AValueB.eStyle = vsFraction) then
      if AValueA.iDenominator <> AValueB.iDenominator then
      begin
        ho1.CopyValues(AValueA);
        ho2.CopyValues(AValueB);

        if TProblemValue.EqualizeDenominators(ho1, ho2) then
          lst.CreateAndAddNewItem(PT_ADD, ho1, ho2);
      end;
  end;

  procedure _AddUnitNoDecimals;
  var
    iCtr: Integer;
    bAdd: Boolean;
  begin
    Assert(INCLUDE_UNITS_REMEDIAL);

    if (AValueA.eStyle = vsUnit) then
      // both must be unitstyle
      Assert(AValueB.eStyle = vsUnit)
    else
      Exit;

    ho1.Clear;
    ho1.CopyValues(AValueA);
    ho2.Clear;
    ho2.CopyValues(AValueB);

    // 3,5m + 45,2cm

    iCtr := 0;
    bAdd := False;
    // 3,5m + 45,2cm -> 350cm + 45,2cm
    while iCtr < 10 do
    begin
      if ho1.iDisplayUnitDecimals > 0 then
        bAdd := ho1.DecUnitSizeToDecimalsDisplayValue(0, VALID_DISTANCE_UNITS, VALID_WEIGHT_UNITS, VALID_VOLUME_UNITS);

      Inc(iCtr);
    end;

    if bAdd then
      lst.CreateAndAddNewItem(PT_ADD, ho1, AValueB);

    iCtr := 0;
    bAdd := False;
    // 3,5m + 45,2cm -> 3,5m + 452mm
    while iCtr < 10 do
    begin
      if ho2.iDisplayUnitDecimals > 0 then
        bAdd := ho2.DecUnitSizeToDecimalsDisplayValue(0, VALID_DISTANCE_UNITS, VALID_WEIGHT_UNITS, VALID_VOLUME_UNITS);

      Inc(iCtr);
    end;

    if bAdd then
      lst.CreateAndAddNewItem(PT_ADD, AValueA, ho2);

    // 3,5m + 45,2cm -> 350cm + 452mm
    if (ho1.iUnitSize <> AValueA.iUnitSize) and (ho2.iUnitSize <> AValueB.iUnitSize) then
      lst.CreateAndAddNewItem(PT_ADD, ho1, ho2);
  end;

  procedure _AddEqualUnitsToHighestUnit;
  begin
    Assert(INCLUDE_UNITS_REMEDIAL);

    // both must be unitstyle
    if (AValueA.eStyle <> vsUnit) or (AValueB.eStyle <> vsUnit) then
      Exit;

    ho1.Clear;
    ho1.CopyValues(AValueA);
    ho2.Clear;
    ho2.CopyValues(AValueB);

    // must be unequal UnitSize
    if (AValueA.iUnitSize > AValueB.iUnitSize) then
    begin
      // 10m + 54cm -> 10m + 0,54m
      ho2.iUnitSize := AValueA.iUnitSize;
      if ho2.IsValid then
        lst.CreateAndAddNewItem(PT_ADD, AValueA, ho2);

    end
    else
      if (AValueA.iUnitSize > AValueB.iUnitSize) then
      begin
        // 54cm + 10m -> 0,54m + 10m
        ho1.iUnitSize := AValueB.iUnitSize;
        if ho1.IsValid then
          lst.CreateAndAddNewItem(PT_ADD, ho1, AValueB);
      end
      else
        // equal sizes, do nothing
        Exit;
  end;

begin
  if PROBLEMVALUE_DEBUGGING then
    Assert(FTempAnswer.SetAnswerForValues(PT_ADD, AValueA, AValueB));

  lst := TProblemList.Create;
  try
    if (not ((AValueA.eStyle = vsFraction) or (AValueB.eStyle = vsFraction)
      or (AValueA.eStyle = vsUnit) or (AValueB.eStyle = vsUnit))) then
    begin
      if raSimpleValuesBoth in FBuilderOptions.setOptionsAdd then
      begin
        ClearHelperObjects;

        sValue1 := IntToStr(AValueA.iValue);
        sValue2 := IntToStr(AValueB.iValue);

        iMinLength := Length(sValue1);
        if Length(sValue1) > Length(sValue2) then
          iMinLength := Length(sValue2)
        else
          iMinLength := Length(sValue1);

        // make lengths equal
        sValue1 := RightStr(sValue1, iMinLength);
        sValue2 := RightStr(sValue2, iMinLength);

        for i := 1 to iMinLength do
        begin
          sValue1Edit := Copy(sValue1, iMinLength - i + 1, 1);
          sValue2Edit := Copy(sValue2, iMinLength - i + 1, 1);

          iValue1 := StrToInt(sValue1Edit) * Power10(i - 1);
          iValue2 := StrToInt(sValue2Edit) * Power10(i - 1);

          hoEdit1.CopyValues(AValueA);
          hoEdit1.iValue := iValue1;

          hoEdit2.CopyValues(AValueB);
          hoEdit2.iValue := iValue2;

          // no 0 as answer nor as values
          if (iValue1 = 0) or (iValue2 = 0) then
            Continue;

          lst.CreateAndAddNewItem(PT_ADD, hoEdit1, hoEdit2);
        end;
      end;

      if raSimpleValuesRight in FBuilderOptions.setOptionsAdd then
        _AddSimpleValuesRight;

      if raSimpleValuesLeft in FBuilderOptions.setOptionsAdd then
        _AddSimpleValuesLeft;

      if raSimpleValuesRandom in FBuilderOptions.setOptionsAdd then
      begin
        i := Random(100);

        if i < 50 then
          _AddSimpleValuesRight
        else
          _AddSimpleValuesLeft;
      end;

      if raEndValuesBoth in FBuilderOptions.setOptionsAdd then
      begin
        ClearHelperObjects;

        sValue1 := IntToStr(AValueA.iValue);
        sValue2 := IntToStr(AValueB.iValue);

        iMinLength := Length(sValue1);
        if Length(sValue1) > Length(sValue2) then
          iMinLength := Length(sValue2)
        else
          iMinLength := Length(sValue1);

        // make lengths equal
        sValue1 := RightStr(sValue1, iMinLength);
        sValue2 := RightStr(sValue2, iMinLength);

        for i := 1 to iMinLength do
        begin
          sValue1Edit := Copy(sValue1, iMinLength - i + 1, MAXINT);
          sValue2Edit := Copy(sValue2, iMinLength - i + 1, MAXINT);

          // no 0 as answer nor as values
          if (sValue1Edit[1] = '0') or (sValue2Edit[1] = '0') then
            Continue;

          iValue1 := StrToInt(sValue1Edit);
          iValue2 := StrToInt(sValue2Edit);

          hoEdit1.CopyValues(AValueA);
          hoEdit1.iValue := iValue1;

          hoEdit2.CopyValues(AValueB);
          hoEdit2.iValue := iValue2;

          // no 0 as answer nor as values
          if (iValue1 = 0) or (iValue2 = 0) then
            Continue;

          lst.CreateAndAddNewItem(PT_ADD, hoEdit1, hoEdit2);
        end;
      end;

      if raEndValuesRight in FBuilderOptions.setOptionsAdd then
        _AddEndValuesRight;

      if raEndValuesLeft in FBuilderOptions.setOptionsAdd then
        _AddEndValuesLeft;

      if raEndValuesRandom in FBuilderOptions.setOptionsAdd then
      begin
        i := Random(100);

        if i < 50 then
          _AddEndValuesRight
        else
          _AddEndValuesLeft;
      end;

      if raSimpleAnswerRight in FBuilderOptions.setOptionsAdd then
        _AddSimpleAnswerRight;

      if raSimpleAnswerLeft in FBuilderOptions.setOptionsAdd then
        _AddSimpleAnswerLeft;

      if raSimpleAnswerRandom in FBuilderOptions.setOptionsAdd then
      begin
        i := Random(100);

        if i < 50 then
          _AddSimpleAnswerRight
        else
          _AddSimpleAnswerLeft;
      end;

      if raEndAnswerRight in FBuilderOptions.setOptionsAdd then
        _AddEndAnswerRight;

      if raEndAnswerLeft in FBuilderOptions.setOptionsAdd then
        _AddEndAnswerLeft;

      if raEndAnswerRandom in FBuilderOptions.setOptionsAdd then
      begin
        i := Random(100);

        if i < 50 then
          _AddEndAnswerRight
        else
          _AddEndAnswerLeft;
      end;
    end;

    if INCLUDE_FRACTIONS_REMEDIAL then
    begin
      if (AValueA.eStyle = vsFraction) or (AValueB.eStyle = vsFraction) then
      begin
        if raFractionOnlyValuesBoth in FBuilderOptions.setOptionsAdd then
          _AddFractionOnlyValuesBoth;
        if raFractionOnlyFractionsBoth in FBuilderOptions.setOptionsAdd then
          _AddFractionOnlyFractionBoth;
        if raFractionOnlyFractionRight in FBuilderOptions.setOptionsAdd then
          _AddFractionOnlyFractionRight;
        if raFractionEqualizeDenominators in FBuilderOptions.setOptionsAdd then
          _AddFractionEqualizeDenominators;
      end;
    end;

    if INCLUDE_UNITS_REMEDIAL then
    begin
      if (AValueA.eStyle = vsUnit) and (AValueB.eStyle = vsUnit) then
      begin
        _AddUnitNoDecimals;
        _AddEqualUnitsToHighestUnit;
      end;
    end;

    AddProblemList(lst);

  finally
    lst.Free;
  end;
end;

procedure TRemedialProblemsBuilder.BuildSubtractProblems(
  const AValueA, AValueB: TProblemValue; const AnswerUnitSize: TPvUnitRange);
var
  sValue1, sValue2: string;
  lst: TProblemList;

  procedure _SubtractSimpleValues(const pvASub, pvBSub: TProblemValue);
  var
    i, iLength: Integer;
    sValue2Edit: string;
    iValue2: Integer;
  begin
    ClearHelperObjects;

    if PROBLEMVALUE_DEBUGGING then
    try
      Assert(ProblemIsValid(PT_SUBTRACT, pvASub, pvBSub));
    except
      // Halt in IDE
    end;

    if not ProblemIsValid(PT_SUBTRACT, pvASub, pvBSub) then
      Exit;

    sValue1 := IntToStr(pvASub.iValue);
    sValue2 := IntToStr(pvBSub.iValue);

    iLength := Length(sValue2);

    // make sure sValue2 is not larger than sValue1
    if Length(sValue2) > Length(sValue1) then
    begin
      iLength := Length(sValue1);
      sValue2 := RightStr(sValue2, iLength);
    end;

    for i := 1 to iLength do
    begin
      sValue2Edit := Copy(sValue2, iLength - i + 1, 1);

      iValue2 := StrToInt(sValue2Edit) * Power10(i - 1);

      hoEdit1.CopyValues(pvASub);

      hoEdit2.CopyValues(pvBSub);
      hoEdit2.iValue := iValue2;

      // no 0 as answer nor as values
      if iValue2 = 0 then
        Continue;

      if PROBLEMVALUE_DEBUGGING then
      try
        Assert(hoEdit1.iValue <> 0);
        Assert(hoEdit2.iValue <> 0);

        Assert(ProblemIsValid(PT_SUBTRACT, hoEdit1, hoEdit2));
      except
      end;

      lst.CreateAndAddNewItem(PT_SUBTRACT, hoEdit1, hoEdit2);
    end;
  end;

  procedure _SubtractEndValues(const pvASub, pvBSub: TProblemValue);
  var
    i, iLength: Integer;
    sValue2Edit: string;
    iValue2: Integer;
  begin
    ClearHelperObjects;

    if PROBLEMVALUE_DEBUGGING then
    try
      Assert(ProblemIsValid(PT_SUBTRACT, pvASub, pvBSub));
    except
      // Halt in IDE
    end;

    if not ProblemIsValid(PT_SUBTRACT, pvASub, pvBSub) then
      Exit;

    sValue1 := IntToStr(pvASub.iValue);
    sValue2 := IntToStr(pvBSub.iValue);

    iLength := Length(sValue2);

    // make sure sValue2 is not larger than sValue1
    if Length(sValue2) > Length(sValue1) then
    begin
      iLength := Length(sValue1);
      sValue2 := RightStr(sValue2, iLength);
    end;

    for i := 1 to iLength do
    begin
      sValue2Edit := Copy(sValue2, iLength - i + 1, MAXINT);

      // no 0 as answer nor as values
      if (sValue2Edit[1] = '0') then
        Continue;

      iValue2 := StrToInt(sValue2Edit);

      hoEdit1.CopyValues(pvASub);

      hoEdit2.CopyValues(pvBSub);
      hoEdit2.iValue := iValue2;

      // no 0 as answer nor as values
      if (hoEdit1.iValue = 0) or (iValue2 = 0) then
        Continue;

      if PROBLEMVALUE_DEBUGGING then
      try
        Assert(hoEdit1.iValue <> 0);
        Assert(hoEdit2.iValue <> 0);

        Assert(ProblemIsValid(PT_SUBTRACT, hoEdit1, hoEdit2));
      except
      end;

      lst.CreateAndAddNewItem(PT_SUBTRACT, hoEdit1, hoEdit2);
    end;
  end;

  procedure _SubtractSimpleAnswer(const pvASub, pvBSub: TProblemValue);
  var
    i, iLength: Integer;
    sValue1Edit, sValue2Edit: string;
    iValue2: Integer;
  begin
    ClearHelperObjects;

    if PROBLEMVALUE_DEBUGGING then
    try
      Assert(ProblemIsValid(PT_SUBTRACT, pvASub, pvBSub));
    except
      // Halt in IDE
    end;

    if not ProblemIsValid(PT_SUBTRACT, pvASub, pvBSub) then
      Exit;

    sValue1 := IntToStr(pvASub.iValue);
    sValue2 := IntToStr(pvBSub.iValue);

    if Length(sValue1) < Length(sValue2) then
    begin
      sValue2 := RightStr(sValue2, Length(sValue1));
    end;

    iLength := Length(sValue2);

    for i := 1 to iLength do
    begin
      sValue1Edit := sValue1;
      sValue2Edit := sValue2;
      sValue2Edit := sValue2Edit[iLength + 1 - i];

      iValue2 := StrToInt(sValue2Edit) * Power10(i - 1);

      hoEdit2.CopyValues(pvBSub);
      hoEdit2.iValue := iValue2;

      // well, we have the original problem, FTempAnswer gets the original answer
      FTempAnswer.SetAnswerForValues(PT_SUBTRACT, pvASub, pvBSub);

      // ...the new AValueA value is made from
      // the original answer plus the edited AValueB-value
      if not hoEdit1.SetAnswerForValues(PT_ADD, FTempAnswer, hoEdit2) then
        Continue;

      // ...if this new combination is not valid ( answer < 0 ) then we
      // skip this problem
      if not FTempAnswer.SetAnswerForValues(PT_SUBTRACT, hoEdit1, hoEdit2) then
        Continue;

      // no 0 as answer nor as values
      if iValue2 = 0 then
        Continue;

      if PROBLEMVALUE_DEBUGGING then
      try
        Assert(hoEdit1.iValue <> 0);
        Assert(hoEdit2.iValue <> 0);

        Assert(ProblemIsValid(PT_SUBTRACT, hoEdit1, hoEdit2));
      except
      end;

      lst.CreateAndAddNewItem(PT_SUBTRACT, hoEdit1, hoEdit2);
    end;
  end;

  procedure _SubtractEndAnswer(const pvASub, pvBSub: TProblemValue);
  var
    i, iLength: Integer;
    sValue2Edit: string;
  begin
    ClearHelperObjects;

    if PROBLEMVALUE_DEBUGGING then
    try
      Assert(ProblemIsValid(PT_SUBTRACT, pvASub, pvBSub));
    except
      // Halt in IDE
    end;

    if not ProblemIsValid(PT_SUBTRACT, pvASub, pvBSub) then
      Exit;

    sValue1 := IntToStr(pvASub.iValue);
    sValue2 := IntToStr(pvBSub.iValue);

    if Length(sValue1) < Length(sValue2) then
      sValue2 := RightStr(sValue2, Length(sValue1));

    iLength := Length(sValue2);

    for i := 1 to iLength do
    begin
      sValue2Edit := RightStr(sValue2, i);

      ho1.SetAnswerForValues(PT_SUBTRACT, pvASub, pvBSub);

      ho2.CopyValues(pvBSub);
      ho2.iValue := StrToInt(sValue2Edit);

      hoA.SetAnswerForValues(PT_ADD, ho1, ho2);

      hoEdit1.CopyValues(hoA);
      hoEdit2.CopyValues(ho2);

      // no 0 as answer nor as values
      if (hoEdit1.iValue = 0) or (hoEdit2.iValue = 0) then
        Continue;

      if PROBLEMVALUE_DEBUGGING then
      try
        Assert(hoEdit1.iValue <> 0);
        Assert(hoEdit2.iValue <> 0);

        Assert(ProblemIsValid(PT_SUBTRACT, hoEdit1, hoEdit2));
      except
      end;

      lst.CreateAndAddNewItem(PT_SUBTRACT, hoEdit1, hoEdit2);
    end;
  end;

  procedure _SubtractFractionMoveToB(const pvASub, pvBSub: TProblemValue);
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    // move fraction part to B: 3 1/8 - 1 5/8 = 3 - 1 4/8
    ClearHelperObjects;

    if (pvASub.eStyle = vsFraction) and (pvBSub.eStyle = vsFraction) then
    begin
      ho1.CopyValues(pvASub);
      ho1.iValue := 0;
      ho1.iDecimals := 0;
      ho2.CopyValues(pvBSub);

      // 1 5/8 - 1/8 = 1 1/2
      hoA.SetAnswerForValues(PT_SUBTRACT, ho2, ho1);

      // 3 1/8 - 1/8 = 3
      hoEdit1.SetAnswerForValues(PT_SUBTRACT, pvASub, ho1);

      hoEdit2.CopyValues(hoA);

      // unsimplify hoEdit2, this the point of this remedial problem
      // 1 1/2 -> 1 4/8
      ho1.Clear;
      ho1.CopyValues(pvASub);
      TProblemValue.EqualizeDenominators(ho1, hoEdit2);

      // 3 - 1 4/8
      lst.CreateAndAddNewItem(PT_SUBTRACT, hoEdit1, hoEdit2);
    end;
  end;

  procedure _SubtractFractionEqualize(const pvASub, pvBSub: TProblemValue);
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    // unsimplified 3 1/2 - 1 1/4 = 3 2/4 - 1 1/4
    ClearHelperObjects;

    if (pvASub.eStyle = vsFraction) and (pvBSub.eStyle = vsFraction) then
      if pvASub.iDenominator <> pvBSub.iDenominator then
      begin
        ho1.CopyValues(pvASub);
        ho2.CopyValues(pvBSub);

        if TProblemValue.EqualizeDenominators(ho1, ho2) then
          lst.CreateAndAddNewItem(PT_SUBTRACT, ho1, ho2);
      end;
  end;

  procedure _SubtractFractionRemoveRightValue(const pvASub, pvBSub: TProblemValue);
  var
    bResult: Boolean;
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    ClearHelperObjects;

    // 2 3/4 - 1 1/2 = 1 3/4 -   1/2
    if pvBSub.eStyle = vsFraction then
      if (pvASub.iValue > 0) and (pvBSub.iValue > 0) then
      begin
        hoEdit1.CopyValues(pvASub);
        hoEdit2.CopyValues(pvBSub);
        hoEdit2.eStyle := vsNormal;

        // 2 3/4 -> 1 3/4
        bResult := ho1.SetAnswerForValues(PT_SUBTRACT, pvASub, hoEdit2);
        if not bResult then
        begin
          // should not happen
          if PROBLEMVALUE_DEBUGGING then
            Assert(False);

          Exit;
        end;

        // 1 1/2 -> 1/2
        bResult := ho2.SetAnswerForValues(PT_SUBTRACT, pvBSub, hoEdit2);
        if not bResult then
        begin
          // should not happen
          if PROBLEMVALUE_DEBUGGING then
            Assert(False);

          Exit;
        end;

        // check
        hoEdit1.Clear;
        if PROBLEMVALUE_DEBUGGING then
          Assert(hoEdit1.SetAnswerForValues(PT_SUBTRACT, ho1, ho2));

        // try to equalize fraction parts, because this is the point
        // of this remedial problem
        TProblemValue.EqualizeDenominators(ho1, ho2);
        lst.CreateAndAddNewItem(PT_SUBTRACT, ho1, ho2);
      end;
  end;

  procedure _SubtractUnitEqualSizes;
  begin
    Assert(INCLUDE_UNITS_REMEDIAL);

    // both must be unitstyle
    if (AValueA.eStyle <> vsUnit) or (AValueB.eStyle <> vsUnit) then
      Exit;

    ho1.Clear;
    ho1.CopyValues(AValueA);
    ho2.Clear;
    ho2.CopyValues(AValueB);

    // must be unequal UnitSize
    if (AValueA.iUnitSize <> AValueB.iUnitSize) then
    begin
      // 10m - 54cm -> 10m - 0,54m
      ho2.iUnitSize := AValueA.iUnitSize;
      if ho2.IsValid then
        lst.CreateAndAddNewItem(PT_SUBTRACT, AValueA, ho2);

      // 10m - 54cm -> 1000cm - 54cm
      ho1.iUnitSize := AValueB.iUnitSize;
      if ho1.IsValid then
        lst.CreateAndAddNewItem(PT_SUBTRACT, ho1, AValueB);
    end;

    if (AValueA.iUnitSize <> AnswerUnitSize) or (AValueB.iUnitSize <> AnswerUnitSize) then
    begin
      // 10m - 54cm = 9936mm -> 10000mm - 540mm
      ho1.iUnitSize := AnswerUnitSize;
      ho2.iUnitSize := AnswerUnitSize;
      if ho1.IsValid and ho2.IsValid then
        lst.CreateAndAddNewItem(PT_SUBTRACT, ho1, ho2);
    end;
  end;

  procedure _SubtractUnitNoDecimals;
  var
    iCtr: Integer;
    bAdd: Boolean;
  begin
    Assert(INCLUDE_UNITS_REMEDIAL);

    if (AValueA.eStyle = vsUnit) then
      // both must be unitstyle
      Assert(AValueB.eStyle = vsUnit)
    else
      Exit;

    ho1.Clear;
    ho1.CopyValues(AValueA);
    ho2.Clear;
    ho2.CopyValues(AValueB);

    // 3,5m - 45,2cm

    iCtr := 0;
    bAdd := False;
    // 3,5m - 45,2cm -> 350cm - 45,2cm
    while iCtr < 10 do
    begin
      if ho1.iDisplayUnitDecimals > 0 then
        bAdd := ho1.DecUnitSizeToDecimalsDisplayValue(0, VALID_DISTANCE_UNITS, VALID_WEIGHT_UNITS, VALID_VOLUME_UNITS);

      Inc(iCtr);
    end;

    if bAdd then
      lst.CreateAndAddNewItem(PT_SUBTRACT, ho1, AValueB);

    iCtr := 0;
    bAdd := False;
    // 3,5m - 45,2cm -> 3,5m - 452mm
    while iCtr < 10 do
    begin
      if ho2.iDisplayUnitDecimals > 0 then
        bAdd := ho2.DecUnitSizeToDecimalsDisplayValue(0, VALID_DISTANCE_UNITS, VALID_WEIGHT_UNITS, VALID_VOLUME_UNITS);

      Inc(iCtr);
    end;

    if bAdd then
      lst.CreateAndAddNewItem(PT_SUBTRACT, AValueA, ho2);

    // 3,5m - 45,2cm -> 350cm - 452mm
    if (ho1.iUnitSize <> AValueA.iUnitSize) and (ho2.iUnitSize <> AValueB.iUnitSize) then
      lst.CreateAndAddNewItem(PT_SUBTRACT, ho1, ho2);
  end;

begin
  if PROBLEMVALUE_DEBUGGING then
  try
    Assert(ProblemIsValid(PT_SUBTRACT, AValueA, AValueB));
  except
    // Halt in IDE
  end;

  if not ProblemIsValid(PT_SUBTRACT, AValueA, AValueB) then
    Exit;

  FSourceAnswer.SetWritable;
  FSourceAnswer.Clear;
  FSourceAnswer.SetAnswerForValues(PT_SUBTRACT, AValueA, AValueB);
  FSourceAnswer.SetReadOnly;

  lst := TProblemList.Create;
  try
    if (not ((AValueA.eStyle = vsFraction) or (AValueB.eStyle = vsFraction) or
      (AValueA.eStyle = vsUnit) or (AValueB.eStyle = vsUnit))) then
    begin
      if rsSimpleValues in FBuilderOptions.setOptionsSubtract then
        _SubtractSimpleValues(AValueA, AValueB);

      if rsSimpleValuesReversed in FBuilderOptions.setOptionsSubtract then
        _SubtractSimpleValues(AValueA, FSourceAnswer);

      if rsTrailingValues in FBuilderOptions.setOptionsSubtract then
        _SubtractEndValues(AValueA, AValueB);

      if rsTrailingValuesReversed in FBuilderOptions.setOptionsSubtract then
        _SubtractEndValues(AValueA, FSourceAnswer);

      if rsSimpleAnswer in FBuilderOptions.setOptionsSubtract then
        _SubtractSimpleAnswer(AValueA, AValueB);

      if rsSimpleAnswerReversed in FBuilderOptions.setOptionsSubtract then
        _SubtractSimpleAnswer(AValueA, FSourceAnswer);

      if rsTrailingAnswerValue in FBuilderOptions.setOptionsSubtract then
        _SubtractEndAnswer(AValueA, AValueB);

      if rsTrailingAnswerValueReversed in FBuilderOptions.setOptionsSubtract then
        _SubtractEndAnswer(AValueA, FSourceAnswer);
    end;

    if rsProblemReversed in FBuilderOptions.setOptionsSubtract then
      lst.CreateAndAddNewItem(PT_SUBTRACT, AValueA, FSourceAnswer);

    //
    if INCLUDE_FRACTIONS_REMEDIAL then
    begin
      if (AValueA.eStyle = vsFraction) or (AValueB.eStyle = vsFraction) then
      begin
        // A - B = Answer
        if rsFractionRemoveRightValue in FBuilderOptions.setOptionsSubtract then
          _SubtractFractionRemoveRightValue(AValueA, AValueB);
        if rsFractionMoveToRight in FBuilderOptions.setOptionsSubtract then
          _SubtractFractionMoveToB(AValueA, AValueB);
        if rsFractionEqualize in FBuilderOptions.setOptionsSubtract then
          _SubtractFractionEqualize(AValueA, AValueB);

        // not yet complete, skip for now
        if False then
        begin
          // and now reversed: A - Answer = B
          _SubtractFractionMoveToB(AValueA, FSourceAnswer);
          _SubtractFractionEqualize(AValueA, FSourceAnswer);
          _SubtractFractionRemoveRightValue(AValueA, FSourceAnswer);
        end;
      end;
    end;

    if INCLUDE_UNITS_REMEDIAL then
    begin
      if (AValueA.eStyle = vsUnit) or (AValueB.eStyle = vsUnit) then
      begin
        _SubtractUnitEqualSizes;
        _SubtractUnitNoDecimals;
      end;
    end;

    AddProblemList(lst);
  finally
    lst.Free;
  end;
end;

procedure TRemedialProblemsBuilder.BuildMultiplyProblems(
  const AValueA, AValueB: TProblemValue; const AnswerUnitSize: TPvUnitRange);
var
  sValue1, sValue2: string;
  lst: TProblemList;

  procedure _MultiplySimpleValuesBoth;
  var
    i, iLength: Integer;
    sValue1Edit, sValue2Edit: string;
    iValue1, iValue2: Integer;
  begin
    ClearHelperObjects;

    sValue1 := IntToStr(AValueA.iValue);
    sValue2 := IntToStr(AValueB.iValue);

    iLength := Length(sValue2);
    if Length(sValue1) < iLength then
      iLength := Length(sValue1);

    for i := 1 to iLength do
    begin
      sValue1Edit := Copy(sValue1, iLength - i + 1, 1);
      sValue2Edit := Copy(sValue2, iLength - i + 1, 1);

      iValue1 := StrToInt(sValue1Edit) * Power10(i - 1);
      iValue2 := StrToInt(sValue2Edit) * Power10(i - 1);

      hoEdit1.CopyValues(AValueA);
      hoEdit1.iValue := iValue1;

      hoEdit2.CopyValues(AValueB);
      hoEdit2.iValue := iValue2;

      // no 0 as answer nor as values
      if (iValue1 = 0) or (iValue2 = 0) then
        Continue;

      if PROBLEMVALUE_DEBUGGING then
      try
        Assert(hoEdit1.iValue <> 0);
        Assert(hoEdit2.iValue <> 0);

        Assert(ProblemIsValid(PT_MULTIPLY, hoEdit1, hoEdit2));
      except
      end;

      lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);
    end;
  end;

  procedure _MultiplySimpleValuesRight;
  var
    i, iLength: Integer;
    sValue2Edit: string;
    iValue2: Integer;
  begin
    ClearHelperObjects;

    sValue1 := IntToStr(AValueA.iValue);
    sValue2 := IntToStr(AValueB.iValue);

    iLength := Length(sValue2);

    for i := 1 to iLength do
    begin
      sValue2Edit := Copy(sValue2, iLength - i + 1, 1);

      iValue2 := StrToInt(sValue2Edit) * Power10(i - 1);

      hoEdit1.CopyValues(AValueA);

      hoEdit2.CopyValues(AValueB);
      hoEdit2.iValue := iValue2;

      // no 0 as answer nor as values
      if iValue2 = 0 then
        Continue;

      if PROBLEMVALUE_DEBUGGING then
      try
        Assert(hoEdit1.iValue <> 0);
        Assert(hoEdit2.iValue <> 0);

        Assert(ProblemIsValid(PT_MULTIPLY, hoEdit1, hoEdit2));
      except
      end;

      lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);
    end;
  end;

  procedure _MultiplySimpleValuesLeft;
  var
    i, iLength: Integer;
    sValue1Edit: string;
    iValue1: Integer;
  begin
    ClearHelperObjects;

    sValue1 := IntToStr(AValueA.iValue);
    sValue2 := IntToStr(AValueB.iValue);

    iLength := Length(sValue1);

    for i := 1 to iLength do
    begin
      sValue1Edit := Copy(sValue1, iLength - i + 1, 1);

      iValue1 := StrToInt(sValue1Edit) * Power10(i - 1);

      hoEdit1.CopyValues(AValueA);
      hoEdit1.iValue := iValue1;

      hoEdit2.CopyValues(AValueB);

      // no 0 as answer nor as values
      if iValue1 = 0 then
        Continue;

      if PROBLEMVALUE_DEBUGGING then
      try
        Assert(hoEdit1.iValue <> 0);
        Assert(hoEdit2.iValue <> 0);

        Assert(ProblemIsValid(PT_MULTIPLY, hoEdit1, hoEdit2));
      except
      end;

      lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);
    end;
  end;

  procedure _MultiplyEndValuesBoth;
  var
    i, iLength: Integer;
    sValue1Edit, sValue2Edit: string;
    iValue1, iValue2: Integer;
  begin
    ClearHelperObjects;

    sValue1 := IntToStr(AValueA.iValue);
    sValue2 := IntToStr(AValueB.iValue);

    iLength := Length(sValue2);
    if Length(sValue1) < iLength then
      iLength := Length(sValue1);

    for i := 1 to iLength do
    begin
      sValue1Edit := Copy(sValue1, iLength - i + 1, MAXINT);
      sValue2Edit := Copy(sValue2, iLength - i + 1, MAXINT);

      // no 0 as answer nor as values
      if (sValue1Edit[1] = '0') then
        Continue;
      if (sValue2Edit[1] = '0') then
        Continue;

      iValue1 := StrToInt(sValue1Edit);
      iValue2 := StrToInt(sValue2Edit);

      hoEdit1.CopyValues(AValueA);
      hoEdit1.iValue := iValue1;

      hoEdit2.CopyValues(AValueB);
      hoEdit2.iValue := iValue2;

      // no 0 as answer nor as values
      if (iValue1 = 0) or (iValue2 = 0) then
        Continue;

      if PROBLEMVALUE_DEBUGGING then
      try
        Assert(hoEdit1.iValue <> 0);
        Assert(hoEdit2.iValue <> 0);

        Assert(ProblemIsValid(PT_MULTIPLY, hoEdit1, hoEdit2));
      except
      end;

      lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);
    end;
  end;

  procedure _MultiplyEndValuesRight;
  var
    i, iLength: Integer;
    sValue2Edit: string;
    iValue2: Integer;
  begin
    ClearHelperObjects;

    sValue1 := IntToStr(AValueA.iValue);
    sValue2 := IntToStr(AValueB.iValue);

    iLength := Length(sValue2);

    for i := 1 to iLength do
    begin
      sValue2Edit := Copy(sValue2, iLength - i + 1, MAXINT);

      // no 0 as answer nor as values
      if (sValue2Edit[1] = '0') then
        Continue;

      iValue2 := StrToInt(sValue2Edit);

      hoEdit1.CopyValues(AValueA);

      hoEdit2.CopyValues(AValueB);
      hoEdit2.iValue := iValue2;

      // no 0 as answer nor as values
      if (hoEdit1.iValue = 0) or (iValue2 = 0) then
        Continue;

      if PROBLEMVALUE_DEBUGGING then
      try
        Assert(hoEdit1.iValue <> 0);
        Assert(hoEdit2.iValue <> 0);

        Assert(ProblemIsValid(PT_MULTIPLY, hoEdit1, hoEdit2));
      except
      end;

      lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);
    end;
  end;

  procedure _MultiplyEndValuesLeft;
  var
    i, iLength: Integer;
    sValue1Edit: string;
    iValue1: Integer;
  begin
    ClearHelperObjects;

    sValue1 := IntToStr(AValueA.iValue);
    sValue2 := IntToStr(AValueB.iValue);

    iLength := Length(sValue1);

    for i := 1 to iLength do
    begin
      sValue1Edit := Copy(sValue1, iLength - i + 1, MAXINT);

      // no 0 as answer nor as values
      Assert(Length(sValue1Edit) >= 1, sValue1 + ' ' + sValue1Edit + ' ' + IntToStr(i) + ' ' + IntToStr(iLength));

      if (sValue1Edit[1] = '0') then
        Continue;

      iValue1 := StrToInt(sValue1Edit);

      hoEdit1.CopyValues(AValueA);
      hoEdit1.iValue := iValue1;

      hoEdit2.CopyValues(AValueB);

      // no 0 as answer nor as values
      if (iValue1 = 0) or (hoEdit2.iValue = 0) then
        Continue;

      if PROBLEMVALUE_DEBUGGING then
      try
        Assert(hoEdit1.iValue <> 0);
        Assert(hoEdit2.iValue <> 0);

        Assert(ProblemIsValid(PT_MULTIPLY, hoEdit1, hoEdit2));
      except
      end;

      lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);
    end;
  end;

  procedure _MultiplyFractionOnlyFractionA;
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    // 3 1/2 * 1 1/4 -> 1/2 * 1 1/4
    ClearHelperObjects;

    if AValueA.eStyle = vsFraction then
    begin
      hoEdit1.CopyValues(AValueA);
      hoEdit1.iValue := 0;
      hoEdit1.iDecimals := 0;
      hoEdit2.CopyValues(AValueB);

      lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);
    end;
  end;

  procedure _MultiplyFractionOnlyFractionB;
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    // 3 1/2 * 1 1/4 -> 3 1/2 * 1/4
    ClearHelperObjects;

    if AValueB.eStyle = vsFraction then
    begin
      hoEdit1.CopyValues(AValueA);
      hoEdit2.CopyValues(AValueB);
      hoEdit2.iValue := 0;
      hoEdit2.iDecimals := 0;

      lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);
    end;
  end;

  procedure _MultiplyFractionOnlyFractionBoth;
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    // 3 1/2 * 1 1/4 -> 1/2 * 1/4
    ClearHelperObjects;

    if (AValueA.eStyle = vsFraction) and (AValueB.eStyle = vsFraction) then
    begin
      hoEdit1.CopyValues(AValueA);
      hoEdit1.iValue := 0;
      hoEdit1.iDecimals := 0;
      hoEdit2.CopyValues(AValueB);
      hoEdit2.iValue := 0;
      hoEdit2.iDecimals := 0;

      lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);
    end;
  end;

  procedure _MultiplyFractionOnlyValueA;
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    // 3 1/2 * 1 1/4 -> 1/2 * 1 1/4
    ClearHelperObjects;

    if AValueA.eStyle = vsFraction then
    begin
      hoEdit1.CopyValues(AValueA);
      hoEdit1.ClearFraction;
      hoEdit2.CopyValues(AValueB);

      lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);
    end;
  end;

  procedure _MultiplyFractionOnlyValueB;
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    // 3 1/2 * 1 1/4 -> 3 1/2 * 1/4
    ClearHelperObjects;

    if AValueB.eStyle = vsFraction then
    begin
      hoEdit1.CopyValues(AValueA);
      hoEdit2.CopyValues(AValueB);
      hoEdit2.ClearFraction;

      lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);
    end;
  end;

  procedure _MultiplyFractionOnlyValueBoth;
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    // 3 1/2 * 1 1/4 -> 1/2 * 1/4
    ClearHelperObjects;

    if (AValueA.eStyle = vsFraction) and (AValueB.eStyle = vsFraction) then
    begin
      hoEdit1.CopyValues(AValueA);
      hoEdit1.ClearFraction;
      hoEdit2.CopyValues(AValueB);
      hoEdit2.ClearFraction;

      lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);
    end;
  end;

  procedure _MultiplyFractionSimplifyNumerators;
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    ClearHelperObjects;

    // 5 1|2 * 1 3|4 ->  5 1|2 * 1 1|4
    if (AValueA.eStyle = vsFraction) and (AValueA.iNumerator > 1) then
    begin
      hoEdit1.CopyValues(AValueA);
      hoEdit1.iNumerator := 1;

      lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, AValueB);
    end;
    if (AValueB.eStyle = vsFraction) and (AValueB.iNumerator > 1) then
    begin
      hoEdit2.CopyValues(AValueB);
      hoEdit2.iNumerator := 1;

      lst.CreateAndAddNewItem(PT_MULTIPLY, AValueA, hoEdit2);
    end;
  end;

    // 15 1|7 * 3 1|7 = 106|7 * 22|7 = 106*22|7*7
    // -> add 160*22 and 7*7
  procedure _MultiplyFractionDenAndNum(const pvASub, pvBSub: TProblemValue);
  var
    iValueA, iValueB: TProblemInteger;
    bValid: Boolean;
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    ClearHelperObjects;

    // multiply numerators: 106*22

    if pvASub.eStyle = vsFraction then
      // 15 1|7 = 7*15+1 |7 = 106|7 => use 106
      iValueA := pvASub.iNumerator + (pvASub.iValue * pvASub.iDenominator)
    else
      iValueA := pvASub.iValue;

    if pvBSub.eStyle = vsFraction then
      // 3 1|7 = 22|7 => use 22
      iValueB := pvBSub.iNumerator + (pvBSub.iValue * pvBSub.iDenominator)
    else
      iValueB := pvBSub.iValue;

    hoEdit1.iValue := iValueA;
    hoEdit2.iValue := iValueB;
    // 106*22
    if (iValueA > MAX_MULTIPLICATIONTABLE) or (iValueB > MAX_MULTIPLICATIONTABLE) then
      if (iValueA <> 1) and (iValueB <> 1) then
        lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);

    bValid := ho1.SetAnswerForValues(PT_MULTIPLY, hoEdit1, hoEdit2);
    if PROBLEMVALUE_DEBUGGING then
      Assert(bValid);

    // multiply denominators: 7*7

    if pvASub.eStyle = vsFraction then
      // 15 1|7 = 7*15+1 |7 = 106|7 => use 7
      iValueA := pvASub.iDenominator
    else
      iValueA := 1; // no fraction, denominator is 1

    if pvBSub.eStyle = vsFraction then
      // 3 1|7 = 22|7 => use 7
      iValueB := pvBSub.iDenominator
    else
      iValueB := 1; // no fraction, denominator is 1

    hoEdit1.iValue := iValueA;
    hoEdit2.iValue := iValueB;
    // 7*7
    if (iValueA > MAX_MULTIPLICATIONTABLE) or (iValueB > MAX_MULTIPLICATIONTABLE) then
      if (iValueA <> 1) and (iValueB <> 1) then
        lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);

    bValid := ho2.SetAnswerForValues(PT_MULTIPLY, hoEdit1, hoEdit2);
    if PROBLEMVALUE_DEBUGGING then
      Assert(bValid);

    // 106*22|7*7 =  = etc.. =the correct answer for this problem
    if (ho1.iValue > MAX_MULTIPLICATIONTABLE) or (ho2.iValue > MAX_MULTIPLICATIONTABLE) then
      lst.CreateAndAddNewItem(PT_DIVIDE, ho1, ho2);
  end;

  procedure _MultiplyUnitNoDecimals;
  var
    iCtr: Integer;
    bAdd: Boolean;
  begin
    Assert(INCLUDE_UNITS_REMEDIAL);

    if (AValueA.eStyle <> vsUnit) and (AValueB.eStyle <> vsUnit) then
      Exit;

    ho1.Clear;
    ho1.CopyValues(AValueA);
    ho2.Clear;
    ho2.CopyValues(AValueB);

    if AValueA.eStyle = vsUnit then
    begin
      // 3,5m * 45

      iCtr := 0;
      bAdd := False;
      // 3,5m * 45 -> 350cm * 45
      while iCtr < 10 do
      begin
        if ho1.iDisplayUnitDecimals > 0 then
          bAdd := ho1.DecUnitSizeToDecimalsDisplayValue(0, VALID_DISTANCE_UNITS, VALID_WEIGHT_UNITS, VALID_VOLUME_UNITS);

        Inc(iCtr);
      end;

      if bAdd then
        lst.CreateAndAddNewItem(PT_MULTIPLY, ho1, AValueB);
    end;

    if AValueB.eStyle = vsUnit then
    begin
      // 3 * 45,2mm

      iCtr := 0;
      bAdd := False;
      // 3 * 45,2cm -> 3 * 452mm
      while iCtr < 10 do
      begin
        if ho2.iDisplayUnitDecimals > 0 then
          bAdd := ho2.DecUnitSizeToDecimalsDisplayValue(0, VALID_DISTANCE_UNITS, VALID_WEIGHT_UNITS, VALID_VOLUME_UNITS);

        Inc(iCtr);
      end;

      if bAdd then
        lst.CreateAndAddNewItem(PT_MULTIPLY, AValueA, ho2);
    end;
  end;

begin
  if PROBLEMVALUE_DEBUGGING then
  try
    Assert(ProblemIsValid(PT_MULTIPLY, AValueA, AValueB));
  except
    // Halt in IDE
  end;

  if not ProblemIsValid(PT_MULTIPLY, AValueA, AValueB) then
    Exit;

  FSourceAnswer.SetWritable;
  FSourceAnswer.Clear;
  FSourceAnswer.SetAnswerForValues(PT_MULTIPLY, AValueA, AValueB);
  FSourceAnswer.SetReadOnly;

  lst := TProblemList.Create;
  try
    if (not ((AValueA.eStyle = vsFraction) or (AValueB.eStyle = vsFraction) or
      (AValueA.eStyle = vsUnit) or (AValueB.eStyle = vsUnit))) then
    begin
      if rmSimpleValuesBoth in FBuilderOptions.setOptionsMultiply then
        _MultiplySimpleValuesBoth;

      if rmSimpleValuesLeft in FBuilderOptions.setOptionsMultiply then
        _MultiplySimpleValuesLeft;

      if rmSimpleValuesRight in FBuilderOptions.setOptionsMultiply then
        _MultiplySimpleValuesRight;

      if rmSimpleValuesRandom in FBuilderOptions.setOptionsMultiply then
      begin
        if Random(100) < 50 then
          _MultiplySimpleValuesLeft
        else
          _MultiplySimpleValuesRight;
      end;

      if rmEndValuesBoth in FBuilderOptions.setOptionsMultiply then
        _MultiplyEndValuesBoth;

      if rmEndValuesLeft in FBuilderOptions.setOptionsMultiply then
        _MultiplyEndValuesLeft;

      if rmEndValuesRight in FBuilderOptions.setOptionsMultiply then
        _MultiplyEndValuesRight;

      if rmEndValuesRandom in FBuilderOptions.setOptionsMultiply then
      begin
        if Random(100) < 50 then
          _MultiplyEndValuesLeft
        else
          _MultiplyEndValuesRight;
      end;
    end;

    if INCLUDE_FRACTIONS_REMEDIAL then
      if (AValueA.eStyle = vsFraction) or (AValueB.eStyle = vsFraction) then
      begin
        if rmFractionOnlyFractionBoth in FBuilderOptions.setOptionsMultiply then
          _MultiplyFractionOnlyFractionBoth;
        if rmFractionOnlyFractionA in FBuilderOptions.setOptionsMultiply then
          _MultiplyFractionOnlyFractionA;
        if rmFractionOnlyFractionB in FBuilderOptions.setOptionsMultiply then
          _MultiplyFractionOnlyFractionB;
        if rmFractionOnlyFractionRandom in FBuilderOptions.setOptionsMultiply then
        begin
          if Random(100) < 50 then
            _MultiplyFractionOnlyFractionA
          else
            _MultiplyFractionOnlyFractionB;
        end;

        if rmFractionOnlyValueBoth in FBuilderOptions.setOptionsMultiply then
          _MultiplyFractionOnlyValueBoth;
        if rmFractionOnlyValueA in FBuilderOptions.setOptionsMultiply then
          _MultiplyFractionOnlyValueA;
        if rmFractionOnlyValueB in FBuilderOptions.setOptionsMultiply then
          _MultiplyFractionOnlyValueB;
        if rmFractionOnlyValueRandom in FBuilderOptions.setOptionsMultiply then
        begin
          if Random(100) < 50 then
            _MultiplyFractionOnlyValueA
          else
            _MultiplyFractionOnlyValueB;
        end;

        if rmFractionSimplifyNumerators in FBuilderOptions.setOptionsMultiply then
          _MultiplyFractionSimplifyNumerators;
        if rmFractionDenAndNum in FBuilderOptions.setOptionsMultiply then
          _MultiplyFractionDenAndNum(AValueA, AValueB);
      end;

    if INCLUDE_UNITS_REMEDIAL then
      if (AValueA.eStyle = vsUnit) or (AValueB.eStyle = vsUnit) then
      begin
        _MultiplyUnitNoDecimals;
      end;

    AddProblemList(lst);
  finally
    lst.Free;
  end;
end;

procedure TRemedialProblemsBuilder.BuildDivideProblems(
  const AValueA, AValueB: TProblemValue; const AnswerUnitSize: TPvUnitRange);
var
  sValue1, sValue2: string;
  lst: TProblemList;

  procedure _DivideSimpleValues(const pvASub, pvBSub: TProblemValue);
  var
    i, iLength: Integer;
    sValueAns: string;
    sValueAnsEdit: string;
    iValueAns: Integer;
  begin
    ClearHelperObjects;

    if PROBLEMVALUE_DEBUGGING then
    try
      Assert(ProblemIsValid(PT_DIVIDE, pvASub, pvBSub));
    except
      // Halt in IDE
    end;

    if not ProblemIsValid(PT_DIVIDE, pvASub, pvBSub) then
      Exit;

    FTempAnswer.SetAnswerForValues(PT_DIVIDE, pvASub, pvBSub);

    sValueAns := IntToStr(FTempAnswer.iValue);

    iLength := Length(sValueAns);

    for i := 1 to iLength do
    begin
      // strip answer value
      sValueAnsEdit := Copy(sValueAns, iLength - i + 1, 1);
      iValueAns := StrToInt(sValueAnsEdit) * Power10(i - 1);

      FTempAnswer.iValue := iValueAns;

      // no 0 as answer nor as values
      if iValueAns = 0 then
        Continue;

      // create a new ProblemA value: Answer*ProblemBSub
      if not hoEdit1.SetAnswerForValues(PT_MULTIPLY, pvBSub, FTempAnswer) then
        Continue;

      hoEdit2.CopyValues(pvBSub);

      // if the new problem is invalid, continue
      if not ProblemIsValid(PT_DIVIDE, hoEdit1, hoEdit2) then
        Continue;

      if PROBLEMVALUE_DEBUGGING then
      begin
        try
          Assert(hoEdit1.iValue <> 0);
          Assert(hoEdit2.iValue <> 0);

          Assert(ProblemIsValid(PT_DIVIDE, hoEdit1, hoEdit2));
        except
        end;
      end;

      lst.CreateAndAddNewItem(PT_DIVIDE, hoEdit1, hoEdit2);
    end;
  end;

  procedure _DivideEndValues(const pvASub, pvBSub: TProblemValue);
  var
    i, iLength: Integer;
    sValueAns, sValueAnsEdit: string;
    iValueAns: Integer;
  begin
    ClearHelperObjects;

    if PROBLEMVALUE_DEBUGGING then
    try
      Assert(ProblemIsValid(PT_DIVIDE, pvASub, pvBSub));
    except
      // Halt in IDE
    end;

    if not ProblemIsValid(PT_DIVIDE, pvASub, pvBSub) then
      Exit;

    FTempAnswer.SetAnswerForValues(PT_DIVIDE, pvASub, pvBSub);

    sValueAns := IntToStr(FTempAnswer.iValue);
    iLength := Length(sValueAns);

    for i := 1 to iLength do
    begin
      sValueAnsEdit := Copy(sValueAns, iLength - i + 1, MAXINT);

      // no 0 as answer nor as values
      if (sValueAnsEdit[1] = '0') then
        Continue;

      iValueAns := StrToInt(sValueAnsEdit);
      FTempAnswer.iValue := iValueAns;

      // no 0 as answer nor as values
      if iValueAns = 0 then
        Continue;

      // create a new ProblemA value: Answer*ProblemASub
      if not hoEdit1.SetAnswerForValues(PT_MULTIPLY, pvBSub, FTempAnswer) then
        Continue;

      hoEdit2.CopyValues(pvBSub);

      // if the new problem is invalid, continue
      if not ProblemIsValid(PT_DIVIDE, hoEdit1, hoEdit2) then
        Continue;

      // no 0 as answer nor as values
      if (hoEdit1.iValue = 0) or (hoEdit2.iValue = 0) then
        Continue;

      if PROBLEMVALUE_DEBUGGING then
      begin
        try
          Assert(hoEdit1.iValue <> 0);
          Assert(hoEdit2.iValue <> 0);

          Assert(ProblemIsValid(PT_DIVIDE, hoEdit1, hoEdit2));
        except
        end;
      end;

      lst.CreateAndAddNewItem(PT_DIVIDE, hoEdit1, hoEdit2);
    end;
  end;

  procedure _DivideSimpleAnswer(const pvASub, pvBSub: TProblemValue);
  var
    i, iLength: Integer;
    sValueAnsEdit, sValue2Edit: string;
    iValue2: Integer;
  begin
    ClearHelperObjects;

    if PROBLEMVALUE_DEBUGGING then
    try
      Assert(ProblemIsValid(PT_DIVIDE, pvASub, pvBSub));
    except
      // Halt in IDE
    end;

    if not ProblemIsValid(PT_DIVIDE, pvASub, pvBSub) then
      Exit;

    FTempAnswer.SetAnswerForValues(PT_DIVIDE, pvASub, pvBSub);

    // now its a multiplication problem...
    sValue1 := IntToStr(FTempAnswer.iValue);
    sValue2 := IntToStr(pvBSub.iValue);

    if Length(sValue1) < Length(sValue2) then
      sValue2 := RightStr(sValue2, Length(sValue1));

    iLength := Length(sValue2);

    for i := 1 to iLength do
    begin
      sValueAnsEdit := sValue1;
      sValue2Edit := sValue2;
      sValue2Edit := sValue2Edit[iLength + 1 - i];

      iValue2 := StrToInt(sValue2Edit) * Power10(i - 1);

      hoEdit2.CopyValues(pvBSub);
      hoEdit2.iValue := iValue2;

      // ...the new AValueA value is made from
      // the original answer plus the edited AValueB-value
      if not hoEdit1.SetAnswerForValues(PT_MULTIPLY, FTempAnswer, hoEdit2) then
        Continue;

      // ...if this new combination is not valid ( answer < 0 ) then we
      // skip this problem
      if not ProblemIsValid(PT_DIVIDE, hoEdit1, hoEdit2) then
        Continue;

      // no 0 as answer nor as values
      if iValue2 = 0 then
        Continue;

      if PROBLEMVALUE_DEBUGGING then
      begin
        try
          Assert(hoEdit1.iValue <> 0);
          Assert(hoEdit2.iValue <> 0);

          Assert(ProblemIsValid(PT_DIVIDE, hoEdit1, hoEdit2));
        except
        end;
      end;

      lst.CreateAndAddNewItem(PT_DIVIDE, hoEdit1, hoEdit2);
    end;
  end;

  procedure _DivideEndAnswer(const pvASub, pvBSub: TProblemValue);
  var
    i, iLength: Integer;
    sValue2Edit: string;
  begin
    ClearHelperObjects;

    if PROBLEMVALUE_DEBUGGING then
    try
      Assert(ProblemIsValid(PT_DIVIDE, pvASub, pvBSub));
    except
      // Halt in IDE
    end;

    if not ProblemIsValid(PT_DIVIDE, pvASub, pvBSub) then
      Exit;

    FTempAnswer.SetAnswerForValues(PT_DIVIDE, pvASub, pvBSub);

    // now its a multiplication problem...
    sValue1 := IntToStr(FTempAnswer.iValue);
    sValue2 := IntToStr(pvBSub.iValue);

    iLength := Length(sValue2);

    for i := 1 to iLength do
    begin
      sValue2Edit := RightStr(sValue2, i);

      hoEdit2.CopyValues(pvBSub);
      hoEdit2.iValue := StrToInt(sValue2Edit);

      if not hoA.SetAnswerForValues(PT_MULTIPLY, FTempAnswer, hoEdit2) then
        Continue;

      hoEdit1.CopyValues(hoA);

      // no 0 as answer nor as values
      if (hoEdit1.iValue = 0) or (hoEdit2.iValue = 0) then
        Continue;

      if PROBLEMVALUE_DEBUGGING then
      begin
        try
          Assert(hoEdit1.iValue <> 0);
          Assert(hoEdit2.iValue <> 0);

          Assert(ProblemIsValid(PT_DIVIDE, hoEdit1, hoEdit2));
        except
          // Halt in IDE
        end;
      end;

      lst.CreateAndAddNewItem(PT_DIVIDE, hoEdit1, hoEdit2);
    end;
  end;

  // 4 1/3 / 1 1/2 = 8 2/3 / 3
  procedure _DivideFractionMoveToA(const pvASub, pvBSub: TProblemValue);
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    if (pvASub.eStyle <> vsFraction) or (pvBSub.eStyle <> vsFraction) then
      Exit;

    ClearHelperObjects;

    hoEdit1.CopyValues(pvASub);
    hoEdit2.CopyValues(pvBSub);

    ho2.Clear;
    ho2.iValue := pvBSub.iDenominator;

    if not hoA.SetAnswerForValues(PT_MULTIPLY, hoEdit1, ho2) then
      Exit;

    hoEdit1.CopyValues(hoA);
    hoA.Clear;

    if not hoA.SetAnswerForValues(PT_MULTIPLY, hoEdit2, ho2) then
      Exit;

    hoEdit2.CopyValues(hoA);

    lst.CreateAndAddNewItem(PT_DIVIDE, hoEdit1, hoEdit2);
  end;

  // 4 1/2 / 1 1/2 = 4 1/2 * 2/3
  procedure _DivideFractionReverse(const pvASub, pvBSub: TProblemValue);
  var
    iDen, iNum: Integer;
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    if pvBSub.eStyle <> vsFraction then
      Exit;

    ClearHelperObjects;

    hoEdit1.CopyValues(pvASub);
    hoEdit2.CopyValues(pvBSub);

    if PROBLEMVALUE_DEBUGGING then
      Assert(hoEdit2.iDecimals = 0);

    iDen := hoEdit2.iNumerator + (hoEdit2.iValue * hoEdit2.iDenominator);
    iNum := hoEdit2.iDenominator;
    hoEdit2.iValue := 0;
    Assert(hoEdit2.iDecimals = 0);

    if (iDen > High(TFractionInteger)) or (iNum > High(TFractionInteger)) then
      Exit;

    hoEdit2.iNumerator := iNum;
    hoEdit2.iDenominator := iDen;

    lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);
  end;

  {
      15  1| 7 :    3  1| 7 =    4  9|11
       7       x   15       =  105
       7       x    3       =   21
  // 105       +    1       =  106
     106       x    7       =  742
  //  21       +    1       =   22
       7       x   22       =  154
     742       :  154       =    4  9|11
  // 106       :   22       =    4  9|11
  }

  // 15 1|7 / 3 1|7 = 106|7 / 22|7 = 106|7 * 7|22
  procedure _DivideFractionMultiplyDenNum(const pvASub, pvBSub: TProblemValue);
  var
    iValueA, iValueB: TProblemInteger;
  begin
    Assert(INCLUDE_FRACTIONS_REMEDIAL);

    ClearHelperObjects;

    if pvASub.eStyle = vsFraction then
    begin
      // 15 1|7 = 7*15+1 |7 = 106|7 => use 106
      iValueA := pvASub.iNumerator + (pvASub.iValue * pvASub.iDenominator);

      // add 7*15 to list
      hoEdit1.Clear;
      hoEdit2.Clear;
      hoEdit1.iValue := pvASub.iValue;
      hoEdit2.iValue := pvASub.iDenominator;
      if (hoEdit1.iValue > MAX_MULTIPLICATIONTABLE) or (hoEdit2.iValue > MAX_MULTIPLICATIONTABLE) then
        lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);
    end
    else
      iValueA := pvASub.iValue;

    if pvBSub.eStyle = vsFraction then
    begin
      // reverse B value: 3 1|7 = 22|7 => use 7
      iValueB := pvBSub.iDenominator;

      // add 7*3 to list
      hoEdit1.Clear;
      hoEdit2.Clear;
      hoEdit1.iValue := pvBSub.iValue;
      hoEdit2.iValue := pvBSub.iDenominator;
      if (hoEdit1.iValue > MAX_MULTIPLICATIONTABLE) or (hoEdit2.iValue > MAX_MULTIPLICATIONTABLE) then
        lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);
    end
    else
      iValueB := 1;

    hoEdit1.iValue := iValueA;
    hoEdit2.iValue := iValueB;
    // 106*7
    if (iValueA > MAX_MULTIPLICATIONTABLE) or (iValueB > MAX_MULTIPLICATIONTABLE) then
      if (iValueA <> 1) and (iValueB <> 1) then
        lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);

    // 106*7=742
    ho1.SetAnswerForValues(PT_MULTIPLY, hoEdit1, hoEdit2);

    hoEdit1.Clear;
    hoEdit2.Clear;

    if pvASub.eStyle = vsFraction then
      // 15 1|7 = 7*15+1 |7 = 106|7 => use 106
      iValueA := pvASub.iNumerator + (pvASub.iValue * pvASub.iDenominator)
    else
      iValueA := pvASub.iValue;

    // reverse B value: 3 1|7 = 22|7 => use 7
    if pvASub.eStyle = vsFraction then
      iValueB := pvBSub.iDenominator
    else
      // no fraction, corresponds to a den of 1
      // note: this disables adding this step to the lists below
      iValueB := 1;

    hoEdit1.iValue := iValueA;
    hoEdit2.iValue := iValueB;

    // 106|7 / 22|7 = 106|7 x 7|22
    // add 106x7=742
    if (iValueA > MAX_MULTIPLICATIONTABLE) or (iValueB > MAX_MULTIPLICATIONTABLE) then
      if (iValueA <> 1) and (iValueB <> 1) then
        lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);

    hoEdit1.Clear;
    hoEdit2.Clear;

    if pvASub.eStyle = vsFraction then
      // 15 1|7 = 7*15+1 |7 = 106|7 => use 7
      iValueA := pvASub.iDenominator
    else
      // no fraction, corresponds to a den of 1
      // note: this disables adding this step to the lists below
      iValueA := 1;

    if pvASub.eStyle = vsFraction then
      // reverse B value: 3 1|7 = 22|7 => use 22
      iValueB := pvBSub.iNumerator + (pvBSub.iValue * pvBSub.iDenominator)
    else
      iValueB := pvBSub.iValue;

    hoEdit1.iValue := iValueA;
    hoEdit2.iValue := iValueB;

    // 106|7 / 22|7 = 106|7 x 7|22
    // add 7*22=154
    if (iValueA > MAX_MULTIPLICATIONTABLE) or (iValueB > MAX_MULTIPLICATIONTABLE) then
      if (iValueA <> 1) and (iValueB <> 1) then
        lst.CreateAndAddNewItem(PT_MULTIPLY, hoEdit1, hoEdit2);

    // 7*22=154
    ho2.SetAnswerForValues(PT_MULTIPLY, hoEdit1, hoEdit2);

    // 742|154=4 126|154= etc.. =the correct answer for this problem
    if (ho1.iValue > MAX_MULTIPLICATIONTABLE) or (ho2.iValue > MAX_MULTIPLICATIONTABLE) then
      lst.CreateAndAddNewItem(PT_DIVIDE, ho1, ho2);
  end;

  procedure _DivideUnitNoDecimals(const pvASub, pvBSub: TProblemValue);
  var
    iCtr: Integer;
    bAdd: Boolean;
  begin
    Assert(INCLUDE_UNITS_REMEDIAL);

    if (pvASub.eStyle <> vsUnit) then
      Exit;

    ho1.Clear;
    ho1.CopyValues(pvASub);

    if pvASub.eStyle = vsUnit then
    begin
      // 3,5m / 45

      iCtr := 0;
      bAdd := False;
      // 3,5m / 45 -> 350cm / 45
      while iCtr < 10 do
      begin
        if ho1.iDisplayUnitDecimals > 0 then
          bAdd := ho1.DecUnitSizeToDecimalsDisplayValue(0, VALID_DISTANCE_UNITS, VALID_WEIGHT_UNITS, VALID_VOLUME_UNITS);

        Inc(iCtr);
      end;

      if bAdd then
        lst.CreateAndAddNewItem(PT_DIVIDE, ho1, pvBSub);
    end;
  end;

begin
  if PROBLEMVALUE_DEBUGGING then
  try
    Assert(ProblemIsValid(PT_DIVIDE, AValueA, AValueB));
  except
    // Halt in IDE
  end;

  if not ProblemIsValid(PT_DIVIDE, AValueA, AValueB) then
    Exit;

  FSourceAnswer.SetWritable;
  FSourceAnswer.Clear;
  FSourceAnswer.SetAnswerForValues(PT_DIVIDE, AValueA, AValueB);
  FSourceAnswer.SetReadOnly;

  lst := TProblemList.Create;
  try
    if (not ((AValueA.eStyle = vsFraction) or (AValueB.eStyle = vsFraction)
      or (AValueA.eStyle = vsUnit) or (AValueB.eStyle = vsUnit))) then
    begin
      if rdSimpleValues in FBuilderOptions.setOptionsDivide then
        _DivideSimpleValues(AValueA, AValueB);

      if rdSimpleValuesReversed in FBuilderOptions.setOptionsDivide then
        _DivideSimpleValues(AValueA, FSourceAnswer);

      if rdEndValues in FBuilderOptions.setOptionsDivide then
        _DivideEndValues(AValueA, AValueB);

      if rdEndValuesReversed in FBuilderOptions.setOptionsDivide then
        _DivideEndValues(AValueA, FSourceAnswer);

      if rdSimpleAnswer in FBuilderOptions.setOptionsDivide then
        _DivideSimpleAnswer(AValueA, AValueB);

      if rdSimpleAnswerReversed in FBuilderOptions.setOptionsDivide then
        _DivideSimpleAnswer(AValueA, FSourceAnswer);

      if rdEndAnswer in FBuilderOptions.setOptionsDivide then
        _DivideEndAnswer(AValueA, AValueB);

      if rdEndAnswerReversed in FBuilderOptions.setOptionsDivide then
        _DivideEndAnswer(AValueA, FSourceAnswer);

    end;

    if INCLUDE_FRACTIONS_REMEDIAL then
      if (AValueA.eStyle = vsFraction) or (AValueB.eStyle = vsFraction) then
      begin
        if rdFractionMoveToA in FBuilderOptions.setOptionsDivide then
          _DivideFractionMoveToA(AValueA, AValueB);
        if rdFractionReverse in FBuilderOptions.setOptionsDivide then
          _DivideFractionReverse(AValueA, AValueB);
        if rdFractionMultiplyDenNum in FBuilderOptions.setOptionsDivide then
          _DivideFractionMultiplyDenNum(AValueA, AValueB);
      end;

    if INCLUDE_UNITS_REMEDIAL then
      if (AValueA.eStyle = vsUnit) or (AValueB.eStyle = vsUnit) then
      begin
        _DivideUnitNoDecimals(AValueA, AValueB);
      end;

    AddProblemList(lst);
  finally
    lst.Free;
  end;
end;

procedure TRemedialProblemsBuilder.CreateRemedialProblems(
  const ASource: TProblem; const AnswerUnitSize: TPvUnitRange);
const
  STRIP_PERC = 0.02;
var
  i, iLargestValue: Integer;
  bDelete: Boolean;
  bWasReadonly: Boolean;
begin
  if not FBuilderOptions.bOptionApplyRemedialProblems then
    Exit;

  if (iItemCount <> 0) and (not (FBuilderOptions.bOptionApplyRecursive)) then
    Exit;

  // if recursive and (current count > maximum) then exit
  if FBuilderOptions.iOptionMaxNumber > 0 then
    if FBuilderOptions.bOptionApplyRecursive then
      if iItemCount >= FBuilderOptions.iOptionMaxNumber then
        Exit;

  // v4.4.0
  bWasReadonly := ASource.bReadOnly;
  ASource.SetReadOnly;

  try
    case ASource.iProblemType of
      PT_ADD: BuildAddProblems(ASource.pvValueA, ASource.pvValueB, AnswerUnitSize);
      PT_SUBTRACT: BuildSubtractProblems(ASource.pvValueA, ASource.pvValueB, AnswerUnitSize);
      PT_MULTIPLY: BuildMultiplyProblems(ASource.pvValueA, ASource.pvValueB, AnswerUnitSize);
      PT_DIVIDE: BuildDivideProblems(ASource.pvValueA, ASource.pvValueB, AnswerUnitSize);
    else
      raise Exception.Create('Unknown problemtype');
    end;

    // v4.0.0
    // needed for fractions
    RemoveInvalidProblems;

    i := Count - 1;
    while i >= 0 do
    begin
      bDelete := False;

      // v4.0.0
      // don't allow 0 as value for remedial problems (valid though)
      if (Items[i].pvValueA.eStyle <> vsFraction) and (Items[i].pvValueA.iValue = 0) then
        bDelete := True;
      if (Items[i].pvValueB.eStyle <> vsFraction) and (Items[i].pvValueB.iValue = 0) then
        bDelete := True;

      // v4.4.0
      // don't allow a copy of source problem
      if ASource.ProblemsEqual(Items[i]) then
        bDelete := True;

      if bDelete then
        Delete(i);

      Dec(i);
    end;

    if INCLUDE_EXTRA_REMEDIAL_PROBLEMS then
      CreateExtraRemedialProblems(ASource);

    // moved v3.0.3
    // remove double problems
    if FBuilderOptions.bOptionRemoveDuplicates then
      RemoveDuplicates;

    // new in v3.0.3
    if FBuilderOptions.bOptionRemoveLowValues then
    begin
      ClearHelperObjects;

      iLargestValue := ASource.pvValueA.iValueAsIntegerConvention;
      if iLargestValue < ASource.pvValueB.iValueAsIntegerConvention then
        iLargestValue := ASource.pvValueB.iValueAsIntegerConvention;
      if iLargestValue < ASource.pvCorrectAnswer.iValueAsIntegerConvention then
        iLargestValue := ASource.pvCorrectAnswer.iValueAsIntegerConvention;

      i := Count - 1;
      while i >= 0 do
      begin
        hoA.CopyValues(Items[i].pvCorrectAnswer);
        bDelete := False;

        // + and *
        if ((Items[i].iProblemType = PT_ADD) or (Items[i].iProblemType = PT_MULTIPLY)) and
          (Items[i].pvValueA.iValueAsIntegerConvention < 10) and
          (Items[i].pvValueB.iValueAsIntegerConvention < 10) and
          (hoA.iValueAsIntegerConvention < 20) then
          bDelete := True;

        // - and /
        if ((Items[i].iProblemType = PT_SUBTRACT) or (Items[i].iProblemType = PT_DIVIDE)) and
          (Items[i].pvValueA.iValueAsIntegerConvention < 20) and
          (Items[i].pvValueB.iValueAsIntegerConvention < 10) and
          (hoA.iValueAsIntegerConvention < 10) then
          bDelete := True;

        if (Items[i].pvValueA.iValueAsIntegerConvention < iLargestValue * STRIP_PERC) and
          (Items[i].pvValueB.iValueAsIntegerConvention < iLargestValue * STRIP_PERC) and
          (hoA.iValueAsIntegerConvention < iLargestValue * STRIP_PERC) then
          bDelete := True;

        // + and - only: remove if one of the values is 1 digit
        if ((ASource.iProblemType = PT_ADD) or (ASource.iProblemType = PT_SUBTRACT)) and
          ((Items[i].pvValueA.iValueAsIntegerConvention < 10) or
          (Items[i].pvValueB.iValueAsIntegerConvention < 10)) and
          // only for somewhat larger values
        (iLargestValue > 1000) then
          bDelete := True;

        if bDelete then
          Delete(i);

        Dec(i);
      end;
    end;
  finally
    // v4.4.0
    if not bWasReadonly then
      ASource.SetWritable;
  end;
end;

procedure TRemedialProblemsBuilder.CreateExtraRemedialProblems(const ASource: TProblem);
var
  i, j: Integer;
  prTemp: TProblem;
begin
  Assert(INCLUDE_EXTRA_REMEDIAL_PROBLEMS);

  prTemp := TProblem.Create;
  try
    try
      // detect decimal error
      for i := 0 to MAX_DECIMALS_LENGTH do
        for j := 0 to MAX_DECIMALS_LENGTH do
          if ((ASource.pvValueA.iDecimals <> 0) or (ASource.pvValueB.iDecimals <> 0)) and
            (ASource.pvValueA.iDecimals <> i) and (ASource.pvValueB.iDecimals <> j) and
            (
            (ASource.iProblemType = PT_ADD) or (ASource.iProblemType = PT_SUBTRACT) or
            // condition only for PT_MULTIPLY or PT_DIVIDE
            ((ASource.pvValueA.iDecimals - ASource.pvValueB.iDecimals)<>(i - j))
            ) then
          begin
            prTemp.CopyValues(ASource);
            prTemp.pvValueA.eStyle := vsNormal;
            prTemp.pvValueA.iDecimals := i;
            prTemp.pvValueB.eStyle := vsNormal;
            prTemp.pvValueB.iDecimals := j;

            if ProblemIsValid(prTemp.iProblemType, prTemp.pvValueA, prTemp.pvValueB) then
              if prTemp.pvCorrectAnswer.ValuesAreEqualAsAnswer(ASource.pvCorrectAnswer, False) then
                AddCopy(prTemp);
          end;

      // simplify decimal problem
      try
        if ASource.pvValueA.iDecimals > 0 then
        begin
          prTemp.CopyValues(ASource);
          prTemp.pvValueA.iValue :=
            prTemp.pvValueA.iValue div (Power10(ASource.pvValueA.iDecimals))
            * Power10(ASource.pvValueA.iDecimals);

          prTemp.pvValueA.RemoveTrailingZeros;
          if ProblemIsValid(prTemp.iProblemType, prTemp.pvValueA, prTemp.pvValueB) then
            AddCopy(prTemp);
        end;

        if ASource.pvValueB.iDecimals > 0 then
        begin
          prTemp.CopyValues(ASource);
          prTemp.pvValueB.iValue :=
            prTemp.pvValueB.iValue div (Power10(ASource.pvValueB.iDecimals))
            * Power10(ASource.pvValueB.iDecimals);

          prTemp.pvValueB.RemoveTrailingZeros;
          if ProblemIsValid(prTemp.iProblemType, prTemp.pvValueA, prTemp.pvValueB) then
            AddCopy(prTemp);
        end;
      except
        if PROBLEMVALUE_DEBUGGING then
          raise;
      end;

      // A+B=C -> C-B=A
      if ASource.iProblemType = PT_ADD then
      begin
        prTemp.iProblemType := PT_SUBTRACT;
        prTemp.pvValueA.CopyValues(ASource.pvCorrectAnswer);
        prTemp.pvValueB.CopyValues(ASource.pvValueB);

        AddCopy(prTemp);
      end;

      // A-B=C -> C+B=A
      if ASource.iProblemType = PT_SUBTRACT then
      begin
        prTemp.iProblemType := PT_ADD;
        prTemp.pvValueA.CopyValues(ASource.pvCorrectAnswer);
        prTemp.pvValueB.CopyValues(ASource.pvValueB);

        AddCopy(prTemp);
      end;

      // A*B=C -> C/B=A
      if ASource.iProblemType = PT_MULTIPLY then
      begin
        prTemp.Clear;
        prTemp.iProblemType := PT_DIVIDE;
        prTemp.pvValueA.CopyValues(ASource.pvCorrectAnswer);
        prTemp.pvValueB.CopyValues(ASource.pvValueB);

        AddCopy(prTemp);

        prTemp.Clear;
        prTemp.iProblemType := PT_DIVIDE;
        prTemp.pvValueA.CopyValues(ASource.pvCorrectAnswer);
        prTemp.pvValueB.CopyValues(ASource.pvValueA);

        AddCopy(prTemp);

        if ASource.pvValueA.iValue mod 10 <> 0 then
        begin
          prTemp.Clear;
          prTemp.iProblemType := PT_ADD;
          prTemp.pvValueA.iValue := (ASource.pvValueA.iValue div 10) * 10 * ASource.pvValueB.iValue;
          prTemp.pvValueB.iValue := (ASource.pvValueA.iValue mod 10) * ASource.pvValueB.iValue;

          if ProblemIsValid(prTemp.iProblemType, prTemp.pvValueA, prTemp.pvValueB) then
            AddCopy(prTemp);
        end;

        for i := 1 to 4 do
          if ((ASource.pvValueA.iValue + i) mod 10 = 0) and (ASource.pvValueA.iValue > 10) then
          begin
            prTemp.Clear;
            prTemp.iProblemType := PT_SUBTRACT;
            prTemp.pvValueA.iValue := (ASource.pvValueA.iValue + i) * ASource.pvValueB.iValue;
            prTemp.pvValueB.iValue := i * ASource.pvValueB.iValue;

            if ProblemIsValid(prTemp.iProblemType, prTemp.pvValueA, prTemp.pvValueB) then
              AddCopy(prTemp);
          end;

        for i := 1 to 4 do
          if ((ASource.pvValueB.iValue + i) mod 10 = 0) and (ASource.pvValueB.iValue > 10) then
          begin
            prTemp.Clear;
            prTemp.iProblemType := PT_SUBTRACT;
            prTemp.pvValueA.iValue := (ASource.pvValueB.iValue + i) * ASource.pvValueA.iValue;
            prTemp.pvValueB.iValue := i * ASource.pvValueA.iValue;

            if ProblemIsValid(prTemp.iProblemType, prTemp.pvValueA, prTemp.pvValueB) then
              AddCopy(prTemp);
          end;

        for i := 1 to 4 do
          if ((ASource.pvValueA.iValue - i) mod 10 = 0) and (ASource.pvValueA.iValue > 10) then
          begin
            prTemp.Clear;
            prTemp.iProblemType := PT_ADD;
            prTemp.pvValueA.iValue := (ASource.pvValueA.iValue - i) * ASource.pvValueB.iValue;
            prTemp.pvValueB.iValue := i * ASource.pvValueB.iValue;

            if ProblemIsValid(prTemp.iProblemType, prTemp.pvValueA, prTemp.pvValueB) then
              AddCopy(prTemp);
          end;

        for i := 1 to 4 do
          if ((ASource.pvValueB.iValue - i) mod 10 = 0) and (ASource.pvValueB.iValue > 10) then
          begin
            prTemp.Clear;
            prTemp.iProblemType := PT_ADD;
            prTemp.pvValueA.iValue := (ASource.pvValueB.iValue - i) * ASource.pvValueA.iValue;
            prTemp.pvValueB.iValue := i * ASource.pvValueA.iValue;

            if ProblemIsValid(prTemp.iProblemType, prTemp.pvValueA, prTemp.pvValueB) then
              AddCopy(prTemp);
          end;
      end;

      // A/B=C -> C*B=A
      if ASource.iProblemType = PT_DIVIDE then
      begin
        prTemp.Clear;
        prTemp.iProblemType := PT_MULTIPLY;
        prTemp.pvValueA.iValue := ASource.pvCorrectAnswer.iValue;
        prTemp.pvValueB.iValue := ASource.pvValueB.iValue;

        AddCopy(prTemp);

        if ASource.pvValueB.iValue mod 10 <> 0 then
        begin
          prTemp.Clear;
          prTemp.iProblemType := PT_SUBTRACT;
          prTemp.pvValueA.iValue := ASource.pvCorrectAnswer.iValue;
          prTemp.pvValueB.iValue := (ASource.pvValueA.iValue mod 10) * ASource.pvValueB.iValue;

          if ProblemIsValid(prTemp.iProblemType, prTemp.pvValueA, prTemp.pvValueB) then
            AddCopy(prTemp);

          prTemp.Clear;
          prTemp.iProblemType := PT_SUBTRACT;
          prTemp.pvValueA.iValue := ASource.pvCorrectAnswer.iValue;
          prTemp.pvValueB.iValue := (ASource.pvValueA.iValue div 10) * ASource.pvValueB.iValue;

          if ProblemIsValid(prTemp.iProblemType, prTemp.pvValueA, prTemp.pvValueB) then
            AddCopy(prTemp);
        end;

        for i := 1 to 4 do
          if ((ASource.pvCorrectAnswer.iValue + i) mod 10 = 0) and (ASource.pvCorrectAnswer.iValue > 10) then
          begin
            prTemp.Clear;
            prTemp.iProblemType := PT_SUBTRACT;
            prTemp.pvValueA.iValue := (ASource.pvCorrectAnswer.iValue + i) * ASource.pvValueB.iValue;
            prTemp.pvValueB.iValue := i * ASource.pvValueB.iValue;

            if ProblemIsValid(prTemp.iProblemType, prTemp.pvValueA, prTemp.pvValueB) then
              AddCopy(prTemp);
          end;

        for i := 1 to 4 do
          if ((ASource.pvValueB.iValue + i) mod 10 = 0) and (ASource.pvValueB.iValue > 10) then
          begin
            prTemp.Clear;
            prTemp.iProblemType := PT_SUBTRACT;
            prTemp.pvValueA.iValue := (ASource.pvValueB.iValue + i) * ASource.pvCorrectAnswer.iValue;
            prTemp.pvValueB.iValue := i * ASource.pvCorrectAnswer.iValue;

            if ProblemIsValid(prTemp.iProblemType, prTemp.pvValueA, prTemp.pvValueB) then
              AddCopy(prTemp);
          end;

        for i := 1 to 4 do
          if ((ASource.pvCorrectAnswer.iValue - i) mod 10 = 0) and (ASource.pvCorrectAnswer.iValue > 10) then
          begin
            prTemp.Clear;
            prTemp.iProblemType := PT_ADD;
            prTemp.pvValueA.iValue := (ASource.pvCorrectAnswer.iValue - i) * ASource.pvValueB.iValue;
            prTemp.pvValueB.iValue := i * ASource.pvValueB.iValue;

            if ProblemIsValid(prTemp.iProblemType, prTemp.pvValueA, prTemp.pvValueB) then
              AddCopy(prTemp);
          end;

        for i := 1 to 4 do
          if ((ASource.pvValueB.iValue - i) mod 10 = 0) and (ASource.pvValueB.iValue > 10) then
          begin
            prTemp.Clear;
            prTemp.iProblemType := PT_ADD;
            prTemp.pvValueA.iValue := (ASource.pvValueB.iValue - i) * ASource.pvCorrectAnswer.iValue;
            prTemp.pvValueB.iValue := i * ASource.pvCorrectAnswer.iValue;

            if ProblemIsValid(prTemp.iProblemType, prTemp.pvValueA, prTemp.pvValueB) then
              AddCopy(prTemp);
          end;
      end;
    except
      // debugging
    end;
  finally
    prTemp.Free;
  end;
end;

procedure TRemedialProblemsBuilder.AddProblemList(const ASourceList: TProblemList);
var
  i: Integer;
  Index: Integer;
begin
  Assert(Assigned(ASourceList));

  for i := 0 to ASourceList.Count - 1 do
  begin
    Index := AddCopy(ASourceList[i]);
    // v4.4.0
    Items[Index].SetReadOnly;
  end;
end;

end.
