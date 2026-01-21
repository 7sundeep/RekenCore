unit ProblemEngineClasses_Tests;

{------------------------------------------------------------------------------+
+-< Original filename: ProblemEngineClasses_Tests.pas                          |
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
  Windows,
  Classes,
  TestFramework,
  SysUtils,
  ProblemValueClasses,
  ProblemValueTypes,
  ProblemEngineClasses,
  ProblemScenarioClasses,
  SessionTypes,
  TypInfo,
  ClipBrd;

type
  TCustomProblemEngineOptionsExCracker = class(TCustomProblemEngineOptionsEx)
  // gives access to protected members
  end;

  TBaseCustomProblemEngineOptionsTests = class(TBaseProblemTestCase)
  protected
    FPEOptions: TCustomProblemEngineOptionsExCracker;
    function Call_ProblemCompliesWithOptions(const AProblem: TProblem; const AMaxAnswer: TProblemInteger;
      const APriorityCtr: Integer; const AHistoryList: TProblemList): Boolean;

    procedure ProblemCompliesWithOptions_CarryDigits_AcceptanceTest(const ARepeatCount: Integer);
      
  public
    procedure SetUp; override;
    procedure TearDown; override;
  end;

  TCustomProblemEngineOptionsProtectedTests = class(TBaseCustomProblemEngineOptionsTests)
  published
    procedure GetEnforceMinimumProblemValue_SmokeTest;
  end;

  TCustomProblemEngineOptionsTests = class(TBaseCustomProblemEngineOptionsTests)
  published
    procedure Literals_Check;
    procedure RecommendedMinimumAnswerValue_BugFix_LowestValue_ShouldBeAtLeast10;
    procedure RecommendedMinimumAnswerValue_SmokeTest_Money;
    procedure RecommendedMinimumAnswerValue_BugFix_ShouldWorkForCurrencyDecimals_GreaterThan6;
    procedure RecommendedMinimumAnswerValue_ShouldWorkFor_NormalDecimalsOf6;
    procedure ConvertProblemValueToEndValue_SmokeTest;
    procedure ProblemCompliesWithOptions_AcceptanceTest_EnforceMinProblemValue;
    procedure ProblemCompliesWithOptions_CarryDigits_AcceptanceTest_ShortRun;
  end;

  TCustomProblemEngineOptionsSlowTests  = class(TBaseCustomProblemEngineOptionsTests)
  published
    procedure ProblemCompliesWithOptions_CarryDigits_AcceptanceTest_LongRun;
  end;

  TProblemEngineCracker = class(TProblemEngine)
  // gives access to protected members
  end;

  TBaseProblemEngineTests = class(TBaseProblemTestCase)
  protected
    FProblemEngine: TProblemEngineCracker;
    FLastProblemGenerateCount: Integer;
    FLastProblemAsText: string;

    FHistoryList: TProblemList;

    function Call_ProblemEngine_CreateProblem(const AProblemType: TProblemTypeRange;
      const AMaxAnswer: TProblemInteger; const AHistoryList: TProblemList): TProblem;
    function Call_ProblemEngine_CreateFractionProblem(const AProblemType: TProblemTypeRange;
      const AMaxAnswer: TProblemInteger; const ASegment: TDenominatorValueSegment; const AHistoryList: TProblemList): TProblem;

    procedure CreateProblem_Tables_RegressionTest(const ARepeatCount: Integer);
    procedure CreateProblem_ShouldReturnMoneyProblems_ForRecommendedMinimumAnswerValue(const ARepeatCount: Integer; const AExportToClipboard: Boolean; const ASampleOnly: Boolean);
    procedure CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_Decimals(const ARepeatCount: Integer);
    procedure CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_NonDecimals(const ARepeatCount: Integer);    
    procedure CreateProblem_ShouldReturnFractionProblems_ForRecommendedMinimumAnswerValue(const ARepeatCount: Integer);
    procedure CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Fractions(const ARepeatCount: Integer);
  public
    procedure SetUp; override;
    procedure TearDown; override;
  end;

  TProblemEngineProtectedTests = class(TBaseProblemEngineTests)
  published
    procedure GetAcceptGeneratedProblem_Test;
  end;

  TProblemEngineTests = class(TBaseProblemEngineTests)
  published
    procedure CreateProblem_ShouldReturnMoneyProblems_ForRecommendedMinimumAnswerValue_ShortRun;
    procedure CreateProblem_ShouldNotReturnMoneyProblems_ForVeryLowValues;
    procedure CreateProblem_BugFix_ShouldNotRaiseExceptions_For6CurrencyDecimals;
    procedure CreateProblem_ShouldNotRaiseExceptions_For6NormalDecimals;
    procedure CreateProblem_ShouldEasilyCreate_Division_For0CurrencyDecimals;

    procedure CreateProblem_ShouldReturnDecimalProblems_ForRecommendedMinimumAnswerValue;
    procedure CreateProblem_BugFix_DecimalProblems_Division_DoNotRejectBasedOnAnswerDecimals;
    procedure CreateProblem_SmokeTest_DecimalProblems_VaryingDecimals_ShouldReturnAllDecimalDigitsInRange;
    procedure CreateProblem_ShouldReturnNonDecimalProblems_ForRecommendedMinimumAnswerValue;

    procedure CreateProblem_ShouldReturnNonDecimalPercentageProblems_RecommendedMinimumAnswerValue_SimpleTest;
    procedure CreateProblem_ShouldReturnDecimalPercentageProblems_Decimals_RecommendedMinimumAnswerValue_SimpleTest;
    procedure CreateProblem_BugFix_ShouldReturnDecimalPercentageProblems_PercBetween1and9_Decimals;
    procedure CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_NonDecimals_ShortRun;
    procedure CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_Decimals_ShortRun;
    procedure CreateProblem_Percentages_ShouldNotCreateALotOf_50Percent_Problems_NonIssue;

    procedure CreateProblem_Tables_RegressionTest_ShortRun;
    procedure CreateProblem_ShouldReturnFractionProblems_ForRecommendedMinimumAnswerValue_ShortRun;
    procedure CreateProblem_BugFix_Fraction_ValuesTooLow_DivisionBy1;
    procedure CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Fractions_ShortRun;
    procedure CreateProblem_Fractions_NoValueOnlyFraction;
  end;

  TProblemEngineSlowTests = class(TBaseProblemEngineTests)
  published
    procedure CreateProblem_Tables_RegressionTest_LongRun;
    procedure CreateProblem_ShouldReturnMoneyProblems_ForRecommendedMinimumAnswerValue_LongRun;
    procedure CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_Decimals_LongRun;
    procedure CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_NonDecimals_LongRun;
    procedure CreateProblem_ShouldReturnFractionProblems_ForRecommendedMinimumAnswerValue_LongRun;
    procedure CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Fractions_LongRun;
  end;

  TProblemEngineKnownIssuesTests = class(TBaseProblemEngineTests)
  public
    procedure CreateProblem_CodeRunner_Money_ToClipboard;
    procedure ProblemValue_SetAnswerForValues_PerformanceTest;
    procedure CreateProblem_UsingHistoryList_PerformanceTest;
  public
    // TODO -cBug: This bug is not solved yet
    procedure CreateProblem_ShouldBeAbleToReturn_ALotOf_NonDecimalPercentageProblems_ForAllPercentages;
  end;

implementation

{ TBaseCustomProblemEngineOptionsTests }

procedure TBaseCustomProblemEngineOptionsTests.SetUp;
begin
  inherited;

  FPEOptions := TCustomProblemEngineOptionsExCracker.Create;
end;

procedure TBaseCustomProblemEngineOptionsTests.TearDown;
begin
  FreeAndNil(FPEOptions);

  inherited;
end;

function TBaseCustomProblemEngineOptionsTests.Call_ProblemCompliesWithOptions(const AProblem: TProblem;
  const AMaxAnswer: TProblemInteger; const APriorityCtr: Integer; const AHistoryList: TProblemList): Boolean;
begin
  Result := FPEOptions.ProblemCompliesWithOptions(AProblem.iProblemType, AMaxAnswer,
    High(TDenominatorValueSegment), APriorityCtr, AHistoryList, AProblem.pvValueA, AProblem.pvValueB);
end;

procedure TBaseCustomProblemEngineOptionsTests.ProblemCompliesWithOptions_CarryDigits_AcceptanceTest(const ARepeatCount: Integer);
var
  Problem: TProblem;
  LastTestAsString: string;

  procedure _SetCarryDigitSettings(const A10E1, A10E2, A10E3, A10E4, A10E5, A10E6: TPercentageRange1_99);
  var
    i: Integer;
  begin
    for i := Low(FPEOptions.FOptionCarryDigitPerc) to High(FPEOptions.FOptionCarryDigitPerc) do
    case i of
      1: FPEOptions.FOptionCarryDigitPerc[ i ] := A10E1;
      2: FPEOptions.FOptionCarryDigitPerc[ i ] := A10E2;
      3: FPEOptions.FOptionCarryDigitPerc[ i ] := A10E3;
      4: FPEOptions.FOptionCarryDigitPerc[ i ] := A10E4;
      5: FPEOptions.FOptionCarryDigitPerc[ i ] := A10E5;
      6: FPEOptions.FOptionCarryDigitPerc[ i ] := A10E6;
    else
      Assert(False);
    end;
  end;

  function _AcceptedRate(const AProblemString: string; const AMaxAnswer: TProblemInteger): Integer;
  var
    j: Integer;
  begin
    Problem.Clear;
    Problem.ParseFromString(AProblemString, DEFAULT_PROBLEMTYPEOPERATORS);

    Result := 0;
    for j := 0 to 99 do
      if Call_ProblemCompliesWithOptions(Problem, AMaxAnswer, {PriorityCtr}1, nil) then
        Inc(Result);

    LastTestAsString := '[CD=' + IntToStr(FPEOptions.FOptionCarryDigitPerc[1]) + ' ] ' + AProblemString;
  end;

var
  i: Integer;
begin
  FPEOptions.SetOptionDecimalOccPerc(ddsNonDecimals, {Enable=}True);

  // disable as much checks as possible to avoid interference
  FPEOptions.FOptionMinimumValuePerc := 0;
  FPEOptions.FOptionAvoidValuesTooClose := False;
  FPEOptions.FOptionAvoidEasyValues := False;
  FPEOptions.FOptionLargerValues := lvAllSignificantDigits;

  Problem := TProblem.Create;
  try
    for i := 1 to ARepeatCount do
    begin
      _SetCarryDigitSettings(99, 99, 99, 99, 99, 99);

      // all carry digits
      CheckTrue(_AcceptedRate('555 + 777', {MaxAnswer=}2000) = 100{%}, LastTestAsString + ' =100%');
      CheckTrue(_AcceptedRate('555 - 77', {MaxAnswer=}2000) = 100{%}, LastTestAsString + ' =100%');
      // no carry digits
      CheckTrue(_AcceptedRate('111 + 222', {MaxAnswer=}2000) = 0{%}, LastTestAsString + ' =0%');
      CheckTrue(_AcceptedRate('777 - 333', {MaxAnswer=}2000) = 0{%}, LastTestAsString + ' =0%');

      _SetCarryDigitSettings(95, 95, 95, 95, 95, 95);

      // all carry digits
      CheckTrue(_AcceptedRate('555 + 777', {MaxAnswer=}2000) > 75{%}, LastTestAsString + ' >75%');
      CheckTrue(_AcceptedRate('555 - 77', {MaxAnswer=}2000) > 75{%}, LastTestAsString + ' >75%');
      // no carry digits
      CheckTrue(_AcceptedRate('111 + 222', {MaxAnswer=}2000) < 25{%}, LastTestAsString + ' <25%');
      CheckTrue(_AcceptedRate('777 - 333', {MaxAnswer=}2000) < 25{%}, LastTestAsString + ' <25%');

      _SetCarryDigitSettings(50, 50, 50, 50, 50, 50);

      // all carry digits
      CheckTrue(_AcceptedRate('555 + 777', {MaxAnswer=}2000) > 25{%}, LastTestAsString + ' >25%');
      CheckTrue(_AcceptedRate('555 - 77', {MaxAnswer=}2000) > 25{%}, LastTestAsString + ' >25%');
      // no carry digits
      CheckTrue(_AcceptedRate('111 + 222', {MaxAnswer=}2000) > 25{%}, LastTestAsString + ' >25%');
      CheckTrue(_AcceptedRate('777 - 333', {MaxAnswer=}2000) > 25{%}, LastTestAsString + ' >25%');

      _SetCarryDigitSettings(5, 5, 5, 5, 5, 5);

      // all carry digits
      CheckTrue(_AcceptedRate('555 + 777', {MaxAnswer=}2000) < 25{%}, LastTestAsString + ' <25%');
      CheckTrue(_AcceptedRate('555 - 77', {MaxAnswer=}2000) < 25{%}, LastTestAsString + ' <25%');
      // no carry digits
      CheckTrue(_AcceptedRate('111 + 222', {MaxAnswer=}2000) > 75{%}, LastTestAsString + ' >75%');
      CheckTrue(_AcceptedRate('777 - 333', {MaxAnswer=}2000) > 75{%}, LastTestAsString + ' >75%');

      _SetCarryDigitSettings(1, 1, 1, 1, 1, 1);

      // all carry digits
      CheckTrue(_AcceptedRate('555 + 777', {MaxAnswer=}2000) = 0{%}, LastTestAsString + ' =0%');
      CheckTrue(_AcceptedRate('555 - 77', {MaxAnswer=}2000) = 0{%}, LastTestAsString + ' =0%');
      // no carry digits
      CheckTrue(_AcceptedRate('111 + 222', {MaxAnswer=}2000) = 100{%}, LastTestAsString + ' =100%');
      CheckTrue(_AcceptedRate('777 - 333', {MaxAnswer=}2000) = 100{%}, LastTestAsString + ' =100%');

      _SetCarryDigitSettings(99, 99, 99, 99, 99, 99);

      // all carry digits
      CheckTrue(_AcceptedRate('555555 + 777777', {MaxAnswer=}2000000) = 100{%}, LastTestAsString + ' = 100%');
      CheckTrue(_AcceptedRate('555555 - 77777', {MaxAnswer=}2000000) = 100{%}, LastTestAsString + ' = 100%');
      // no carry digits
      CheckTrue(_AcceptedRate('111111 + 222222', {MaxAnswer=}2000000) = 0{%}, LastTestAsString + ' = 0%');
      CheckTrue(_AcceptedRate('777777 - 333333', {MaxAnswer=}2000000) = 0{%}, LastTestAsString + ' = 0%');

      _SetCarryDigitSettings(95, 95, 95, 95, 95, 95);

      // all carry digits
      CheckTrue(_AcceptedRate('555555 + 777777', {MaxAnswer=}2000000) > 75{%}, LastTestAsString + ' >75%');
      CheckTrue(_AcceptedRate('555555 - 77777', {MaxAnswer=}2000000) > 75{%}, LastTestAsString + ' >75%');
      // no carry digits
      CheckTrue(_AcceptedRate('111111 + 222222', {MaxAnswer=}2000000) < 25{%}, LastTestAsString + ' <25%');
      CheckTrue(_AcceptedRate('777777 - 333333', {MaxAnswer=}2000000) < 25{%}, LastTestAsString + ' <25%');

      _SetCarryDigitSettings(50, 50, 50, 50, 50, 50);

      // all carry digits
      CheckTrue(_AcceptedRate('555555 + 777777', {MaxAnswer=}2000000) > 25{%}, LastTestAsString + ' >25%');
      CheckTrue(_AcceptedRate('555555 - 77777', {MaxAnswer=}2000000) > 25{%}, LastTestAsString + ' >25%');
      // no carry digits
      CheckTrue(_AcceptedRate('111111 + 222222', {MaxAnswer=}2000000) > 25{%}, LastTestAsString + ' >25%');
      CheckTrue(_AcceptedRate('777777 - 333333', {MaxAnswer=}2000000) > 25{%}, LastTestAsString + ' >25%');

      _SetCarryDigitSettings(5, 5, 5, 5, 5, 5);

      // all carry digits
      CheckTrue(_AcceptedRate('555555 + 777777', {MaxAnswer=}2000000) < 25{%}, LastTestAsString + ' <25%');
      CheckTrue(_AcceptedRate('555555 - 77777', {MaxAnswer=}2000000) < 25{%}, LastTestAsString + ' <25%');
      // no carry digits
      CheckTrue(_AcceptedRate('111111 + 222222', {MaxAnswer=}2000000) > 75{%}, LastTestAsString + ' >75%');
      CheckTrue(_AcceptedRate('777777 - 333333', {MaxAnswer=}2000000) > 75{%}, LastTestAsString + ' >75%');

      _SetCarryDigitSettings(1, 1, 1, 1, 1, 1);

      // all carry digits
      CheckTrue(_AcceptedRate('555555 + 777777', {MaxAnswer=}2000000) = 0{%}, LastTestAsString + ' =0%');
      CheckTrue(_AcceptedRate('555555 - 77777', {MaxAnswer=}2000000) = 0{%}, LastTestAsString + ' =0%');
      // no carry digits
      CheckTrue(_AcceptedRate('111111 + 222222', {MaxAnswer=}2000000) = 100{%}, LastTestAsString + ' =100%');
      CheckTrue(_AcceptedRate('777777 - 333333', {MaxAnswer=}2000000) = 100{%}, LastTestAsString + ' =100%');
    end;
  finally
    FreeAndNil(Problem);
  end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

{ TCustomProblemEngineOptionsProtectedTests }

procedure TCustomProblemEngineOptionsProtectedTests.GetEnforceMinimumProblemValue_SmokeTest;
var
  ProblemType: TProblemTypeRange;
begin
  for ProblemType := Low(TProblemTypeRange) to High(TProblemTypeRange) do
  begin
    FPEOptions.FOptionApplyTables := False;
    FPEOptions.FOptionFractionEnforceValueLimit := False;

    // non-fractions
    CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10, {AIsFraction=}False));
    CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}100, {AIsFraction=}False));
    CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}1000, {AIsFraction=}False));
    CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10000, {AIsFraction=}False));
    // fractions (same result)
    CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10, {AIsFraction=}True));
    CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}100, {AIsFraction=}True));
    CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}1000, {AIsFraction=}True));
    CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10000, {AIsFraction=}True));

    FPEOptions.FOptionApplyTables := True;
    FPEOptions.FOptionFractionEnforceValueLimit := False;

    if (ProblemType = PT_MULTIPLY) or (ProblemType = PT_DIVIDE) then
    begin
      CheckFalse(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10, {AIsFraction=}False));
      CheckFalse(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}100, {AIsFraction=}False));
    end
    else
    begin
      CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10, {AIsFraction=}False));
      CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}100, {AIsFraction=}False));
    end;

    CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}1000, {AIsFraction=}False));
    CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10000, {AIsFraction=}False));

    FPEOptions.FOptionApplyTables := False;
    FPEOptions.FOptionFractionEnforceValueLimit := True;

    // non-fractions:
    CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10, {AIsFraction=}False));
    CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10000, {AIsFraction=}False));
    // fractions:
    CheckFalse(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10, {AIsFraction=}True));
    CheckFalse(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10000, {AIsFraction=}True));

    // odd combination, but for completeness sake...
    FPEOptions.FOptionApplyTables := True;
    FPEOptions.FOptionFractionEnforceValueLimit := True;

    if (ProblemType = PT_MULTIPLY) or (ProblemType = PT_DIVIDE) then
    begin
      // non-fractions, but is table -> False
      CheckFalse(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10, {AIsFraction=}False));
      // value>100, no tables -> True
      CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10000, {AIsFraction=}False));
    end
    else
    begin
      CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10, {AIsFraction=}False));
      CheckTrue(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10000, {AIsFraction=}False));
    end;
    // fractions:
    CheckFalse(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10, {AIsFraction=}True));
    CheckFalse(FPEOptions.GetEnforceMinimumProblemValue(ProblemType, {AAnswerProblemValue=}10000, {AIsFraction=}True));
  end;
end;

{ TCustomProblemEngineOptionsTests }

procedure TCustomProblemEngineOptionsTests.Literals_Check;
begin
  {$WARNINGS OFF} // Comparison always evaluates to True
  CheckTrue(ULTRALOW_PRIORITY < VERYLOW_PRIORITY);
  CheckTrue(VERYLOW_PRIORITY < LOW_PRIORITY);
  CheckTrue(LOW_PRIORITY < NORMAL_PRIORITY);
  CheckTrue(NORMAL_PRIORITY < HIGH_PRIORITY);
  CheckTrue(HIGH_PRIORITY <= 2500);
  {$WARNINGS ON}
end;

procedure TCustomProblemEngineOptionsTests.RecommendedMinimumAnswerValue_BugFix_LowestValue_ShouldBeAtLeast10;
begin
  CheckTrue(FPEOptions.RecommendedMinimumAnswerValue(PT_ADD) >= MIN_ANSWERVALUE_PROBLEMENGINE);
  CheckTrue(FPEOptions.RecommendedMinimumAnswerValue(PT_SUBTRACT) >= MIN_ANSWERVALUE_PROBLEMENGINE);
  CheckTrue(FPEOptions.RecommendedMinimumAnswerValue(PT_MULTIPLY) >= MIN_ANSWERVALUE_PROBLEMENGINE);
  CheckTrue(FPEOptions.RecommendedMinimumAnswerValue(PT_DIVIDE) >= MIN_ANSWERVALUE_PROBLEMENGINE);
end;

procedure TCustomProblemEngineOptionsTests.RecommendedMinimumAnswerValue_SmokeTest_Money;

  procedure _CheckAll(const AExpectedValue: TProblemInteger);
  begin
    CheckEquals(AExpectedValue, FPEOptions.RecommendedMinimumAnswerValue(PT_ADD));
    CheckEquals(AExpectedValue, FPEOptions.RecommendedMinimumAnswerValue(PT_SUBTRACT));
    CheckEquals(AExpectedValue, FPEOptions.RecommendedMinimumAnswerValue(PT_MULTIPLY));
    CheckEquals(AExpectedValue, FPEOptions.RecommendedMinimumAnswerValue(PT_DIVIDE));
  end;

begin
  SetCurrencyDecimals(0);
  FPEOptions.SetOptionDecimalOccPerc(ddsMoney, {Enable=}True);
  FPEOptions.FOptionMoneyStyle := mySimpleValues;
  _CheckAll(500);

  SetCurrencyDecimals(1);
  _CheckAll(500);
  SetCurrencyDecimals(2);
  _CheckAll(500);
  SetCurrencyDecimals(3);
  _CheckAll(5000);
  SetCurrencyDecimals(4);
  _CheckAll(50000);
  SetCurrencyDecimals(5);
  _CheckAll(500000);
  SetCurrencyDecimals(6);
  _CheckAll(MAX_PROBLEMVALUE_VALUE);
  SetCurrencyDecimals(7);
  _CheckAll(MAX_PROBLEMVALUE_VALUE);
  SetCurrencyDecimals(8);
  _CheckAll(MAX_PROBLEMVALUE_VALUE);
  SetCurrencyDecimals(9);
  _CheckAll(MAX_PROBLEMVALUE_VALUE);

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TCustomProblemEngineOptionsTests.RecommendedMinimumAnswerValue_BugFix_ShouldWorkForCurrencyDecimals_GreaterThan6;
begin
  SetCurrencyDecimals(MAX_DECIMALS_LENGTH + 3);

  FPEOptions.SetOptionDecimalOccPerc(ddsMoney, {Enable=}True);
  FPEOptions.FOptionMoneyStyle := mySimpleValues;

  ExpectedException := nil;
  FPEOptions.RecommendedMinimumAnswerValue(PT_ADD);
  CheckTrue(True, 'No exceptions were raised, no range check errors');

  // other code-path
  SetCurrencyDecimals(2);

  ExpectedException := nil;
  FPEOptions.RecommendedMinimumAnswerValue(PT_ADD);
  CheckTrue(True, 'No exceptions were raised, no range check errors');

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TCustomProblemEngineOptionsTests.RecommendedMinimumAnswerValue_ShouldWorkFor_NormalDecimalsOf6;
begin
  FPEOptions.SetOptionDecimalOccPerc(ddsDecimals, {Enable=}True);
  FPEOptions.FOptionDecimalsVary := False;
  FPEOptions.FOptionMaxNumberOfDecimals := MAX_DECIMALS_LENGTH;

  ExpectedException := nil;
  FPEOptions.RecommendedMinimumAnswerValue(PT_ADD);
  CheckTrue(True, 'No exceptions were raised, no range check errors');

  // other code-path
  FPEOptions.FOptionDecimalsVary := True;

  ExpectedException := nil;
  FPEOptions.RecommendedMinimumAnswerValue(PT_ADD);
  CheckTrue(True, 'No exceptions were raised, no range check errors');

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TCustomProblemEngineOptionsTests.ConvertProblemValueToEndValue_SmokeTest;
var
  BaseValue: TProblemInteger;
  i: Integer;
begin
  BaseValue := 200;
  for i := 0 to 99 do
  begin
    CheckEquals(200, FPEOptions.ConvertProblemValueToEndValue(BaseValue + i, 0));
    CheckEquals(205, FPEOptions.ConvertProblemValueToEndValue(BaseValue + i, 5));
    CheckEquals(209, FPEOptions.ConvertProblemValueToEndValue(BaseValue + i, 9));
    CheckEquals(210, FPEOptions.ConvertProblemValueToEndValue(BaseValue + i, 10));
    CheckEquals(215, FPEOptions.ConvertProblemValueToEndValue(BaseValue + i, 15));
    CheckEquals(225, FPEOptions.ConvertProblemValueToEndValue(BaseValue + i, 25));
    CheckEquals(250, FPEOptions.ConvertProblemValueToEndValue(BaseValue + i, 50));
    CheckEquals(299, FPEOptions.ConvertProblemValueToEndValue(BaseValue + i, 99));
  end;

  // no exceptions for these cases:
  // ProblemValue < EndValue
  CheckEquals(50, FPEOptions.ConvertProblemValueToEndValue({ProblemValue}50, {EndValue}55));
  // ProblemValue < 10
  CheckEquals(6, FPEOptions.ConvertProblemValueToEndValue({ProblemValue}6, {EndValue}55));
  // ProblemValue & EndValue < 10 (other code-path)
  CheckEquals(6, FPEOptions.ConvertProblemValueToEndValue({ProblemValue}6, {EndValue}5));
end;

procedure TCustomProblemEngineOptionsTests.ProblemCompliesWithOptions_AcceptanceTest_EnforceMinProblemValue;
var
  Problem: TProblem;
begin

  Problem := TProblem.Create;
  try
    FPEOptions.SetOptionDecimalOccPerc(ddsNonDecimals, {Enable=}True);
    Problem.ParseFromString('8 * 725', DEFAULT_PROBLEMTYPEOPERATORS);

    // enforce minimum value: 8 * 725 = 5800 < 60% of 10000 -> False
    FPEOptions.FOptionMinimumValuePerc := 60;
    CheckFalse(Call_ProblemCompliesWithOptions(Problem, {AMaxAnswer}10000, {PriorityCtr}1, nil));

    // enforce minimum value: 8 * 725 = 5800 > 55% of 10000 -> True
    FPEOptions.FOptionMinimumValuePerc := 55;
    CheckTrue(Call_ProblemCompliesWithOptions(Problem, {AMaxAnswer}10000, {PriorityCtr}1, nil));

    // enforce minimum value: 8 * 725 = 5800 > 55% of 5801 -> True
    FPEOptions.FOptionMinimumValuePerc := 55;
    CheckTrue(Call_ProblemCompliesWithOptions(Problem, {AMaxAnswer}5801, {PriorityCtr}1, nil));


    FPEOptions.ResetOptions;
    FPEOptions.SetOptionDecimalOccPerc(ddsMoney, {Enable=}True);
    FPEOptions.FOptionMoneyStyle := mySimpleValuesAnd5And9s;
    SetCurrencyDecimals(3);
    Problem.ParseFromString('8 * $0.725', DEFAULT_PROBLEMTYPEOPERATORS);

    // enforce minimum value: 8 * 725 = 5800 < 60% of 10000 -> False
    FPEOptions.FOptionMinimumValuePerc := 60;
    CheckFalse(Call_ProblemCompliesWithOptions(Problem, {AMaxAnswer}10000, {PriorityCtr}1, nil));

    // enforce minimum value: 8 * 725 = 5800 > 55% of 10000 -> True
    FPEOptions.FOptionMinimumValuePerc := 55;
    CheckTrue(Call_ProblemCompliesWithOptions(Problem, {AMaxAnswer}10000, {PriorityCtr}1, nil));

    // enforce minimum value: 8 * 725 = 5800 > 55% of 5801 -> True
    FPEOptions.FOptionMinimumValuePerc := 55;
    CheckTrue(Call_ProblemCompliesWithOptions(Problem, {AMaxAnswer}5801, {PriorityCtr}1, nil));

    FPEOptions.ResetOptions;
    FPEOptions.SetOptionDecimalOccPerc(ddsFractions, {Enable=}True);
    FPEOptions.FOptionFractionGenerateStyle := fgsMaxDenominator;
    FPEOptions.FOptionFractionMaxDenValue := 100;

    FPEOptions.FOptionFractionEnforceValueLimit := False;
    Problem.ParseFromString('58 + 1|100', DEFAULT_PROBLEMTYPEOPERATORS);
    // fail for the right reason
    Assert(FPEOptions.FractionsComplyWithOptions(Problem.iProblemType, High(TDenominatorValueSegment), Problem.pvValueA, Problem.pvValueB, Problem.pvCorrectAnswer, {LowPriority}False));

    Assert(Problem.GetHighestValueAsIntConvention = 5800); // answer 58 1|100 -> 5800

    // enforce minimum value: 58 + 1|100 = 58 1|100 == 5800 < 60% of 10000 -> False
    FPEOptions.FOptionMinimumValuePerc := 60;
    CheckFalse(Call_ProblemCompliesWithOptions(Problem, {AMaxAnswer}10000, {PriorityCtr}1, nil));

    // enforce minimum value: 58 + 1|100 = 58 1|100 == 5800 > 55% of 10000 -> True
    FPEOptions.FOptionMinimumValuePerc := 55;
    CheckTrue(Call_ProblemCompliesWithOptions(Problem, {AMaxAnswer}10000, {PriorityCtr}1, nil));

    // enforce minimum value: 58 + 1|100 = 58 1|100 == 5800 > 55% of 5801 -> True
    FPEOptions.FOptionMinimumValuePerc := 55;
    CheckTrue(Call_ProblemCompliesWithOptions(Problem, {AMaxAnswer}5801, {PriorityCtr}1, nil));


    // skip value check, because fractions are generated with a low valuepart (<10), like 5 1|100, 10 1|2 etc.
    FPEOptions.FOptionFractionEnforceValueLimit := True;

    // skip check minimum value: 58 + 1|100 = 58 1|100 == 5800 -> always True
    FPEOptions.FOptionMinimumValuePerc := 60;
    CheckTrue(Call_ProblemCompliesWithOptions(Problem, {AMaxAnswer}10000, {PriorityCtr}1, nil));

    // skip check minimum value: 58 + 1|100 = 58 1|100 == 5800 -> always True
    FPEOptions.FOptionMinimumValuePerc := 55;
    CheckTrue(Call_ProblemCompliesWithOptions(Problem, {AMaxAnswer}10000, {PriorityCtr}1, nil));

    // skip check minimum value: 58 + 1|100 = 58 1|100 == 5800 -> always True
    FPEOptions.FOptionMinimumValuePerc := 55;
    CheckTrue(Call_ProblemCompliesWithOptions(Problem, {AMaxAnswer}5801, {PriorityCtr}1, nil));


    // tables
    FPEOptions.ResetOptions;
    FPEOptions.SetOptionDecimalOccPerc(ddsNonDecimals, {Enable=}True);
    FPEOptions.FOptionApplyTables := False;
    Problem.ParseFromString('5*9', DEFAULT_PROBLEMTYPEOPERATORS);

    // 5*9=45 < 60% * 100 -> False
    FPEOptions.FOptionMinimumValuePerc := 60;
    CheckFalse(Call_ProblemCompliesWithOptions(Problem, {AMaxAnswer}100, {PriorityCtr}1, nil));

    // skip check, accept all table problems
    // 5*9=45 < 60% * 100 -> no check, so True
    FPEOptions.FOptionApplyTables := True;
    FPEOptions.FOptionMinimumValuePerc := 60;
    CheckTrue(Call_ProblemCompliesWithOptions(Problem, {AMaxAnswer}100, {PriorityCtr}1, nil));

    Problem.ParseFromString('12*9', DEFAULT_PROBLEMTYPEOPERATORS);

    // if answer is nontable then do check
    FPEOptions.FOptionMinimumValuePerc := 60;
    // 12*9=108 < 60%*200 -> False
    CheckFalse(Call_ProblemCompliesWithOptions(Problem, {AMaxAnswer}200, {PriorityCtr}1, nil));
  finally
    FreeAndNil(Problem);
  end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TCustomProblemEngineOptionsTests.ProblemCompliesWithOptions_CarryDigits_AcceptanceTest_ShortRun;
begin
  ProblemCompliesWithOptions_CarryDigits_AcceptanceTest({ARepeatCount=}1);
end;

{ TCustomProblemEngineOptionsSlowTests }

procedure TCustomProblemEngineOptionsSlowTests.ProblemCompliesWithOptions_CarryDigits_AcceptanceTest_LongRun;
begin
  ProblemCompliesWithOptions_CarryDigits_AcceptanceTest({ARepeatCount=}50);
end;

{ TBaseProblemEngineTests }

procedure TBaseProblemEngineTests.SetUp;
begin
  inherited;

  FProblemEngine := TProblemEngineCracker.Create;
  FHistoryList := TProblemList.Create;
  Assert(FHistoryList.OwnsObjects);
end;

procedure TBaseProblemEngineTests.TearDown;
begin
  FreeAndNil(FProblemEngine);
  FreeAndNil(FHistoryList);

  inherited;
end;

function TBaseProblemEngineTests.Call_ProblemEngine_CreateProblem(const AProblemType: TProblemTypeRange;
  const AMaxAnswer: TProblemInteger; const AHistoryList: TProblemList): TProblem;
var
  Align: TProblemValueAlign;
begin
  Result := TProblem.Create;
  Result.iProblemType := AProblemType;

  FLastProblemGenerateCount := FProblemEngine.CreateProblem(
   {AProblemType}Result.iProblemType,
   {AMaximumAnswer=}AMaxAnswer,
   {AForceMaxDenominatorValueSegment=}High( TDenominatorValueSegment ),
   {AFHistoryList=}AHistoryList,
   {AProblemOutA=}Result.pvValueA,
   {AProblemOutB=}Result.pvValueB
  );

  // better performance because correctanswer is cached
  Result.SetReadOnly;

  InitProblemValueAlign(Align);
  Align.bAlignMoneyStyle := True;
  Align.bAlignPercentageStyle := True;
  FLastProblemAsText := '[MaxAnswer=' + IntToStr(AMaxAnswer) + '] ' +  Result.GetProblemText([toDisplaySymbol, toIncludeAnswer, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS) + ' Attempt#=' + IntToStr(FLastProblemGenerateCount);
end;

function TBaseProblemEngineTests.Call_ProblemEngine_CreateFractionProblem(const AProblemType: TProblemTypeRange;
 const AMaxAnswer: TProblemInteger; const ASegment: TDenominatorValueSegment; const AHistoryList: TProblemList): TProblem;
var
  Align: TProblemValueAlign;
begin
  Result := TProblem.Create;
  Result.iProblemType := AProblemType;

  FLastProblemGenerateCount := FProblemEngine.CreateProblem(
   {AProblemType}Result.iProblemType,
   {AMaximumAnswer=}AMaxAnswer,
   {AForceMaxDenominatorValueSegment=}ASegment,
   {AFHistoryList=}AHistoryList,
   {AProblemOutA=}Result.pvValueA,
   {AProblemOutB=}Result.pvValueB
  );

  // better performance because correctanswer is cached
  Result.SetReadOnly;
  
  InitProblemValueAlign(Align);
  Align.bAlignMoneyStyle := True;
  Align.bAlignPercentageStyle := True;
  FLastProblemAsText := '[MaxAnswer=' + IntToStr(AMaxAnswer) + '] ' +  Result.GetProblemText([toDisplaySymbol, toIncludeAnswer, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS) + ' Attempt#=' + IntToStr(FLastProblemGenerateCount);
end;


procedure TBaseProblemEngineTests.CreateProblem_Tables_RegressionTest(const ARepeatCount: Integer);
var
  prProblem: TProblem;
  i, j, RepeatLoop: Integer;
  GenerateCtr: Integer;
  LastProblem: string;
begin
  SetCurrencyDecimals(2);

  FProblemEngine.FOptionApplyTables := True;
  FProblemEngine.FOptionMinimumValuePerc := 0;

  for RepeatLoop := 0 to ARepeatCount do
  begin
    FHistoryList.Clear;

    for i := 0 to 99 do
    begin
      prProblem := TProblem.Create;
      prProblem.iProblemType := PT_MULTIPLY;
      GenerateCtr := FProblemEngine.CreateProblem(
       {AProblemType}PT_MULTIPLY,
       {AMaximumAnswer=}MAX_MULTIPLICATIONTABLE_TOTAL,
       {AForceMaxDenominatorValueSegment=}High( TDenominatorValueSegment ),
       {AFHistoryList=}FHistoryList,
       {AProblemOutA=}prProblem.pvValueA,
       {AProblemOutB=}prProblem.pvValueB
      );

      LastProblem := '[i=' + IntToStr(i) + ']   ' + prProblem.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS) + ' Attempt#=' + IntToStr(GenerateCtr);

      FHistoryList.Add(prProblem);

      // should have no problem creating these problems
      CheckTrue(GenerateCtr > 0, 'Failed to generate table-problem:' + LastProblem);
      if i < 95 then
        CheckTrue(GenerateCtr < VERYLOW_PRIORITY, 'Performance-test: Table problem took a long time to generate:' + LastProblem)
      else
        // last few problems are harder
        CheckTrue(GenerateCtr < HIGH_PRIORITY, 'Performance-test: Table problem took a long time to generate:' + LastProblem);

      CheckTrue(prProblem.pvValueA.iValue <= MAX_MULTIPLICATIONTABLE, LastProblem);
      CheckTrue(prProblem.pvValueB.iValue <= MAX_MULTIPLICATIONTABLE, LastProblem);
      CheckTrue(prProblem.pvCorrectAnswer.iValue <= MAX_MULTIPLICATIONTABLE_TOTAL, LastProblem);
    end;

    CheckEquals(100, FHistoryList.Count);

    for j := 0 to FHistoryList.Count - 1 do
      for i := 0 to FHistoryList.Count - 1 do
        if i <> j then
          // all problems in list should be unique
          CheckFalse(FHistoryList[i].ProblemsEqual(FHistoryList[j]));
  end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TBaseProblemEngineTests.CreateProblem_ShouldReturnMoneyProblems_ForRecommendedMinimumAnswerValue(const ARepeatCount: Integer; const AExportToClipboard: Boolean; const ASampleOnly: Boolean);
var
  prProblem: TProblem;
  i: Integer;
  ProblemType: TProblemTypeRange;
  MoneyStyle: TMoneyStyle;
  CurrentCurrencyDecimals: Integer;
  LastProblem: string;
  MaxAnswer: TProblemInteger;

var
  Output: TStringList;
begin
  SetCurrencyDecimals(2);

  FProblemEngine.SetOptionDecimalOccPerc(ddsMoney, {Enable=}True);
  FProblemEngine.FOptionMinimumValuePerc := 60;

  Output := TStringList.Create;

  try
    for CurrentCurrencyDecimals := 0 to 6 do
    begin
      if ASampleOnly and (CurrentCurrencyDecimals in [1, 3, 4, 5]) then
        Continue;

      SetCurrencyDecimals(CurrentCurrencyDecimals);

      for MoneyStyle := mySimpleValues to High(TMoneyStyle) do
      begin
        if ASampleOnly and (MoneyStyle <> mySimpleValuesAnd5And9s) then
          Continue;

        FProblemEngine.FOptionMoneyStyle := MoneyStyle;
        FHistoryList.Clear;

        if AExportToClipboard then
          Output.Add(Format('[CD=%d][MoneyStyle=%s]', [CurrencyDecimals, GetEnumName(TypeInfo(TMoneyStyle), Ord(MoneyStyle))]));

        for ProblemType := Low(TProblemTypeRange) to High(TProblemTypeRange) do
        begin
          MaxAnswer := FProblemEngine.RecommendedMinimumAnswerValue(ProblemType);
          for i := 0 to ARepeatCount do
          begin
            // use big maxanswer value to support high number of CurrencyDecimals
            prProblem := Call_ProblemEngine_CreateProblem(ProblemType, {MaxAnswer=}MaxAnswer, FHistoryList);

            LastProblem := Format('[CD=%d][MoneyStyle=%s][MaxAnswer=%d][i=%d]' + FLastProblemAsText, [CurrencyDecimals, GetEnumName(TypeInfo(TMoneyStyle), Ord(MoneyStyle)), MaxAnswer, i]);

            CheckFalse(prProblem.bContainsFractionValues);
            CheckTrue(prProblem.bContainsMoneyValues, LastProblem);

            CheckTrue(FProblemEngine.GetEnforceMinimumProblemValue(prProblem.iProblemType, MaxAnswer, {AIsFraction=}prProblem.bContainsFractionValues));

            case prProblem.iProblemType of
              PT_ADD, PT_SUBTRACT:
                begin
                  CheckTrue(prProblem.pvValueA.eStyle = vsMoney, 'pvValueA money expected ' + LastProblem);
                  CheckTrue(prProblem.pvValueB.eStyle = vsMoney, 'pvValueB money expected ' + LastProblem);
                end;
              PT_MULTIPLY, PT_DIVIDE:
                begin
                  CheckTrue((prProblem.pvValueA.eStyle = vsMoney)or(prProblem.pvValueB.eStyle = vsMoney), 'pvValueA or pvValueB money expected ' + LastProblem);
                end;
            else
              Assert(False);
            end;

            // answervalue should normally be >60% of max answer value
            if FLastProblemGenerateCount < NORMAL_PRIORITY then
            case prProblem.iProblemType of
              PT_ADD, PT_MULTIPLY:
                CheckTrue(prProblem.pvCorrectAnswer.iValue >= FProblemEngine.FOptionMinimumValuePerc * MaxAnswer/ 100,
                  Format('AnswerValue=%d >= ExpectedValue=%d LastProblem=%s', [prProblem.pvCorrectAnswer.iValue, Trunc(FProblemEngine.FOptionMinimumValuePerc * MaxAnswer/ 100), LastProblem]));
            else
              CheckTrue(prProblem.pvValueA.iValue >= FProblemEngine.FOptionMinimumValuePerc * MaxAnswer/ 100,
                Format('pvValueA=%d >= ExpectedValue=%d LastProblem=%s', [prProblem.pvValueA.iValue, Trunc(FProblemEngine.FOptionMinimumValuePerc * MaxAnswer/ 100), LastProblem]));
            end;

            if FLastProblemGenerateCount < ULTRALOW_PRIORITY then
            begin
              if prProblem.iProblemType = PT_MULTIPLY then
              begin
                CheckTrue(prProblem.pvValueA.eStyle = vsNormal, LastProblem);
                CheckTrue(prProblem.pvValueA.iValue <= 10, LastProblem);
              end;

              if prProblem.iProblemType = PT_DIVIDE then
              begin
                CheckTrue(prProblem.pvValueB.eStyle = vsNormal, LastProblem);
                CheckTrue(prProblem.pvValueB.iValue <= 10, LastProblem);
              end;
            end;

            if FLastProblemGenerateCount < NORMAL_PRIORITY then
              CheckTrue(prProblem.GetHighestValueAsIntConvention <= FProblemEngine.RecommendedMinimumAnswerValue(ProblemType), LastProblem);

            if i < 75 then
              // should be easy to generate
              CheckTrue(FLastProblemGenerateCount < VERYLOW_PRIORITY, LastProblem)
            else
              if i < 175 then
                // after a while it becomes harder to meet the minvalueperc requirement
                CheckTrue(FLastProblemGenerateCount < NORMAL_PRIORITY, LastProblem)
              else
                // history grows larger, harder too generate problems
                // some requirements are dropped after NORMAL_PRIORITY, so it should easily succeed under NORMAL_PRIORITY + 50
                CheckTrue(FLastProblemGenerateCount < NORMAL_PRIORITY + 50, LastProblem);

            FHistoryList.Add(prProblem);

            Output.Add(LastProblem);
          end;
        end;
      end;
    end;

  finally
    if AExportToClipboard then
      Clipboard.AsText := Output.Text;

    FreeAndNil(Output);
  end;
end;

procedure TBaseProblemEngineTests.CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_Decimals(const ARepeatCount: Integer);
var
  prProblem: TProblem;
  PercStyle: TPercentageStyle;
  LastProblem: string;
  CurrentDecimals: TDecimalDigits;
  RecMaxAnswer: TProblemInteger;
  i: Integer;
begin
  FHistoryList.Clear;
  FProblemEngine.SetOptionDecimalOccPerc(ddsDecimals, {Enable=}True);
  FProblemEngine.FOptionPercentageAllocPerc := 100;
  FProblemEngine.FOptionMaxNumberOfDecimals := 0;
  FProblemEngine.FOptionMinimumValuePerc := 60;
  FProblemEngine.FOptionDecimalsVary := False;

  for CurrentDecimals := 1 to MAX_DECIMALS_LENGTH do
  begin
    FProblemEngine.FOptionMaxNumberOfDecimals := CurrentDecimals;

    for PercStyle := pcSimpleValues to High(TPercentageStyle) do
    begin
      FProblemEngine.FOptionPercentageStyle := PercStyle;
      FHistoryList.Clear;
      RecMaxAnswer := FProblemEngine.RecommendedMinimumAnswerValue(PT_MULTIPLY);
       
      for i := 1 to ARepeatCount do
      begin
        prProblem := Call_ProblemEngine_CreateProblem(PT_MULTIPLY, RecMaxAnswer, FHistoryList);

        LastProblem := '[Dec=' + IntToStr(CurrentDecimals) + '][PercSt=' + IntToStr(Ord(PercStyle))
          + '][i=' + IntToStr(i) + '] ' + FLastProblemAsText;

        FHistoryList.Add(prProblem);

        if not prProblem.bContainsPercentageValues then
          // if problemengine failed to generate percentage then skip (this is another issue)
          Break;

        CheckTrue(prProblem.pvValueA.iValueAsIntegerConvention <= RecMaxAnswer, LastProblem);
        CheckTrue(prProblem.pvValueB.iValueAsIntegerConvention <= RecMaxAnswer, LastProblem);
        CheckTrue(prProblem.pvCorrectAnswer.iValueAsIntegerConvention <= RecMaxAnswer, LastProblem);
        CheckTrue(prProblem.GetHighestValueAsIntConvention <= RecMaxAnswer, LastProblem);
      end;
    end;
  end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TBaseProblemEngineTests.CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_NonDecimals(const ARepeatCount: Integer);
var
  prProblem: TProblem;
  PercStyle: TPercentageStyle;
  LastProblem: string;
  RecMaxAnswer: TProblemInteger;
  i: Integer;
begin
  FHistoryList.Clear;
  FProblemEngine.SetOptionDecimalOccPerc(ddsNonDecimals, {Enable=}True);
  FProblemEngine.FOptionPercentageAllocPerc := 100;
  FProblemEngine.FOptionMinimumValuePerc := 60;
  FProblemEngine.FOptionDecimalsVary := False;

  for PercStyle := pcSimpleValues to High(TPercentageStyle) do
  begin
    FProblemEngine.FOptionPercentageStyle := PercStyle;
    FHistoryList.Clear;
    RecMaxAnswer := FProblemEngine.RecommendedMinimumAnswerValue(PT_MULTIPLY);
    for i := 1 to ARepeatCount do
    begin
      prProblem := Call_ProblemEngine_CreateProblem(PT_MULTIPLY, RecMaxAnswer, FHistoryList);

      LastProblem := '[Dec=0][PercSt=' + IntToStr(Ord(PercStyle))
        + '][i=' + IntToStr(i) + '] ' + FLastProblemAsText;

      FHistoryList.Add(prProblem);

      if not prProblem.bContainsPercentageValues then
        // if problemengine failed to generate percentage then skip (this is another issue)
        Break;

      CheckTrue(prProblem.pvValueA.iValueAsIntegerConvention <= RecMaxAnswer, LastProblem);
      CheckTrue(prProblem.pvValueB.iValueAsIntegerConvention <= RecMaxAnswer, LastProblem);
      CheckTrue(prProblem.pvCorrectAnswer.iValueAsIntegerConvention <= RecMaxAnswer, LastProblem);
      CheckTrue(prProblem.GetHighestValueAsIntConvention <= RecMaxAnswer, LastProblem);
    end;
  end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TBaseProblemEngineTests.CreateProblem_ShouldReturnFractionProblems_ForRecommendedMinimumAnswerValue(const ARepeatCount: Integer);
var
  prProblem: TProblem;
  i: Integer;
  ProblemType: TProblemTypeRange;
  Segment: TDenominatorValueSegment;
  RecMinAnswer: TProblemInteger;
  LastProblem: string;
  DenStyle: TFractionDenominatorCountStyle;
  SkipGenerate2DensCheck: Boolean;
begin
  FProblemEngine.SetOptionDecimalOccPerc(ddsFractions, {Enable=}True);

  FProblemEngine.FOptionMinimumValuePerc := 60;
  FProblemEngine.FOptionFractionEnforceValueLimit := True;
  {
      FOptionFractionsAllowSegmentedDenValues,
    FOptionFractionsHigherDenValues,
    FOptionFractionsNoValueOnlyFraction: Boolean;
    FOptionFractionGenerateStyle: TFractionDenominatorGenerateStyle;
    FOptionFractionValuesInBits: Integer;
    FOptionFractionMaxDenValue: Integer;
    FOptionFractionDenMaxSegmentValue: TDenominatorValueSegment;
    FOptionFractionStartupSegmentStyle: TFractionStartupSegmentStyle;

    FOptionFractionDenCountSubtract,
    FOptionFractionDenCountMultiplyDivide: TFractionDenominatorCountStyle;

}

    // TODO -cUnittest: add more loops for ProblemEngine settings
    for DenStyle := Low(TFractionDenominatorCountStyle) to High(TFractionDenominatorCountStyle) do
    begin
      FProblemEngine.FOptionFractionDenCountSubtract := DenStyle;
      FProblemEngine.FOptionFractionDenCountMultiplyDivide := DenStyle;

      for Segment := 1 to High(TDenominatorValueSegment) do
      begin
        FHistoryList.Clear;
        FProblemEngine.FOptionFractionDenMaxSegmentValue := Segment;

        for ProblemType := Low(TProblemTypeRange) to High(TProblemTypeRange) do
        begin
          RecMinAnswer := FProblemEngine.RecommendedMinimumAnswerValue(ProblemType);
          for i := 0 to ARepeatCount do
          begin
            prProblem := Call_ProblemEngine_CreateFractionProblem(ProblemType, RecMinAnswer, Segment, FHistoryList);

            LastProblem := '[i=' + IntToStr(i) + '][DenStyle=' + IntToStr(Ord(DenStyle)) + '][Segment=' + IntToStr(Ord(Segment)) + '] ' + FLastProblemAsText + '[AnswerIntConv=' + IntToStr(prProblem.GetHighestValueAsIntConvention) + '][History#=' + IntToStr(FHistoryList.Count);

            SkipGenerate2DensCheck := False;
            if DenStyle = fcsAlways2Fractions then
              if Ord(Segment) <= 3 then
                SkipGenerate2DensCheck := True;

            if not SkipGenerate2DensCheck then
            begin
//              if FLastProblemGenerateCount > VERYLOW_PRIORITY then
//                TProblemScenarioUtils.CopyProblemListAsCSVToClipboard(FHistoryList);

              // should be easy to generate
              CheckTrue(FLastProblemGenerateCount < VERYLOW_PRIORITY, LastProblem);
            end
            else
              CheckTrue(FLastProblemGenerateCount < NORMAL_PRIORITY, LastProblem);

            CheckTrue(prProblem.bContainsFractionValues, LastProblem);
            CheckTrue(prProblem.GetHighestValueAsIntConvention <= FProblemEngine.RecommendedMinimumAnswerValue(ProblemType), LastProblem);

            // TODO -cUnittest: Not finished, add more checks here

            FHistoryList.Add(prProblem);

            if SkipGenerate2DensCheck then
              Continue;

            case ProblemType of
              PT_ADD: CheckTrue((prProblem.pvValueA.eStyle = vsFraction) and (prProblem.pvValueB.eStyle = vsFraction), LastProblem);

              PT_SUBTRACT:
                begin
                  case FProblemEngine.FOptionFractionDenCountSubtract of
                    fcsAlways1Fraction:
                      CheckTrue((prProblem.pvValueA.eStyle = vsFraction) xor (prProblem.pvValueB.eStyle = vsFraction), LastProblem);
                    fcsAlways2Fractions:
                      CheckTrue((prProblem.pvValueA.eStyle = vsFraction) and (prProblem.pvValueB.eStyle = vsFraction), LastProblem);
                  end;
                end;

              PT_MULTIPLY:
                begin
                  case FProblemEngine.FOptionFractionDenCountMultiplyDivide of
                    fcsAlways1Fraction:
                      CheckTrue((prProblem.pvValueA.eStyle = vsFraction) xor (prProblem.pvValueB.eStyle = vsFraction), LastProblem);
                    fcsAlways2Fractions:
                      CheckTrue((prProblem.pvValueA.eStyle = vsFraction) and (prProblem.pvValueB.eStyle = vsFraction), LastProblem);
                  end;
                end;

              PT_DIVIDE:
                begin
                  case FProblemEngine.FOptionFractionDenCountMultiplyDivide of
                    fcsAlways1Fraction:
                      CheckTrue((prProblem.pvCorrectAnswer.eStyle = vsFraction) xor (prProblem.pvValueB.eStyle = vsFraction), LastProblem);
                    fcsAlways2Fractions:
                      CheckTrue((prProblem.pvCorrectAnswer.eStyle = vsFraction) and (prProblem.pvValueB.eStyle = vsFraction), LastProblem);
                  end;
                end;
            else
              Assert(False);
            end;
          end;
        end;

//        if (Segment = 1) and (DenStyle = fcsAlways2Fractions) then
//          TProblemScenarioUtils.CopyProblemListAsCSVToClipboard(FHistoryList);
      end;
    end;
end;

procedure TBaseProblemEngineTests.CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Fractions(const ARepeatCount: Integer);
var
  prProblem: TProblem;
  i: Integer;
  ProblemType: TProblemTypeRange;
  Segment: TDenominatorValueSegment;
  RecMinAnswer: TProblemInteger;
  LastProblem: string;
begin
  FProblemEngine.SetOptionDecimalOccPerc(ddsFractions, {Enable=}True);

  FProblemEngine.FOptionMinimumValuePerc := 60;
  FProblemEngine.FOptionFractionEnforceValueLimit := True;

    for Segment := 1 to High(TDenominatorValueSegment) do
    begin
      FProblemEngine.FOptionFractionDenMaxSegmentValue := Segment;

      for ProblemType := Low(TProblemTypeRange) to High(TProblemTypeRange) do
      begin
        RecMinAnswer := FProblemEngine.RecommendedMinimumAnswerValue(ProblemType);
        for i := 0 to ARepeatCount do
        begin
          prProblem := Call_ProblemEngine_CreateFractionProblem(ProblemType, RecMinAnswer, Segment, FHistoryList);

          LastProblem := '[i=' + IntToStr(i) + '][Segment=' + IntToStr(Ord(Segment)) + '] ' + FLastProblemAsText + '[AnswerIntConv=' + IntToStr(prProblem.GetHighestValueAsIntConvention) + ']';

          // should be easy to generate
          CheckTrue(FLastProblemGenerateCount < VERYLOW_PRIORITY, LastProblem);

          // TODO -cUnittest: Not finished, add more checks here
          CheckTrue(prProblem.bContainsFractionValues, LastProblem);
          CheckTrue(prProblem.GetHighestValueAsIntConvention <= RecMinAnswer, LastProblem);

          FHistoryList.Add(prProblem);
        end;
      end;
    end;
end;

{ TProblemEngineProtectedTests }

procedure TProblemEngineProtectedTests.GetAcceptGeneratedProblem_Test;

(*
  TDecimalDisplayStyle = (
    ddsNonDecimals,
    ddsDecimals,
    ddsMoney,
//    ddsPercentages_obsolete,
    ddsFractions,
    ddsUnitLength,
    ddsUnitWeight,
    ddsUnitVolume
    );

*)

var
  List: TProblemList;
  ps: TProblemScenario;
  ExpectedTrue: TDecimalDisplayStyleSet;
  Style: TDecimalDisplayStyle;
  PercentageGenerated: Boolean;
  LastProblem: string;
  i: Integer;
begin
  List := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    ExpectedTrue := []; // init
    for Style := Low(TDecimalDisplayStyle) to High(TDecimalDisplayStyle) do
    begin
      for ps := Low(TProblemScenario) to High(TProblemScenario) do
      begin
        case ps of
          psSimpleAdd              { 1+2                             = 3              }: ExpectedTrue := [ddsNonDecimals];
          psSimpleSubtract         { 2-1                             = 1              }: ExpectedTrue := [ddsNonDecimals];
          psSimpleMultiply         { 2x3                             = 6              }: ExpectedTrue := [ddsNonDecimals];
          psSimpleDivide           { 4:2                             = 2              }: ExpectedTrue := [ddsNonDecimals];
          psLargestValue           { 9999998-1                       = 9999997        }: ExpectedTrue := [ddsNonDecimals];
          psDecimals               { 1.2+3.4                         = 4.6            }: ExpectedTrue := [ddsDecimals];
          psDecimalsSmallest       { 1.000002+3.000004               = 4.000006       }: ExpectedTrue := [ddsDecimals];
          psDecimalAnswer          { 3:1000                          = 0.003          }: ExpectedTrue := [ddsDecimals];
          psPercentage             { 45%x100                         = 45             }: ExpectedTrue := [ddsNonDecimals];
          psMoney                  { $1.20+$3.40                     = $ 4.60         }: ExpectedTrue := [ddsMoney];
          psMoneyPercentage        { 25%x$5.00                       = $ 1.25         }: ExpectedTrue := [ddsMoney];
          psEqualSimpleFraction    { 1 1|5+2 1|5                     = 3 2|5          }: ExpectedTrue := [ddsFractions];
          psUnsimplifiedFraction   { 1 2|8+2 2|8                     = 3 1|2          }: ExpectedTrue := [ddsFractions];
          psUnequalSimpleFraction  { 1 1|2+1 1|3                     = 2 5|6          }: ExpectedTrue := [ddsFractions];
          psFractionLargeDen       { 1 3|500+2 999|1000              = 4 1|200        }: ExpectedTrue := [ddsFractions];
          psFractionLargeNum       { 1 9999998|1000 + 2 9999999|1000 = 20002 997|1000 }: ExpectedTrue := [ddsFractions];
          psFractionNoValues       { 1|4+1|3                         = 7|12           }: ExpectedTrue := [ddsFractions];
          psDivisionFractionAnswer { 1:3                             = 1|3            }: ExpectedTrue := [ddsFractions];
          psFractionDecimalsMix    { 1.25+2 1|2                      = 3 3|4          }: ExpectedTrue := [ddsDecimals, ddsFractions];
          psFractionMoneyMix       { 1|4x$4.00                       = $ 1.00         }: ExpectedTrue := [ddsMoney, ddsFractions];
          psFractionPercentageMix  { 25%x1|2                         = 1|8            }: ExpectedTrue := [ddsFractions];
        else
          Assert(False);
        end;

        PercentageGenerated := ps in [psPercentage, psMoneyPercentage, psFractionPercentageMix];

        LastProblem := '[Style='+ IntToStr(Ord(Style)) +  '] '+  List[Ord(ps)].GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS);

        CheckEquals(Style in ExpectedTrue, FProblemEngine.GetAcceptGeneratedProblem(Style, List[Ord(ps)], PercentageGenerated), LastProblem);
      end;
    end;

    List.Clear;

    // 100*45%=45
    List.Add(TProblem.Create);
    List.Items[List.Count - 1].ParseFromString('100*45%', DEFAULT_PROBLEMTYPEOPERATORS);

    // 50%*101=50.5
    List.Add(TProblem.Create);
    List.Items[List.Count - 1].ParseFromString('50%*101', DEFAULT_PROBLEMTYPEOPERATORS);

    // 101*50%=50.5
    List.Add(TProblem.Create);
    List.Items[List.Count - 1].ParseFromString('101*50%', DEFAULT_PROBLEMTYPEOPERATORS);

    // 200%*10.5=21
    List.Add(TProblem.Create);
    List.Items[List.Count - 1].ParseFromString('200%*10.5', DEFAULT_PROBLEMTYPEOPERATORS);

    // 10.5*200%=21
    List.Add(TProblem.Create);
    List.Items[List.Count - 1].ParseFromString('10.5*200%', DEFAULT_PROBLEMTYPEOPERATORS);

    // Additional tests
    for Style := Low(TDecimalDisplayStyle) to High(TDecimalDisplayStyle) do
    begin
      for i := 0 to List.Count - 1 do
      begin
        case i of
          0 {100*45%} : ExpectedTrue := [ddsNonDecimals]; // answer has no decimals
          1 {50%*101} : ExpectedTrue := [ddsDecimals]; // answer has decimals
          2 {101*50%} : ExpectedTrue := [ddsDecimals]; // answer has decimals
          3 {200%*10.5} : ExpectedTrue := [ddsDecimals]; // value has decimals
          4 {10.5*200%} : ExpectedTrue := [ddsDecimals]; // value has decimals
        else
          Assert(False);
        end;

        PercentageGenerated := i in [0, 1, 2];

        LastProblem := '[Style='+ IntToStr(Ord(Style)) +  '] '+  List[i].GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS);
        CheckEquals(Style in ExpectedTrue, FProblemEngine.GetAcceptGeneratedProblem(Style, List[i], PercentageGenerated), LastProblem);
      end;
    end;

  finally
     FreeAndNil(List);
  end;

  if INCLUDE_UNITS then
    Fail('This test does not cover unit problems');
end;

{ TProblemEngineTests }

procedure TProblemEngineTests.CreateProblem_ShouldReturnMoneyProblems_ForRecommendedMinimumAnswerValue_ShortRun;
begin
  CreateProblem_ShouldReturnMoneyProblems_ForRecommendedMinimumAnswerValue({ARepeatCount=}3, {AExportToClipboard}False, {ASampleOnly}False);
end;

procedure TProblemEngineTests.CreateProblem_ShouldNotReturnMoneyProblems_ForVeryLowValues;
var
  prProblem: TProblem;
  ProblemType: TProblemTypeRange;
  MoneyStyle: TMoneyStyle;
const
  TEST_MAX_ANSWERVALUE_VERYLOW = 10;
begin

  // Test very low values
  FHistoryList.Clear;
  SetCurrencyDecimals(2);
  FProblemEngine.SetOptionDecimalOccPerc(ddsMoney, {Enable=}True);

  for MoneyStyle := mySimpleValues to High(TMoneyStyle) do
  begin
    FProblemEngine.FOptionMoneyStyle := MoneyStyle;

    for ProblemType := Low(TProblemTypeRange) to High(TProblemTypeRange) do
    begin
      prProblem := Call_ProblemEngine_CreateProblem(ProblemType, TEST_MAX_ANSWERVALUE_VERYLOW, FHistoryList);

      FHistoryList.Add(prProblem);

      // money is requested, but not possible due to low maxvalue
      // test to see if the function CreateProblem handles this without trouble
      CheckTrue((prProblem.pvValueA.eStyle = vsNormal) and (prProblem.pvValueB.eStyle = vsNormal), FLastProblemAsText);
    end;
  end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TProblemEngineTests.CreateProblem_BugFix_ShouldNotRaiseExceptions_For6CurrencyDecimals;
var
  prProblem: TProblem;
begin
  // Windows offers currency decimals up to 9
  SetCurrencyDecimals(MAX_DECIMALS_LENGTH + 3);

  FProblemEngine.SetOptionDecimalOccPerc(ddsMoney, {Enable=}True);
  FProblemEngine.FOptionMoneyStyle := mySimpleValues;

  prProblem := TProblem.Create;
  try
    ExpectedException := nil;

    FProblemEngine.CreateProblem(
     {AProblemType}PT_ADD,
     {AMaximumAnswer=}MAX_PROBLEMVALUE_VALUE,
     {AForceMaxDenominatorValueSegment=}High( TDenominatorValueSegment ),
     {AFHistoryList=}nil,
     {AProblemOutA=}prProblem.pvValueA,
     {AProblemOutB=}prProblem.pvValueB
    );

    CheckTrue(True, 'No exceptions were raised, no range check errors');
  finally
    FreeAndNil(prProblem);
  end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TProblemEngineTests.CreateProblem_ShouldNotRaiseExceptions_For6NormalDecimals;
var
  prProblem: TProblem;
begin
  FProblemEngine.SetOptionDecimalOccPerc(ddsDecimals, {Enable=}True);
  FProblemEngine.FOptionDecimalsVary := False;
  FProblemEngine.FOptionMaxNumberOfDecimals := MAX_DECIMALS_LENGTH;
  FProblemEngine.FOptionMinimumValuePerc := 60;

  prProblem := TProblem.Create;
  try
    ExpectedException := nil;

    FProblemEngine.CreateProblem(
     {AProblemType}PT_ADD,
     {AMaximumAnswer=}10,
     {AForceMaxDenominatorValueSegment=}High( TDenominatorValueSegment ),
     {AFHistoryList=}nil,
     {AProblemOutA=}prProblem.pvValueA,
     {AProblemOutB=}prProblem.pvValueB
    );

    CheckTrue(True, 'No exceptions were raised, no range check errors');
  finally
    FreeAndNil(prProblem);
  end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TProblemEngineTests.CreateProblem_ShouldEasilyCreate_Division_For0CurrencyDecimals;
var
  prProblem: TProblem;
  i: Integer;
begin
  SetCurrencyDecimals(0);
  FProblemEngine.SetOptionDecimalOccPerc(ddsMoney, {Enable=}True);
  FProblemEngine.FOptionDecimalsVary := False;
  FProblemEngine.FOptionMaxNumberOfDecimals := 0;
  FProblemEngine.FOptionMinimumValuePerc := 60;
  FProblemEngine.FOptionMoneyStyle := mySimpleValuesAnd5And9s;

  for i := 0 to 99 do
  begin
    prProblem := Call_ProblemEngine_CreateProblem(PT_DIVIDE, {MaxAnswer}10, {HistoryList}nil);

    CheckTrue(FLastProblemGenerateCount < VERYLOW_PRIORITY, FLastProblemAsText);
    CheckTrue(prProblem.bContainsMoneyValues);

    FreeAndNil(prProblem);
  end;

  // extra test: same for nondecimals
  FProblemEngine.SetOptionDecimalOccPerc(ddsMoney, {Enable=}False);
  FProblemEngine.SetOptionDecimalOccPerc(ddsNonDecimals, {Enable=}True);
  CheckEquals(100, FProblemEngine.aOptionDecimalOccPerc[ddsNonDecimals]);

  for i := 0 to 99 do
  begin
    prProblem := Call_ProblemEngine_CreateProblem(PT_DIVIDE, {MaxAnswer}10, {HistoryList}nil);

    CheckTrue(FLastProblemGenerateCount < VERYLOW_PRIORITY, FLastProblemAsText);
    CheckFalse(prProblem.bContainsMoneyValues);

    FreeAndNil(prProblem);
  end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TProblemEngineTests.CreateProblem_ShouldReturnDecimalProblems_ForRecommendedMinimumAnswerValue;
var
  prProblem: TProblem;
  ProblemType: TProblemTypeRange;
  LastProblem: string;
  CurrentDecimals: TDecimalDigits;
begin
  FHistoryList.Clear;
  FProblemEngine.SetOptionDecimalOccPerc(ddsDecimals, {Enable=}True);
  FProblemEngine.FOptionDecimalsVary := False;

  for CurrentDecimals := 1 to 6 do
  begin
    FProblemEngine.FOptionMaxNumberOfDecimals := CurrentDecimals;
    FHistoryList.Clear;

    for ProblemType := Low(TProblemTypeRange) to High(TProblemTypeRange) do
    begin
      prProblem := Call_ProblemEngine_CreateProblem(ProblemType, FProblemEngine.RecommendedMinimumAnswerValue(ProblemType), FHistoryList);

      LastProblem := '[Dec=' + IntToStr(CurrentDecimals) + ']' + FLastProblemAsText;
      FHistoryList.Add(prProblem);

      CheckEquals(CurrentDecimals, prProblem.GetNumberOfDecimals, 'Unexpected nr of decimals ' + LastProblem);

      CheckTrue(prProblem.GetHighestValueAsIntConvention <= FProblemEngine.RecommendedMinimumAnswerValue(ProblemType), LastProblem);

      // should be easy to generate
      CheckTrue(FLastProblemGenerateCount < VERYLOW_PRIORITY, LastProblem);

      OutputDebugString(PChar(LastProblem));
    end;
  end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TProblemEngineTests.CreateProblem_BugFix_DecimalProblems_Division_DoNotRejectBasedOnAnswerDecimals;
var
  prProblem: TProblem;
begin
  FProblemEngine.SetOptionDecimalOccPerc(ddsDecimals, {Enable=}True);
  FProblemEngine.FOptionDecimalsVary := False;
  FProblemEngine.FOptionMaxNumberOfDecimals := 2;

  prProblem := Call_ProblemEngine_CreateProblem(PT_DIVIDE, 1000, nil);

  CheckEquals(FProblemEngine.FOptionMaxNumberOfDecimals, prProblem.GetNumberOfDecimals, 'Unexpected nr of decimals ' + FLastProblemAsText);

  // should be easy to generate
  CheckTrue(FLastProblemGenerateCount < VERYLOW_PRIORITY, FLastProblemAsText);

  FreeAndNil(prProblem);

  // should still work correctly
  prProblem := Call_ProblemEngine_CreateProblem(PT_MULTIPLY, 1000, nil);

  CheckEquals(FProblemEngine.FOptionMaxNumberOfDecimals, prProblem.GetNumberOfDecimals, 'Unexpected nr of decimals ' + FLastProblemAsText);
  // should be easy to generate
  CheckTrue(FLastProblemGenerateCount < VERYLOW_PRIORITY, FLastProblemAsText);

  FreeAndNil(prProblem);
end;

procedure TProblemEngineTests.CreateProblem_SmokeTest_DecimalProblems_VaryingDecimals_ShouldReturnAllDecimalDigitsInRange;
var
  prProblem: TProblem;
  ProblemType: TProblemTypeRange;
  LastProblem: string;
  CurrentDecimals: TDecimalDigits;
  i, j: Integer;
  DecimalWasGenerated: array[1..6] of integer;
begin
  FProblemEngine.SetOptionDecimalOccPerc(ddsDecimals, {Enable=}True);
  FProblemEngine.FOptionDecimalsVary := True;

  Assert(High(TDecimalDigits) = 6);
  for CurrentDecimals := 1 to 6 do
  begin
    for ProblemType := Low(TProblemTypeRange) to High(TProblemTypeRange) do
    begin
      DecimalWasGenerated[1] := 0;
      DecimalWasGenerated[2] := 0;
      DecimalWasGenerated[3] := 0;
      DecimalWasGenerated[4] := 0;
      DecimalWasGenerated[5] := 0;
      DecimalWasGenerated[6] := 0;

      for i := 0 to 99 do
      begin
        FProblemEngine.FOptionMaxNumberOfDecimals := CurrentDecimals;
        FHistoryList.Clear;

        prProblem := Call_ProblemEngine_CreateProblem(ProblemType, MAX_PROBLEMVALUE_VALUE, FHistoryList);

        LastProblem := '[Dec=' + IntToStr(CurrentDecimals) + '][i=' + IntToStr(i) + '] ' + FLastProblemAsText;

        FHistoryList.Add(prProblem);

        // should be easy to generate
        CheckTrue(FLastProblemGenerateCount < 999, LastProblem);

        Inc(DecimalWasGenerated[prProblem.GetNumberOfDecimals]);

        CheckNotEquals(0, prProblem.GetNumberOfDecimals, LastProblem);
      end;

      for j := 1 to CurrentDecimals do
        CheckTrue(DecimalWasGenerated[j] >= 5, Format('At least 5 of Decimal=%d should be generated - CurrentDecimals=%d ProblemType=%d', [j, CurrentDecimals, ProblemType]));

      // internal check
      Assert(DecimalWasGenerated[1] + DecimalWasGenerated[2] + DecimalWasGenerated[3] + DecimalWasGenerated[4]
        + DecimalWasGenerated[5] + DecimalWasGenerated[6] = 100);
    end;
  end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TProblemEngineTests.CreateProblem_ShouldReturnNonDecimalProblems_ForRecommendedMinimumAnswerValue;
var
  prProblem: TProblem;
  ProblemType: TProblemTypeRange;
begin
  FHistoryList.Clear;
  FProblemEngine.SetOptionDecimalOccPerc(ddsNonDecimals, {Enable=}True);
  FProblemEngine.FOptionDecimalsVary := False;

    FProblemEngine.FOptionMaxNumberOfDecimals := 0;
    FHistoryList.Clear;

    for ProblemType := Low(TProblemTypeRange) to High(TProblemTypeRange) do
    begin
      prProblem := Call_ProblemEngine_CreateProblem(ProblemType,  FProblemEngine.RecommendedMinimumAnswerValue(ProblemType), FHistoryList);

      FHistoryList.Add(prProblem);

      CheckTrue(prProblem.pvValueA.eStyle = vsNormal, FLastProblemAsText);
      CheckTrue(prProblem.pvValueB.eStyle = vsNormal, FLastProblemAsText);
      CheckTrue(prProblem.pvCorrectAnswer.eStyle = vsNormal, FLastProblemAsText);
      CheckEquals(0, prProblem.pvValueA.iDecimals, FLastProblemAsText);
      CheckEquals(0, prProblem.pvValueB.iDecimals, FLastProblemAsText);
      CheckEquals(0, prProblem.pvCorrectAnswer.iDecimals, FLastProblemAsText);

      // should be easy to generate
      CheckTrue(FLastProblemGenerateCount < VERYLOW_PRIORITY, FLastProblemAsText);

      OutputDebugString(PChar(FLastProblemAsText));
    end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TProblemEngineTests.CreateProblem_ShouldReturnNonDecimalPercentageProblems_RecommendedMinimumAnswerValue_SimpleTest;
var
  prProblem: TProblem;
  PercStyle: TPercentageStyle;
  LastProblem: string;
  i: Integer;
begin
  FHistoryList.Clear;
  FProblemEngine.SetOptionDecimalOccPerc(ddsNonDecimals, {Enable=}True);
  FProblemEngine.FOptionPercentageAllocPerc := 100;
  FProblemEngine.FOptionMaxNumberOfDecimals := 0;
  FProblemEngine.FOptionMinimumValuePerc := 60;
  FProblemEngine.FOptionDecimalsVary := False;

  for PercStyle := pcSimpleValues to High(TPercentageStyle) do
  begin
    FHistoryList.Clear;

    for i := 0 to 10 do
    begin
      FProblemEngine.FOptionPercentageStyle := PercStyle;

      prProblem := Call_ProblemEngine_CreateProblem(PT_MULTIPLY, FProblemEngine.RecommendedMinimumAnswerValue(PT_MULTIPLY), FHistoryList);

      LastProblem := '[Dec=0][PercSt=' + IntToStr(Ord(PercStyle)) + '][i=' + IntToStr(i) + '] ' + FLastProblemAsText;

      FHistoryList.Add(prProblem);

      CheckTrue(prProblem.bContainsPercentageValues, LastProblem);
      CheckTrue(prProblem.GetHighestValueAsIntConvention <= FProblemEngine.RecommendedMinimumAnswerValue(PT_MULTIPLY), LastProblem);

      // should be easy to generate
      CheckTrue(FLastProblemGenerateCount < VERYLOW_PRIORITY, LastProblem);

      // no more checks in this simple test
    end;
  end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TProblemEngineTests.CreateProblem_ShouldReturnDecimalPercentageProblems_Decimals_RecommendedMinimumAnswerValue_SimpleTest;
var
  prProblem: TProblem;
  PercStyle: TPercentageStyle;
  LastProblem: string;
  CurrentDecimals: TDecimalDigits;
  i: Integer;
  ActualDec: TDecimalDigits;
begin
  FHistoryList.Clear;
  FProblemEngine.SetOptionDecimalOccPerc(ddsDecimals, {Enable=}True);
  FProblemEngine.FOptionPercentageAllocPerc := 100;
  FProblemEngine.FOptionMaxNumberOfDecimals := 0;
  FProblemEngine.FOptionMinimumValuePerc := 60;
  FProblemEngine.FOptionDecimalsVary := False;

  for CurrentDecimals := 1 to MAX_DECIMALS_LENGTH do
  begin
    FProblemEngine.FOptionMaxNumberOfDecimals := CurrentDecimals;

    for PercStyle := pcSimpleValues to High(TPercentageStyle) do
    begin
      FProblemEngine.FOptionPercentageStyle := PercStyle;
      FHistoryList.Clear;

      for i := 1 to 50 do
      begin
        prProblem := Call_ProblemEngine_CreateProblem(PT_MULTIPLY, FProblemEngine.RecommendedMinimumAnswerValue(PT_MULTIPLY), FHistoryList);

        LastProblem := '[Dec=' + IntToStr(CurrentDecimals) + '][PercSt=' + IntToStr(Ord(PercStyle))
          + '][i=' + IntToStr(i) + '] ' + FLastProblemAsText;

        FHistoryList.Add(prProblem);

        CheckTrue(prProblem.bContainsPercentageValues, LastProblem);

        // cache for performance
        ActualDec := prProblem.GetNumberOfDecimals;
        if ActualDec > PERC_DECIMALS_LENGTH then
          CheckTrue((ActualDec = CurrentDecimals) or (ActualDec = CurrentDecimals - 1), LastProblem);

        // should be easy to generate
        CheckTrue(FLastProblemGenerateCount < VERYLOW_PRIORITY, LastProblem);

      end;
    end;
  end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TProblemEngineTests.CreateProblem_BugFix_ShouldReturnDecimalPercentageProblems_PercBetween1and9_Decimals;
var
  prProblem: TProblem;
  LastProblem: string;
  CurrentDecimals: TDecimalDigits;
  GeneratedCount: Integer;
  i: Integer;
begin
  FHistoryList.Clear;
  FProblemEngine.SetOptionDecimalOccPerc(ddsDecimals, {Enable=}True);
  FProblemEngine.FOptionPercentageAllocPerc := 100;
  FProblemEngine.FOptionMaxNumberOfDecimals := 0;
  FProblemEngine.FOptionMinimumValuePerc := 60;
  FProblemEngine.FOptionDecimalsVary := False;

  for CurrentDecimals := 1 to MAX_DECIMALS_LENGTH do
  begin
    FProblemEngine.FOptionMaxNumberOfDecimals := CurrentDecimals;
    FHistoryList.Clear;
    GeneratedCount := 0;

    for i := 0 to 99 do
    begin
      FProblemEngine.FOptionPercentageStyle := pcSimpleValuesAnd5AndLow;

      prProblem := Call_ProblemEngine_CreateProblem(PT_MULTIPLY, FProblemEngine.RecommendedMinimumAnswerValue(PT_MULTIPLY), FHistoryList);

      LastProblem := '[Dec=' + IntToStr(CurrentDecimals) + '][i=' + IntToStr(i) + '] ' + FLastProblemAsText;

      FHistoryList.Add(prProblem);

      CheckTrue(prProblem.bContainsPercentageValues, LastProblem);
      // should be easy to generate
      CheckTrue(FLastProblemGenerateCount < VERYLOW_PRIORITY, LastProblem);

      if prProblem.pvValueA.eStyle = vsPercentage then
        if prProblem.pvValueA.iValue < 10 then
          Inc(GeneratedCount);
      if prProblem.pvValueB.eStyle = vsPercentage then
        if prProblem.pvValueB.iValue < 10 then
          Inc(GeneratedCount);
    end;

    CheckTrue(GeneratedCount > 2, 'Percentages with low values should be generated');
  end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TProblemEngineTests.CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_NonDecimals_ShortRun;
begin
  CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_NonDecimals({ARepeatCount}25);
end;

procedure TProblemEngineTests.CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_Decimals_ShortRun;
begin
  CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_Decimals({ARepeatCount}25);
end;

procedure TProblemEngineTests.CreateProblem_Percentages_ShouldNotCreateALotOf_50Percent_Problems_NonIssue;
var
  prProblem: TProblem;
  LastProblem: string;
  i: Integer;
  FiftyPercCount: Integer;
begin
  FHistoryList.Clear;
  FProblemEngine.SetOptionDecimalOccPerc(ddsDecimals, {Enable=}True);
  FProblemEngine.FOptionPercentageAllocPerc := 100;
  FProblemEngine.FOptionMinimumValuePerc := 60;
  FProblemEngine.FOptionDecimalsVary := False;

  FProblemEngine.FOptionMaxNumberOfDecimals := 1;

  FProblemEngine.FOptionPercentageStyle := pcSimpleValuesAnd5AndLow;
  FHistoryList.Clear;

  FiftyPercCount := 0;
  for i := 1 to 200 do
  begin
    prProblem := Call_ProblemEngine_CreateProblem(PT_MULTIPLY, 2000, FHistoryList);

    LastProblem := '[Dec=1][PercSt=pcSimpleValuesAnd5AndLow][i=' + IntToStr(i) + '] ' + FLastProblemAsText;

    FHistoryList.Add(prProblem);

    CheckTrue(prProblem.bContainsPercentageValues, LastProblem);
    CheckTrue(prProblem.pvValueA.eStyle = vsPercentage, LastProblem);
    if prProblem.pvValueA.iValue = 50 then
      Inc(FiftyPercCount);
  end;

  CheckTrue(FiftyPercCount < 200 div 10, 'More than 10% of perc problems generated had a value of 50%');

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TProblemEngineTests.CreateProblem_Tables_RegressionTest_ShortRun;
begin
  CreateProblem_Tables_RegressionTest({ARepeatCount=}1);
end;

procedure TProblemEngineTests.CreateProblem_ShouldReturnFractionProblems_ForRecommendedMinimumAnswerValue_ShortRun;
begin
  CreateProblem_ShouldReturnFractionProblems_ForRecommendedMinimumAnswerValue({ARepeatCount=}1);
end;

procedure TProblemEngineTests.CreateProblem_BugFix_Fraction_ValuesTooLow_DivisionBy1;
var
  prProblem: TProblem;
  i: Integer;
  SingleDenCount: Integer;
  Segment: TDenominatorValueSegment;
  LastProblem: string;
  RecMinAnswer: TProblemInteger;
  EnforceValueLimit: Boolean;
begin
  FProblemEngine.SetOptionDecimalOccPerc(ddsFractions, {Enable=}True);

  FProblemEngine.FOptionMinimumValuePerc := 60;
  for EnforceValueLimit := Low(Boolean) to High(Boolean) do
  begin
    FProblemEngine.FOptionFractionEnforceValueLimit := EnforceValueLimit;

    for Segment := 1 to High(TDenominatorValueSegment) do
    begin
      FProblemEngine.FOptionFractionDenMaxSegmentValue := Segment;
      RecMinAnswer := FProblemEngine.RecommendedMinimumAnswerValue(PT_DIVIDE);
      SingleDenCount := 0;
      FHistoryList.Clear;

      for i := 0 to 49 do
      begin
        prProblem := Call_ProblemEngine_CreateFractionProblem(PT_DIVIDE, RecMinAnswer, Segment, FHistoryList);

        LastProblem := '[EnforceValueLimit=' + BoolToStr(FProblemEngine.FOptionFractionEnforceValueLimit) + '][i=' + IntToStr(i) + '][Segment=' + IntToStr(Ord(Segment)) + '] ' + FLastProblemAsText + '[AnswerIntConv=' + IntToStr(prProblem.GetHighestValueAsIntConvention) + ']';

        CheckTrue(prProblem.bContainsFractionValues, LastProblem);

        if (prProblem.pvValueB.eStyle = vsNormal) then
          CheckTrue(prProblem.pvValueB.iValue > 1, 'Division by 1 not really useful ' + LastProblem);

        if not EnforceValueLimit then
          CheckTrue(prProblem.GetHighestValueAsIntConvention > FProblemEngine.FOptionMinimumValuePerc / 100 * RecMinAnswer, LastProblem);

        FHistoryList.Add(prProblem);

        if FLastProblemGenerateCount > 499 then
        begin
          if FLastProblemGenerateCount < 999 then
          begin
            Inc(SingleDenCount);

            // accept for now
            Continue;
          end;

          CheckTrue(False, LastProblem);
        end;
      end;

      // should be easy to generate
      CheckTrue(SingleDenCount < 2, 'More than 2 were difficult to generate');
    end;
  end;
end;

procedure TProblemEngineTests.CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Fractions_ShortRun;
begin
  CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Fractions({ARepeatCount}3);
end;

procedure TProblemEngineTests.CreateProblem_Fractions_NoValueOnlyFraction;
var
  prProblem: TProblem;
  i: Integer;
  ProblemType: TProblemTypeRange;
  Segment: TDenominatorValueSegment;
  RecMinAnswer: TProblemInteger;
  LastProblem: string;
begin
  FProblemEngine.SetOptionDecimalOccPerc(ddsFractions, {Enable=}True);

  FProblemEngine.FOptionMinimumValuePerc := 60;
  FProblemEngine.FOptionFractionEnforceValueLimit := True;

  FProblemEngine.FOptionFractionsNoValueOnlyFraction := True;

    for Segment := 1 to High(TDenominatorValueSegment) do
    begin
      FProblemEngine.FOptionFractionDenMaxSegmentValue := Segment;

      for ProblemType := Low(TProblemTypeRange) to High(TProblemTypeRange) do
      begin
        RecMinAnswer := FProblemEngine.RecommendedMinimumAnswerValue(ProblemType);
        for i := 0 to 10 do
        begin
          prProblem := Call_ProblemEngine_CreateFractionProblem(ProblemType, RecMinAnswer, Segment, FHistoryList);

          LastProblem := '[i=' + IntToStr(i) + '][Segment=' + IntToStr(Ord(Segment)) + '] ' + FLastProblemAsText + '[AnswerIntConv=' + IntToStr(prProblem.GetHighestValueAsIntConvention) + ']';

          // should be easy to generate
          CheckTrue(FLastProblemGenerateCount < VERYLOW_PRIORITY, LastProblem);

          CheckTrue(prProblem.bContainsFractionValues, LastProblem);

          // at least 1 value or answer should have a "no-value fraction", like 1|2 or 3|4
          CheckTrue(
            ((prProblem.pvCorrectAnswer.eStyle = vsFraction) and (prProblem.pvCorrectAnswer.iValue = 0))
            or ((prProblem.pvValueA.eStyle = vsFraction) and (prProblem.pvValueA.iValue = 0))
            or ((prProblem.pvValueB.eStyle = vsFraction) and (prProblem.pvValueB.iValue = 0)),
            LastProblem);

          FHistoryList.Add(prProblem);
        end;
      end;
    end;
end;

{ TProblemEngineSlowTests }

procedure TProblemEngineSlowTests.CreateProblem_Tables_RegressionTest_LongRun;
begin
  CreateProblem_Tables_RegressionTest({ARepeatCount=}100);
end;

procedure TProblemEngineSlowTests.CreateProblem_ShouldReturnMoneyProblems_ForRecommendedMinimumAnswerValue_LongRun;
begin
  CreateProblem_ShouldReturnMoneyProblems_ForRecommendedMinimumAnswerValue({ARepeatCount=}25, {AExportToClipboard}False, {ASampleOnly}False);
  CreateProblem_ShouldReturnMoneyProblems_ForRecommendedMinimumAnswerValue({ARepeatCount=}200, {AExportToClipboard}False, {ASampleOnly}True);
end;

procedure TProblemEngineSlowTests.CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_Decimals_LongRun;
begin
  CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_Decimals({ARepeatCount}MAX_NUMBER_OF_PROBLEMS);
end;

procedure TProblemEngineSlowTests.CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_NonDecimals_LongRun;
begin
  CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Percentages_NonDecimals({ARepeatCount}MAX_NUMBER_OF_PROBLEMS);
end;

procedure TProblemEngineSlowTests.CreateProblem_ShouldReturnFractionProblems_ForRecommendedMinimumAnswerValue_LongRun;
begin
  CreateProblem_ShouldReturnFractionProblems_ForRecommendedMinimumAnswerValue({ARepeatCount=}50);
end;

procedure TProblemEngineSlowTests.CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Fractions_LongRun;
begin
  CreateProblem_ShouldObserve_IntConventionForMaxAnswer_Fractions({ARepeatCount}50);
end;

{ TProblemEngineKnownIssuesTests }

procedure TProblemEngineKnownIssuesTests.CreateProblem_ShouldBeAbleToReturn_ALotOf_NonDecimalPercentageProblems_ForAllPercentages;
var
  prProblem: TProblem;
  PercStyle: TPercentageStyle;
  LastProblem: string;
  i: Integer;
begin
  FHistoryList.Clear;
  FProblemEngine.SetOptionDecimalOccPerc(ddsNonDecimals, {Enable=}True);
  FProblemEngine.FOptionPercentageAllocPerc := 100;
  FProblemEngine.FOptionMaxNumberOfDecimals := 0;
  FProblemEngine.FOptionMinimumValuePerc := 60;
  FProblemEngine.FOptionDecimalsVary := False;

  for PercStyle := pcSimpleValues to High(TPercentageStyle) do
  begin
    FHistoryList.Clear;

    for i := 1 to MAX_NUMBER_OF_PROBLEMS do
    begin
      FProblemEngine.FOptionPercentageStyle := PercStyle;

      prProblem := Call_ProblemEngine_CreateProblem(PT_MULTIPLY, FProblemEngine.RecommendedMinimumAnswerValue(PT_MULTIPLY), FHistoryList);

      LastProblem := '[Dec=0][PercSt=' + IntToStr(Ord(PercStyle)) + '][i=' + IntToStr(i) + '] ' + FLastProblemAsText;

      FHistoryList.Add(prProblem);

//      OutputDebugString(PChar(LastProblem));

      if i < 100 then
      begin
        CheckTrue(prProblem.bContainsPercentageValues, LastProblem);
        // should be easy to generate
        CheckTrue(FLastProblemGenerateCount < VERYLOW_PRIORITY, LastProblem);
      end
      else
      begin
        // known issue: it is hard to create a lot of unique percentage problems
        CheckFalse(prProblem.IsEmpty, LastProblem);
        CheckTrue(prProblem.IsValid, LastProblem);
      end;
    end;
  end;

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TProblemEngineKnownIssuesTests.CreateProblem_UsingHistoryList_PerformanceTest;
var
  StartTicks: Cardinal;
  TickCount: Cardinal;
  prProblem: TProblem;
  i: Integer;
  ProblemType: TProblemTypeRange;
  TotalGenerateCount: Integer;
  ProblemCount: Integer;
  DebugMessage: string;
begin
  StartTicks := GetTickCount;

  TotalGenerateCount := 0;
  ProblemCount := 0;

  FProblemEngine.SetOptionDecimalOccPerc(ddsMoney, {Enable=}True);
  FProblemEngine.FOptionMinimumValuePerc := 60;

  FHistoryList.Clear;
  FProblemEngine.FOptionMoneyStyle := mySimpleValuesAnd5And9s;

  for ProblemType := Low(TProblemTypeRange) to High(TProblemTypeRange) do
    for i := 0 to 600 do
    begin
      // use big maxanswer value to support high number of CurrencyDecimals
      prProblem := Call_ProblemEngine_CreateProblem(ProblemType, {MaxAnswer=}MAX_PROBLEMVALUE_VALUE, FHistoryList);

      TotalGenerateCount := TotalGenerateCount + FLastProblemGenerateCount;
      Inc(ProblemCount);

      Assert(prProblem.bReadOnly); // <- fixes performance issue
      FHistoryList.Add(prProblem);
    end;

  TickCount := GetTickCount - StartTicks + 1; // avoid div by 0
  DebugMessage := Format('Took %dms Problem#=%d generate#=%d', [TickCount, ProblemCount, TotalGenerateCount]);
  DebugMessage := DebugMessage + Format(' Stats: Problems/msec=%2.1f Generate#/msec=%2.1f', [ProblemCount/TickCount, TotalGenerateCount/TickCOunt]);
  CheckTrue(TickCount < 100, 'Took >100 ms ' + DebugMessage);
end;

procedure TProblemEngineKnownIssuesTests.ProblemValue_SetAnswerForValues_PerformanceTest;
var
  List: TProblemList;
  i: Integer;
  ps: TProblemScenario;
begin
  List := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    for i := 1 to 100000 do
      for ps := Low(TProblemScenario) to High(TProblemScenario) do
        CheckNotEquals(1234567, List[Ord(ps)].pvCorrectAnswer.iValue);

  finally
    FreeAndNil(List);
  end;
end;

procedure TProblemEngineKnownIssuesTests.CreateProblem_CodeRunner_Money_ToClipboard;
begin
  CreateProblem_ShouldReturnMoneyProblems_ForRecommendedMinimumAnswerValue({ARepeatCount}5, {AExportToClipboard}True, {ASampleOnly}False);
end;

initialization
  TestFramework.RegisterTest('Problems.Protected', TCustomProblemEngineOptionsProtectedTests.Suite);
  TestFramework.RegisterTest('Problems', TCustomProblemEngineOptionsTests.Suite);

  // do not register TCustomProblemEngineOptionsSlowTests here
  
  TestFramework.RegisterTest('Problems', TProblemEngineTests.Suite);
  TestFramework.RegisterTest('Problems.Protected', TProblemEngineProtectedTests.Suite);
  // do not register TProblemEngineSlowTests here

  // do not register TProblemEngineKnownIssuesTests here
  
end.
