unit ProblemValueClasses_Tests;

{------------------------------------------------------------------------------+
+-< Original filename: ProblemValueClasses_Tests.pas                           |
|   Original project: RekenTest 4.4                                            |
|   Release date: 22-Feb-2021                                                  |
|   (c) Copyright 2002-2016 by Hendrik Jan Runhaar. All rights reserved.     >-+
|                                                                              |
+-< This Source Code Form is subject to the terms of the                       |
|   Mozilla Public License, v. 2.0. If a copy of the MPL was not distributed   |
|   with this file, You can obtain one at https://mozilla.org/MPL/2.0/       >-+
+------------------------------------------------------------------------------}

{$I RtDefines.inc}

{$IFDEF WINDOWSCOMPATIBLE}
{$WARN SYMBOL_PLATFORM OFF}
{$ENDIF}

interface

uses
  Windows, SysUtils, Classes, ProblemValueTypes, ProblemValueClasses, TestFrameWork,
  ProblemScenarioClasses, TypInfo, BcConstants, RtConstants;

type
  TBaseProblemValueTests = class(TBaseProblemTestCase)
  protected
    AnswerValue: TProblemValue;
    pv, pv1, pv2: TProblemValue;

    procedure PerformAndCheckWholeNumbers(const AProblemType: TProblemTypeRange;
      const AActualValueA, AActualValueB: TProblemInteger);
  public
    procedure SetUp; override;
    procedure TearDown; override;
  end;

  TProblemValueClassesTests = class(TBaseProblemValueTests)
  public

    procedure CopyValues_ShouldCopy_AllMembersForAllStyles;
  published
    procedure ProblemValueSelfTest;
    procedure PROBLEMVALUE_DEBUGGING_ShouldFollow_DEVELOP_VERSION;
    procedure ConstValues_Test;
    procedure Power10_AcceptanceTest;
    procedure SetAnswerForValues_WholeNumbers_ShouldAssignCorrectValues;
    procedure SetAnswerForValues_Decimals_ShouldAssignCorrectValues;
    procedure SetAnswerForValues_Fractions_ShouldAssignCorrectValues;
    procedure SetAnswerForValues_Money_ShouldAssignCorrectValues;
    procedure SetAnswerForValues_Percentages_ShouldAssignCorrectValues;
    procedure SetAnswerForValues_Units_ShouldAssignCorrectValues;
    procedure SetAnswerForValues_HighValues_ShouldnotRaise_Overflows;

    procedure CheckValue_SmokeTest;
    procedure IsValid_SmokeTest;
    procedure TestParseFormString;

    procedure Test_ClearAndAssign;
    procedure Test_ClearAndAssignFraction;

    procedure ConvertFractionToDecimal_ShouldReturn_CorrectNrOfDecimals;
    procedure ConvertFractionToDecimal_ShouldFail_OnInvalidFractions;
    procedure ParseFromString_AssigningNonFractionAfterFraction_ShouldSucceed;
    procedure ParseFromString_WithExtraText_ShouldSucceed;
    procedure ParseFormString_ShouldOrShouldNot_ParseUnitProblems_DependingOnCompilerFlag;
    procedure ParseFormString_ShouldFallbck_ToHardcodedCurrencyOperator;
    procedure AddCurrencySymbol_ShouldSupport_All4CurrencyFormats;
    procedure ConvertAnswerDecimalsToCurrencyDecimals_ExpandDecimals;
    procedure ConvertAnswerDecimalsToCurrencyDecimals_ShrinkDecimals;
    procedure ConvertAnswerDecimalsToCurrencyDecimals_LargeValues;
    procedure Fix_GetProblemValueText_ShouldNotRaiseException_ForHighCurrencyDecimals;
    procedure SetStyle_ShouldNot_RelyOnExceptions_RegressionTest;
    procedure SetStyle_ShouldNot_RelyOnExceptions_Fix;
    procedure GetValueAsIntegerConvention_AcceptanceTest;
    procedure GetValueAsIntegerConvention_ForPercentages;
    procedure GetValueAsIntegerConvention_BugFix_Decimals;
    procedure InconsistencyFix_Percentages_2DecimalsOffsetOrNot;
    procedure GetProblemValueMetrics_SmokeTest_CurrencyDecimals;
    procedure GetProblemValueMetrics_Fix_ShouldNotRemove_TrailingZeros;
    procedure GetProblemValueText_ExtremeValues_ShouldNotRaiseExceptions;
    procedure GetProblemValueText_AcceptanceTest_WithThousandSeparator;
    procedure GetAlignedProblemValueText_BugFix_WhenCurrencyDecimalsIsZero;
    procedure GetAlignedProblemValueText_SmokeTest_ExtremeValuesShouldNotRaiseException;
    procedure Test_GetTruncatedValue;
    procedure ValuesAreEqualBitwise_SmokeTest;
    procedure HasTrailingZeros_SmokeTest;
  end;

  TProblemValueClassesTestsForUnits = class(TBaseProblemValueTests)
  published
    procedure IsValid_ShouldReturnFalse_ForUnitsWithoutUnitStyleDefined;
    procedure UnitStyleSizeValid_ShouldReturnCorrectResult_ForAllSizeStyleCombinations;

    procedure ClearAndAssignUnit_ShouldUse_AssignedUnitStyleAndSize;
    procedure ClearAndAssignUnit_ShouldNotAccept_InvalidValueSizeCombination;
    procedure ClearAndAssignUnit_ShouldNotAccept_InvalidSizeForStyle;
    procedure ClearAndAssignUnit_ShouldNotAccept_UnitStyleNone;

    procedure ConvertUnitToDecimalTextValue;
    procedure ConvertUnitToDecimalValue;

    procedure Test_UnitStyleSizeValid;
    procedure Test_GetUnitStyleSizeEnabled;

    procedure PropertyDisplayUnitValue_ShouldReturn_CorrectDisplayValue;
    procedure PropertyDisplayUnitDecimals_ShouldReturn_CorrectDisplayValue;
  end;

  TProblemValueClassesTestsForThousandSeparator = class(TBaseProblemValueTests)
  private
    function GetStripThousandSeparatorValid(const AInputValue, AExpectedOutputValue: string): Boolean;
    function GetStripThousandSeparatorNoChange(const AInputValue: string): Boolean;

    function CheckStripThousandSeparatorValid(const AInputValue, AExpectedOutputValue: string): Boolean;
    function CheckStripThousandSeparatorNoChange(const AInputValue: string): Boolean;
  published
    procedure InternalValidate_CheckStripThousandSeparatorValid;
    procedure InternalValidate_CheckStripThousandSeparatorNoChange;
    procedure StripThousandSeparator_CommaDot;
    procedure StripThousandSeparator_DotComma;
    procedure StripThousandSeparator_SpaceComma;
    procedure StripThousandSeparator_SpaceDot;
    procedure StripThousandSeparator_SpecialCases;
    procedure StripThousandSeparator_ExtraSpaces;

    procedure ParseFromString_ExistingCodeV430AndEarlier_WithoutThousandSep_ShouldKeepWorking;
    procedure ParseFromString_SimpleValue;
    procedure ParseFromString_SimpleValue_BadFormatsShouldFail;
    procedure ParseFromString_DecimalValue;
    procedure ParseFromString_Money;
    procedure ParseFromString_Percentage;
    procedure ParseFromString_Fractions;
    procedure ParseFromString_Units;

    procedure PostProcessAlignForThousandSeparator_Test;
    procedure GetAlignedProblemValueText_SmokeTest_WithThousandSeparator;
    procedure GetAlignedProblemValueText_NoExtraDigitsFor_ThousandSeparatorNone;
    procedure GetAlignedProblemValueTextRTF_NoExtraDigitsFor_ThousandSeparatorNone;
  public
    // under construction  
    procedure FormatFloat_IndianStyle_Dummy;
  end;

  TProblemValueBulkClassesTests = class(TBaseProblemValueTests)
  published
    procedure BulkTestSimpleOperations_WholeNumbers_Add_CorrectAnswerUpTo1001;
    procedure BulkTestSimpleOperations_WholeNumbers_Subtract_CorrectAnswerUpTo1001;
    procedure BulkTestSimpleOperations_WholeNumbers_Multiply_CorrectAnswerUpTo101;
    procedure BulkTestSimpleOperations_WholeNumbers_Divide_CorrectAnswerUpTo101;
  end;

  TValidateProblemOperatorsMethod = function(
    const AOperators: TProblemTypeOperators): TProblemOperatorsValidation of object;

  TAbstractValidateProblemsOperators = class(TTestCase)
  protected
    FValidateOperatorsMethod: TValidateProblemOperatorsMethod;
  public
    procedure SetUp; override;
    procedure AssignValidateOperatorsMethod; virtual; abstract;
  published
    procedure ValidateProblemsOperators_ShouldReturnOk_ForValidOperators;
    procedure ValidateProblemsOperators_ShouldReturnEqual_ForSomeInvalidOperators;
    procedure ValidateProblemsOperators_ShouldReturnReserved_ForSomeInvalidOperators_version1;
    procedure ValidateProblemsOperators_ShouldReturnReserved_ForSomeInvalidOperators_version2;
    procedure ValidateProblemsOperators_ShouldReturnEmpty_ForSomeInvalidOperators;
    procedure ValidateProblemsOperators_ShouldReturnTooLong_ForSomeInvalidOperators;
    procedure ValidateProblemsOperators_ShouldReturnInvalidChars_ForSomeInvalidOperators;
  end;

  TProblemValidateProblemsOperators = class(TAbstractValidateProblemsOperators)
  public
    procedure AssignValidateOperatorsMethod; override;
  end;

  TProblemClassesTests = class(TBaseProblemTestCase)
  private
    pr: TProblem;
    procedure Validate2plus3andClear(const AProblem: TProblem);
  public
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestParseProblemOperators;
    procedure ParseFromString_ShouldCorrectlyParse_CustomOperators;
    procedure ParseFromString_ShouldBeAbleTo_ParseHardcodedDefaultOperators;
    procedure ParseFromString_ShouldOrShouldNot_ParseUnitProblems_DependingOnCompilerFlag;
    procedure GetHighestValueAsIntConvention_Test;
    procedure Fix_AvoidExceptionWhenCalculating_LargeAnswerValues;
    procedure GetNumberOfDecimals_Test;
    procedure InconsistencyFix_Percentages_2DecimalsOffsetOrNot;
    procedure SetReadOnly_ShouldLock_SetProblemType;
    procedure SetReadOnly_ShouldLock_SetProblemValueA;
    procedure SetReadOnly_ShouldLock_SetProblemValueB;
    procedure SetReadOnly_ShouldStillReturn_CorrectAnswers;
  end;

  TProblemClassesTestsForThousandSeparator  = class(TBaseProblemTestCase)
  private
    pr: TProblem;
  public
    procedure SetUp; override;
    procedure TearDown; override;
  end;

  // TODO -cRefactoring: Merge these tests with TProblemClassesTests
  TProblemClassesTests2 = class(TBaseProblemTestCase)
  published
    procedure ProblemSelfTest;
    procedure ProblemCorrectAnswerTest;
  end;

  TProblemClassesTestsForUnits = class(TBaseProblemTestCase)
  published
    procedure Test_GetAnswerUnitSize;
  end;

  TProblemClassesToTextTests = class(TBaseProblemValueTests)
  public
    procedure Debug_GenerateCodeFor_ProblemScenarios_CustomOperators;
    procedure Debug_GenerateCodeFor_ProblemScenarios_V420Compatibility;
    procedure GetProblemText_ShouldSupport_All4CurrencyFormats;
    procedure GetProblemTextRTF_ShouldSupport_All4CurrencyFormats;
  published
    procedure GetProblemMetrics_ProblemAlign_TestAllCombinations;
    procedure GetProblemMetrics_AlignWithDecimals_DecimalsInAnswersOnly;
    procedure GetProblemMetrics_OperatorLengthLongestToShortest_ShouldReturnCorrectLength;
    procedure GetProblemMetrics_OperatorLengthRandom_ShouldReturnCorrectLength;
    procedure GetProblemText_DefaultOperators_ShouldBeEqualToV420;
    procedure GetProblemTextRTF_DefaultOperators_ShouldBeEqualToV420;
    procedure GetProblemText_ShouldReturn_CustomProblemOperators;
    procedure GetProblemTextRTF_ShouldReturn_CustomProblemOperators;
    procedure GetProblemText_ShouldCorrectlyAlign_CustomProblemOperators;
    procedure GetProblemTextRTF_ShouldCorrectlyAlign_CustomProblemOperators;
    procedure GetProblemText_ShouldReturnAndCorrectlyAlign_CustomProblemOperators_Units;
    procedure GetProblemTextRTF_ShouldReturnAndCorrectlyAlign_CustomProblemOperators_Units;
    procedure GetProblemText_SmokeTest_ThousandSeparators;
    procedure GetProblemText_ThousandSeparators_AlignmentFix;
    procedure GetProblemTextRTF_SmokeTest_ThousandSeparators;
    procedure GetAsSimpleText_ShouldReturn_NonAlignedText;
    procedure GetAsSimpleText_ShouldReturn_NonAlignedText_EdgeCases;
  end;

  TProblemListTests = class(TBaseProblemValueTests)
  private
    FList: TProblemList;
    FProblemValueA: TProblemValue;
    FProblemValueB: TProblemValue;
  public
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure CreateAndAddNewItem_ValidValues_ItemShouldBeCreatedAndAdded;
    procedure CreateAndAddNewItem_InvalidValues_ShouldBeIgnoredAndNotBeAdded;

    procedure PostProcessStrings_ShouldConvert_OperatorsCorrectly;
    procedure PostProcessStrings_ShouldIgnore_InvalidLines;
    procedure PostProcessStrings_ShouldConvert_CurrencyStringToDefault;
    procedure PostProcessStrings_ShouldConvert_CurrencyDecimalsAndPositionToDefault;
    procedure PostProcessStrings_ShouldRemove_ThousandSeparators;
    procedure PostProcessStrings_ShouldRestore_FormatSettings;

    procedure GetHighestOperatorLength_ShouldReturn_CorrectLength;

    procedure ParseProblemsFromStrings_ShouldGetProblems_WithCustomOperators;

    procedure FindMatch_SmokeTest;
  end;

implementation

{ TBaseProblemValueTests }

procedure TBaseProblemValueTests.PerformAndCheckWholeNumbers(
  const AProblemType: TProblemTypeRange; const AActualValueA, AActualValueB: TProblemInteger);
var
  ExpectedAnswer: TProblemInteger;
begin
  pv1.ClearAndAssign(AActualValueA, 0);
  pv2.ClearAndAssign(AActualValueB, 0);

  AnswerValue.Clear;
  AnswerValue.SetAnswerForValues(AProblemType, pv1, pv2);

  ExpectedAnswer := 0;
  case AProblemType of
    PT_ADD:
      ExpectedAnswer := AActualValueA + AActualValueB;
    PT_SUBTRACT:
      begin
        Assert(AActualValueA >= AActualValueB);

        ExpectedAnswer := AActualValueA - AActualValueB;
      end;
    PT_MULTIPLY:
      ExpectedAnswer := AActualValueA * AActualValueB;

    PT_DIVIDE:
      ExpectedAnswer := AActualValueA div AActualValueB;

  else
    Assert(False);
  end;

   CheckEquals(AnswerValue.iValue, ExpectedAnswer);
end;


procedure TBaseProblemValueTests.SetUp;
begin
  inherited;

  AnswerValue := TProblemValue.Create;

  pv := TProblemValue.Create;
  pv1 := TProblemValue.Create;
  pv2 := TProblemValue.Create;
end;

procedure TBaseProblemValueTests.TearDown;
begin
  inherited;

  FreeAndNil(AnswerValue);
  FreeAndNil(pv);
  FreeAndNil(pv1);
  FreeAndNil(pv2);
end;

{ TProblemValueClassesTests }

procedure TProblemValueClassesTests.ProblemValueSelfTest;
begin
  pv1.Clear;
  // after calling clear, the value is valid
  Assert(pv1.IsValid);
  // after calling clear, the value is empty
  Assert(pv1.IsEmpty);
  pv1.iValue := 21;
  pv1.iDecimals := 1;
  Assert( pv1.ValuesAreEqualBitwise( pv1 ));
  Assert( pv1.ValuesAreEqualAsAnswer( pv1, True ));
  Assert( pv1.ValuesAreEqualAsAnswer( pv1, False ));
  // after assigning a value, no longer empty
  Assert(not pv1.IsEmpty);

  pv2.Clear;
  pv2.iValue := 210;
  pv2.iDecimals := 2;

  Assert( pv1.ValuesAreEqualBitwise( pv2 ));
  Assert( pv1.ValuesAreEqualAsAnswer( pv2, True ));
  Assert( pv1.ValuesAreEqualAsAnswer( pv2, False ));

  if INCLUDE_FRACTIONS then
  begin
    pv1.ClearAndAssignFraction(1, 2, 4);
    pv2.ClearAndAssignFraction(1, 1, 2);

    Assert( pv2.iDenominatorValueSegment = 1 );

    // 2/4 = 1/2
    Assert( pv1.ValuesAreEqualAsAnswer( pv2, False ));
    // 2/4 <> 1/2
    Assert( not pv1.ValuesAreEqualAsAnswer( pv2, True ));
    // 2/4 = 1/2
    Assert( pv2.ValuesAreEqualAsAnswer( pv1, False ));
    // 2/4 <> 1/2
    Assert( not pv2.ValuesAreEqualAsAnswer( pv1, True ));

    pv2.CopyValues( pv1 );
    // 2/4 = 2/4
    Assert( pv2.ValuesAreEqualAsAnswer( pv1, False ));
    // 2/4 <> 2/4 not good, must be simplified
    Assert( not pv2.ValuesAreEqualAsAnswer( pv1, True ));

    pv2.SimplifyFraction;
    Assert( pv2.iNumerator = 1 );
    Assert( pv2.iDenominator = 2 );

    Assert( pv2.ConvertFractionToDecimal );
    Assert( pv2.ConvertDecimalToFraction );

    Assert( pv1.IsValid );
    Assert( pv2.IsValid );

    pv2.iDenominator := 5;
    Assert( pv2.iDenominatorValueSegment = 3 );
    pv2.iDenominator := 100;
    Assert( pv2.iDenominatorValueSegment = 7 );


    pv1.Clear;
    pv1.eStyle := vsFraction;
    Assert( not pv1.IsValid );

    pv1.ClearAndAssignFraction(1, 50, 4);
    Assert( pv1.CanSimplifyFraction );

    pv2.ClearAndAssignFraction(2, 23, 2);
    Assert( pv2.ValuesAreEqualAsAnswer( pv1, False ));

    pv1.SimplifyFraction;
    pv2.SimplifyFraction;
    Assert( pv2.ValuesAreEqualBitwise( pv1 ));

    Assert( pv1.iValue = 1 + 12 );
    Assert( pv1.iNumerator = 1 );
    Assert( pv1.iDenominator = 2 );
    Assert( not pv1.CanSimplifyFraction );

    pv1.Clear;
    pv1.eStyle := vsFraction; //
    pv1.ParseFromString( '123 423' + FRACTION_SEPARATOR + '846' );

    Assert( pv1.iValue = 123  );
    Assert( pv1.iNumerator = 423 );
    Assert( pv1.iDenominator = 846 );

    Assert( pv1.ConvertFractionToDecimal );

    pv2.Clear;
    pv2.CopyValues( pv1 );
    Assert( pv2.ValuesAreEqualBitwise( pv1 ));

    // convert and accept invalid fractions
    // 1 5|4 -> 2 1|4
    pv1.Clear;
    pv1.ParseFromString( '1 5' + FRACTION_SEPARATOR + '4' );
    Assert( pv1.IsValid );
    Assert( pv1.eStyle = vsFraction );
    if INCLUDE_IMPROPER_FRACTIONS then
    begin
      Assert( pv1.iValue = 1  );
      Assert( pv1.iNumerator = 5 );
      Assert( pv1.iDenominator = 4 );

      // make sure SimplifyFraction does 1 5|4 -> 2 1|4
      pv1.SimplifyFraction;
    end;

    Assert( pv1.iValue = 2  );
    Assert( pv1.iNumerator = 1 );
    Assert( pv1.iDenominator = 4 );

    // 1 4|4 -> 2 0|4 -> 2 (normal)
    pv1.Clear;
    pv1.ParseFromString( '1 4' + FRACTION_SEPARATOR + '4' );
    Assert( pv1.IsValid );
    if INCLUDE_IMPROPER_FRACTIONS then
    begin
      Assert( pv1.eStyle = vsFraction );
      Assert( pv1.iValue = 1  );
      Assert( pv1.iNumerator = 4 );
      Assert( pv1.iDenominator = 4 );

      // make sure SimplifyFraction does 1 4|4 -> 2 0|0
      pv1.SimplifyFraction;
    end;

    Assert( pv1.eStyle = vsNormal );
    Assert( pv1.iValue = 2  );
  end;

  if INCLUDE_UNITS then
  begin
    // Length
    pv1.Clear;
    pv1.eStyle := vsUnit;
    pv1.eUnitStyle := usLength;

    // 0.001m = 1mm
    pv1.iValue := 1;
    pv1.iDecimals := 3;
    pv1.iUnitSize := -3; // 10^-3
    Assert( pv1.iDisplayUnitDecimals = 0 );
    Assert( pv1.iDisplayUnitValue = 1 );
    Assert( pv1.sUnitText = 'mm' );
    Assert( pv1.IsValid );
    // 1000m = 1km
    pv1.iValue := 1000;
    pv1.iDecimals := 0;
    pv1.iUnitSize := 3; // 10^3
    // 1000m=1,000km=1km (trailing zeros are removed)
    Assert( pv1.iDisplayUnitDecimals = 0 );
    Assert( pv1.iDisplayUnitValue = 1 );
    Assert( pv1.sUnitText = 'km' );
    Assert( pv1.IsValid );

    pv2.Clear;
    // 1km
    pv2.CopyValues( pv1 );
    Assert( pv2.ValuesAreEqualBitwise( pv1 ));
    Assert( pv2.ValuesAreEqualAsAnswer( pv1, True ));
    // 1km->1000m
    pv2.iUnitSize := 0;
    // values are not equal 1km<>1000m
    Assert( not pv2.ValuesAreEqualBitwise( pv1 ));
    // but as answer they are the same value 1km=1000m
    Assert( pv2.ValuesAreEqualAsAnswer( pv1, True ));

    // Weight
    pv1.Clear;
    pv1.eStyle := vsUnit;
    pv1.eUnitStyle := usWeight;
    // 1.0012g = 1001.2mg
    pv1.iValue := 10012;
    pv1.iDecimals := 4;
    pv1.iUnitSize := -3; // 10^-3
    Assert( pv1.iDisplayUnitDecimals = 1 );
    Assert( pv1.iDisplayUnitValue = 10012 );
    Assert( pv1.sUnitText = 'mg' );
    Assert( pv1.IsValid );
    // 515.7g = 0.5157kg
    pv1.iValue := 5157;
    pv1.iDecimals := 1;
    pv1.iUnitSize := 3; // 10^3
    Assert( pv1.iDisplayUnitDecimals = 4 );
    Assert( pv1.iDisplayUnitValue = 5157 );
    Assert( pv1.sUnitText = 'kg' );
    Assert( pv1.IsValid );

    pv2.Clear;
    pv2.CopyValues( pv1 );
    Assert( pv2.ValuesAreEqualBitwise( pv1 ));

    // Volume

    pv1.Clear;
    pv1.eStyle := vsUnit;
    pv1.eUnitStyle := usVolume;
    // 0.01l = 10ml
    pv1.iValue := 1;
    pv1.iDecimals := 2;
    pv1.iUnitSize := -3; // 10^-3
    Assert( pv1.iDisplayUnitDecimals = 0 );
    Assert( pv1.iDisplayUnitValue = 10 );
    Assert( pv1.sUnitText = 'ml' );
    Assert( pv1.IsValid );
    // 6.145l = 614.5cl
    pv1.iValue := 6145;
    pv1.iDecimals := 3;
    pv1.iUnitSize := -2; // 10^-2
    Assert( pv1.iDisplayUnitDecimals = 1 );
    Assert( pv1.iDisplayUnitValue = 6145 );
    Assert( pv1.sUnitText = 'cl' );
    Assert( pv1.IsValid );

    pv2.Clear;
    pv2.CopyValues( pv1 );
    Assert( pv2.ValuesAreEqualBitwise( pv1 ));

    // 614.5cl -> 614.5ml
    Assert( pv2.DecUnitSizeButKeepValueDecimals );
    Assert( pv2.iUnitSize = -3 );
    Assert( pv2.iDisplayUnitDecimals = 1 );
    Assert( pv2.iDisplayUnitValue = 6145 );

    // can't go any lower
    Assert( not pv2.DecUnitSizeButKeepValueDecimals );

    // UnitSize=3 not supported for Volume
    pv1.iUnitSize := 3;
    Assert( not pv1.IsValid );

    // 614.5ml -> 614.5cl
    Assert( pv2.IncUnitSizeButKeepValueDecimals );
    Assert( pv2.iUnitSize = -2 );
    Assert( pv2.iDisplayUnitDecimals = 1 );
    Assert( pv2.iDisplayUnitValue = 6145 );

    // 614.5cl -> 614.5cm
    pv2.eUnitStyle := usLength;
    Assert( pv2.iDisplayUnitDecimals = 1 );
    Assert( pv2.iDecimals = 3 );
    // 614.5cm -> 614.5dm
    Assert( pv2.IncUnitSizeButKeepValueDecimals );
    Assert( pv2.iDisplayUnitDecimals = 1 );
    Assert( pv2.iDecimals = 2 );
    // 614.5dm -> 614.5m
    Assert( pv2.IncUnitSizeButKeepValueDecimals );
    Assert( pv2.iDisplayUnitDecimals = 1 );
    Assert( pv2.iDecimals = 1 );
    // 614.50m -> 614.50hm = 614.5hm
    Assert( pv2.IncUnitSizeButKeepValueDecimals );
    Assert( pv2.iDisplayUnitDecimals = 1 );
    Assert( pv2.iDisplayUnitValue = 6145 );
    Assert( pv2.iDecimals = 0 );
    Assert( pv2.iValue = 61450 );
    // 614.50hm -> 614.500km = 614.5km
    Assert( pv2.IncUnitSizeButKeepValueDecimals );
    Assert( pv2.iDisplayUnitDecimals = 1 );
    Assert( pv2.iUnitSize = 3 );
    Assert( pv2.iDecimals = 0 );
    Assert( pv2.iValue = 614500 );


    //
    // 614.5km -> 614.5mm  (=0.6145m)
    Assert( pv2.ChangeValueForUnitSize( -3 ));
    Assert( pv2.iUnitSize = -3 );

    // 614.5mm -> 614.5km
    Assert( pv2.ChangeValueForUnitSize( 3 ));
    Assert( pv2.iUnitSize = 3 );

    // 614.5km->6145hm
    Assert( pv2.OptimizeUnitSizeToNonDecimalDisplayValue( VALID_DISTANCE_UNITS, VALID_WEIGHT_UNITS, VALID_VOLUME_UNITS ) );
    Assert( pv2.iUnitSize = 2 );
    // 6145hm -> 6145m
    Assert( pv2.ChangeValueForUnitSize( 0 ));
    Assert( pv2.iUnitSize = 0 );
    // 6145m -> 6.145km
    pv2.iUnitSize := 3;
    // 6.145km -> 6145m
    Assert( pv2.OptimizeUnitSizeToNonDecimalDisplayValue( VALID_DISTANCE_UNITS, VALID_WEIGHT_UNITS, VALID_VOLUME_UNITS ) );
    Assert( pv2.iUnitSize = 0 );
    Assert( Pv2.iDisplayUnitDecimals = 0 );
    // 6000m
    pv2.iValue := 6000;
    // 6000m -> 6km
    Assert( pv2.OptimizeUnitSizeToNonDecimalDisplayValue( VALID_DISTANCE_UNITS, VALID_WEIGHT_UNITS, VALID_VOLUME_UNITS ) );
    Assert( pv2.iUnitSize = 3 );

    // 6km -> 6.1451km
    pv2.iValue := 61451;
    Assert( pv2.iDecimals = 0 );
    pv2.iDecimals := 1;
    // 6.1451km -> 6145.1m
    Assert( pv2.DecUnitSizeToDecimalsDisplayValue( 1, VALID_DISTANCE_UNITS, VALID_WEIGHT_UNITS, VALID_VOLUME_UNITS ) );
    Assert( pv2.iUnitSize = 0 );
    Assert( pv2.iDisplayUnitDecimals = 1 );

    // 614.5km -> 614.5dam, not possible
    // unitsize=1 not supported
//      try                            /
//        pv2.ChangeValueForUnitSize( 1 );     /

//        Assert( False, 'should not happen' );    /
//      except                                 /
      // should fail
//      end;                            /


    // test with 6 decimals
    pv2.Clear;
    pv2.iValue := 1234;
    pv2.iDecimals := 6;
    Assert( pv2.IsValid );
    pv2.eStyle := vsUnit;
    pv2.eUnitStyle := usLength;
    // 1.234m=0.001234km
    pv2.iDecimals := 3;
    pv2.iUnitSize := 3; // 10^3
    Assert( pv2.iDisplayUnitDecimals = 6 );
    Assert( pv2.iDisplayUnitValue = 1234 );
    Assert( pv2.sUnitText = 'km' );
    Assert( pv2.IsValid );

    pv2.Clear;
    pv2.ParseFromString( '10km' );
    Assert( pv2.iValue = 10000 );
    Assert( pv2.iDecimals = 0 );
    Assert( pv2.iUnitSize = 3 );
    pv2.Clear;
    pv2.ParseFromString( '10 mm' );
    Assert( pv2.iValue = 1 );
    Assert( pv2.iDecimals = 2 );
    Assert( pv2.iUnitSize = -3 );

    pv2.Clear;
    pv2.ParseFromString( '10kg' );
    Assert( pv2.iValue = 10000 );
    Assert( pv2.iDecimals = 0 );
    Assert( pv2.iUnitSize = 3 );
    pv2.Clear;
    pv2.ParseFromString( '10 mg' );
    Assert( pv2.iValue = 1 );
    Assert( pv2.iDecimals = 2 );
    Assert( pv2.iUnitSize = -3 );

    pv2.Clear;
    pv2.ParseFromString( '10cl' );
    Assert( pv2.iValue = 1 );
    Assert( pv2.iDecimals = 1 );
    Assert( pv2.iUnitSize = -2 );
    pv2.Clear;
    pv2.ParseFromString( '10 l' );
    Assert( pv2.iValue = 10 );
    Assert( pv2.iDecimals = 0 );
    Assert( pv2.iUnitSize = 0 );

    // check decimals precision=6
    pv2.Clear;
    Assert( pv2.ParseFromString( '0.001234' ));
    // 8 digits=invalid
    Assert( not pv2.ParseFromString( '11.001234' ));
  end;

  // TODO -cRefactoring: Use DUnit Check-functions instead of Assert()
  CheckTrue(True, 'Avoid DUnit warning: No assertions fired, so test passed');
end;

procedure TProblemValueClassesTests.PROBLEMVALUE_DEBUGGING_ShouldFollow_DEVELOP_VERSION;
begin
  // This checks the unittest project only!
  if DEVELOP_VERSION then
   CheckTrue(PROBLEMVALUE_DEBUGGING)
  else
   CheckFalse(PROBLEMVALUE_DEBUGGING);
end;

procedure TProblemValueClassesTests.ConstValues_Test;
begin
  CheckEquals(10, MIN_ANSWERVALUE_PROBLEMENGINE);
  CheckTrue(MIN_ANSWERVALUE_PROBLEMENGINE > Low(TProblemInteger));

  CheckEquals(9999999, MAX_PROBLEMVALUE_VALUE);
  CheckTrue(MAX_PROBLEMVALUE_VALUE <= High(TProblemInteger));
  // some compares in the code rely on this to work (like FValue * 10, should not result in overflow)
  CheckTrue(MAX_PROBLEMVALUE_VALUE div 10 < MaxInt);

  CheckEquals(2, PERC_DECIMALS_LENGTH);
  CheckTrue(PERC_DECIMALS_LENGTH <= MAX_DECIMALS_LENGTH);

  CheckEquals(6, MAX_DECIMALS_LENGTH);
  CheckTrue(Power10(MAX_DECIMALS_LENGTH) < MAX_PROBLEMVALUE_VALUE);

  CheckEquals(20, MIN_FRACTIONVALUE_INTCONVENTION);
  CheckEquals(400, MIN_ANSWERVALUE_FRACTION);
  // example: multiplication value=20 * value=20 == answervalue=400
  CheckTrue(MIN_FRACTIONVALUE_INTCONVENTION * MIN_FRACTIONVALUE_INTCONVENTION <= MIN_ANSWERVALUE_FRACTION);

  CheckEquals(9, High(TAlignDigits));
  CheckEquals(6, High(TDecimalDigits));
end;

procedure TProblemValueClassesTests.Power10_AcceptanceTest;
begin
  CheckEquals(1, Power10(0));
  CheckEquals(10, Power10(1));
  CheckEquals(100, Power10(2));
  CheckEquals(1000, Power10(3));
  CheckEquals(10000, Power10(4));
  CheckEquals(100000, Power10(5));
  CheckEquals(1000000, Power10(6));
  CheckEquals(10000000, Power10(7));
  CheckEquals(100000000, Power10(8));
  CheckEquals(1000000000, Power10(9));

  try
    // result value too large for int
    Power10(10);
    Fail('Expected exception not raised');
  except
    // exception raised: ok
  end;

  try
    // negative value not allowed
    Power10(-1);
    Fail('Expected exception not raised');
  except
    // exception raised: ok
  end;
end;

procedure TProblemValueClassesTests.CopyValues_ShouldCopy_AllMembersForAllStyles;
begin
  // probably already tested in ProblemValueSelfTest (above);
end;

procedure TProblemValueClassesTests.SetAnswerForValues_WholeNumbers_ShouldAssignCorrectValues;
begin
  pv1.ClearAndAssign(42, 0);
  pv2.ClearAndAssign(2, 0);

  AnswerValue.Clear;
  Assert(AnswerValue.SetAnswerForValues(PT_ADD, pv1, pv2));
  Assert(AnswerValue.iValue = 44);
  Assert(AnswerValue.iDecimals = 0);

  AnswerValue.Clear;
  Assert(AnswerValue.SetAnswerForValues(PT_SUBTRACT, pv1, pv2));
  Assert(AnswerValue.iValue = 40);
  Assert(AnswerValue.iDecimals = 0);

  AnswerValue.Clear;
  Assert(AnswerValue.SetAnswerForValues(PT_MULTIPLY, pv1, pv2));
  Assert(AnswerValue.iValue = 84);
  Assert(AnswerValue.iDecimals = 0);

  AnswerValue.Clear;
  Assert(AnswerValue.SetAnswerForValues(PT_DIVIDE, pv1, pv2));
  Assert(AnswerValue.iValue = 21);
  Assert(AnswerValue.iDecimals = 0);

  // no negatives supported
  Assert(not AnswerValue.SetAnswerForValues(PT_SUBTRACT, pv2, pv1));

  // value too big
  pv1.iValue := MAX_PROBLEMVALUE_VALUE - 1;
  Assert(not AnswerValue.SetAnswerForValues(PT_ADD, pv1, pv1));

  // TODO -cRefactoring: Use DUnit Check-functions instead of Assert()
  CheckTrue(True, 'Avoid DUnit warning: No assertions fired, so test passed');
end;

procedure TProblemValueClassesTests.SetAnswerForValues_Decimals_ShouldAssignCorrectValues;
var
  ProblemType: TProblemTypeRange;
begin
  // 4.2
  pv1.ClearAndAssign(42, 1);
  // 0.25
  pv2.ClearAndAssign(25, 2);

  AnswerValue.Clear;
  Assert(AnswerValue.SetAnswerForValues(PT_ADD, pv1, pv2));
  // 4.2 + 0.25 = 4.45
  Assert(AnswerValue.iValue = 445);
  Assert(AnswerValue.iDecimals = 2);
  Assert(AnswerValue.eStyle = vsNormal);

  AnswerValue.Clear;
  Assert(AnswerValue.SetAnswerForValues(PT_SUBTRACT, pv1, pv2));
  // 4.2 - 0.25 = 3.95
  Assert(AnswerValue.iValue = 395);
  Assert(AnswerValue.iDecimals = 2);
  Assert(AnswerValue.eStyle = vsNormal);

  AnswerValue.Clear;
  Assert(AnswerValue.SetAnswerForValues(PT_MULTIPLY, pv1, pv2));
  // 4.2 * 0.25 = 1.05
  Assert(AnswerValue.iValue = 105);
  Assert(AnswerValue.iDecimals = 2);
  Assert(AnswerValue.eStyle = vsNormal);

  AnswerValue.Clear;
  Assert(AnswerValue.SetAnswerForValues(PT_DIVIDE, pv1, pv2));
  // 4.2 / 0.25 = 16.8
  Assert(AnswerValue.iValue = 168);
  Assert(AnswerValue.iDecimals = 1);
  Assert(AnswerValue.eStyle = vsNormal);

  // too many decimals
  pv2.iDecimals := MAX_DECIMALS_LENGTH;
  Assert(not AnswerValue.SetAnswerForValues(PT_MULTIPLY, pv1, pv2));

  pv1.ClearAndAssign(4 ,0);
  pv2.ClearAndAssign(3, 0);
  // 4 / 3 -> fraction
  Assert(AnswerValue.SetAnswerForValues(PT_DIVIDE, pv1, pv2));
  Assert(AnswerValue.eStyle <> vsNormal);

  // trailing zeros
  pv1.ClearAndAssign(400, 2);
  pv2.ClearAndAssign(200, 2);
  // 4.00 / 2.00 = 2
  Assert(AnswerValue.SetAnswerForValues(PT_DIVIDE, pv1, pv2));
  Assert(AnswerValue.eStyle = vsNormal);
  Assert(AnswerValue.iValue = 2);
  Assert(AnswerValue.iDecimals = 0);
  // make sure input values are not changed/optimized
  Assert(pv1.iValue = 400);
  Assert(pv1.iDecimals = 2);
  Assert(pv2.iValue = 200);
  Assert(pv2.iDecimals = 2);

  for ProblemType := Low(TProblemTypeRange) to High(TProblemTypeRange) do
  begin
    Assert(AnswerValue.SetAnswerForValues(ProblemType, pv1, pv2));

    // make sure input values are not changed/optimized
    Assert(pv1.iValue = 400);
    Assert(pv1.iDecimals = 2);
    Assert(pv2.iValue = 200);
    Assert(pv2.iDecimals = 2);
  end;

  // TODO -cRefactoring: Use DUnit Check-functions instead of Assert()
  CheckTrue(True, 'Avoid DUnit warning: No assertions fired, so test passed');
end;

procedure TProblemValueClassesTests.SetAnswerForValues_Fractions_ShouldAssignCorrectValues;
var
  ProblemType: TProblemTypeRange;
begin
  pv1.Clear;
  pv1.iValue := 1;
  pv1.eStyle := vsFraction;
  // not yet valid
  Assert(not pv1.IsValid);

  // 1 1|4
  pv1.ClearAndAssignFraction(1, 1, 4);
  Assert(pv1.IsValid);

  // 2 1|4
  pv2.ClearAndAssignFraction(2, 1, 4);

  AnswerValue.Clear;
  Assert(AnswerValue.SetAnswerForValues(PT_ADD, pv1, pv2));

  // 1 1|4 + 2 1|4 = 3 1|2
  Assert(AnswerValue.iValue = 3);
  Assert(AnswerValue.iDecimals = 0);
  Assert(AnswerValue.iNumerator = 1);
  Assert(AnswerValue.iDenominator = 2);
  Assert(AnswerValue.eStyle = vsFraction);

  // 2 1|4 -> 2 2|4
  pv2.iNumerator := 2;
  AnswerValue.Clear;
  Assert(AnswerValue.SetAnswerForValues(PT_ADD, pv1, pv2));
  // input value is unchanged/not simplified
  Assert(pv2.iNumerator = 2);
  Assert(pv2.iDenominator = 4);

  // no value, unsimplified
  // 110|100 + 110|100
  pv1.ClearAndAssignFraction(0, 110, 100);
  pv2.ClearAndAssignFraction(0, 110, 100);
  for ProblemType := Low(TProblemTypeRange) to High(TProblemTypeRange) do
  begin
    CheckTrue(AnswerValue.SetAnswerForValues(ProblemType, pv1, pv2));
    // input value is unchanged/not simplified
    pv1.CheckValue(vsFraction, 0, 0, 110, 100, 0, usNone);
    pv2.CheckValue(vsFraction, 0, 0, 110, 100, 0, usNone);
  end;

  // TODO -cRefactoring: Use DUnit Check-functions instead of Assert()
  CheckTrue(True, 'Avoid DUnit warning: No assertions fired, so test passed');
end;

procedure TProblemValueClassesTests.SetAnswerForValues_Money_ShouldAssignCorrectValues;
var
  ProblemType: TProblemTypeRange;
begin
  SetCurrencyDecimals(2);

  // $2.00 + $3.00 = $5.00
  pv1.eStyle := vsMoney;
  pv1.iValue := 200;
  pv2.eStyle := vsMoney;
  pv2.iValue := 300;
  CheckTrue(AnswerValue.SetAnswerForValues(PT_ADD, pv1, pv2));
  CheckEquals(500, AnswerValue.iValue);
  pv1.CheckValue(vsMoney, 200, 2, 0, 1, 0, usNone);
  pv2.CheckValue(vsMoney, 300, 2, 0, 1, 0, usNone);

  // $2.00 * 4 = $8.00
  pv2.ClearAndAssign(4, 0);
  CheckTrue(AnswerValue.SetAnswerForValues(PT_MULTIPLY, pv1, pv2));
  CheckEquals(800, AnswerValue.iValue);
  pv1.CheckValue(vsMoney, 200, 2, 0, 1, 0, usNone);
  pv2.CheckValue(vsNormal, 4, 0, 0, 1, 0, usNone);

  // $2.00 * 6.0 = $12.00
  pv2.ClearAndAssign(80, 1);
  CheckTrue(AnswerValue.SetAnswerForValues(PT_MULTIPLY, pv1, pv2));
  CheckEquals(1600, AnswerValue.iValue);
  pv1.CheckValue(vsMoney, 200, 2, 0, 1, 0, usNone);
  // not simplified
  pv2.CheckValue(vsNormal, 80, 1, 0, 1, 0, usNone);

  for ProblemType := PT_MULTIPLY to High(TProblemTypeRange) do
  begin
    CheckTrue(AnswerValue.SetAnswerForValues(ProblemType, pv1, pv2));

    pv1.CheckValue(vsMoney, 200, 2, 0, 1, 0, usNone);
    pv2.CheckValue(vsNormal, 80, 1, 0, 1, 0, usNone);
  end;

  // $2.000 + $3.000
  pv1.eStyle := vsMoney;
  pv1.iValue := 2000;
  pv1.iDecimals := 3;
  pv2.eStyle := vsMoney;
  pv2.iValue := 3000;
  pv2.iDecimals := 3;
  CheckTrue(AnswerValue.SetAnswerForValues(PT_ADD, pv1, pv2));
  CheckEquals(500, AnswerValue.iValue);
  CheckEquals(2, AnswerValue.iDecimals);
  // trailing zeros should not be changed
  pv1.CheckValue(vsMoney, 2000, 3, 0, 1, 0, usNone);
  pv2.CheckValue(vsMoney, 3000, 3, 0, 1, 0, usNone);

  CheckTrue(AnswerValue.SetAnswerForValues(PT_SUBTRACT, pv2, pv1));
  CheckEquals(100, AnswerValue.iValue);
  CheckEquals(2, AnswerValue.iDecimals);
  // trailing zeros should not be changed
  pv1.CheckValue(vsMoney, 2000, 3, 0, 1, 0, usNone);
  pv2.CheckValue(vsMoney, 3000, 3, 0, 1, 0, usNone);
  
end;

procedure TProblemValueClassesTests.SetAnswerForValues_Percentages_ShouldAssignCorrectValues;
begin
  // 0.25
  pv1.ClearAndAssign(25, 2);
  pv1.eStyle := vsPercentage;
  // 36
  pv2.ClearAndAssign(36, 0);

  CheckTrue(AnswerValue.SetAnswerForValues(PT_MULTIPLY, pv1, pv2));
  CheckEquals(9, AnswerValue.iValue);
  pv1.CheckValue(vsPercentage, 25, 2, 0, 1, 0, usNone);
  pv2.CheckValue(vsNormal, 36, 0, 0, 1, 0, usNone);

  // percentages: only multiplcation
  CheckFalse(AnswerValue.SetAnswerForValues(PT_ADD, pv1, pv2));
  CheckFalse(AnswerValue.SetAnswerForValues(PT_SUBTRACT, pv1, pv2));
  CheckFalse(AnswerValue.SetAnswerForValues(PT_DIVIDE, pv1, pv2));

  // 0.2500
  pv1.ClearAndAssign(2500, 4);
  pv1.eStyle := vsPercentage;
  Assert(pv1.iDecimals = 4);
  CheckTrue(AnswerValue.SetAnswerForValues(PT_MULTIPLY, pv1, pv2));
  CheckEquals(9, AnswerValue.iValue);
  // trailing zeros should not be changed
  pv1.CheckValue(vsPercentage, 2500, 4, 0, 1, 0, usNone);
  pv2.CheckValue(vsNormal, 36, 0, 0, 1, 0, usNone);
end;

procedure TProblemValueClassesTests.SetAnswerForValues_Units_ShouldAssignCorrectValues;
begin
  if not INCLUDE_UNITS then
  begin
    CheckTrue(True, 'skip this test');
    Exit;
  end;

  // (4.0 gram == 4000 mg)
  pv1.ClearAndAssignUnit(usWeight, 4, 0, -3);
  // 5000 mg
  pv2.ClearAndAssignUnit(usWeight, 5, 0, -3);

  AnswerValue.Clear;
  // action under test
  CheckTrue(AnswerValue.SetAnswerForValues(PT_ADD, pv1, pv2));
  // check
  CheckTrue(AnswerValue.eStyle = vsUnit);
  CheckTrue(AnswerValue.eUnitStyle = usWeight);
  CheckEquals(9, AnswerValue.iValue);
  CheckEquals(0, AnswerValue.iDecimals);
  // not -3 but 0
  CheckEquals(0, AnswerValue.iUnitSize);

  // 4.456 gram == 4456 mg
  pv1.ClearAndAssignUnit(usWeight, 4456, 3, -3);
  // 5000.3g == 5.0003 kg
  pv2.ClearAndAssignUnit(usWeight, 50003, 1, 3);

  AnswerValue.Clear;
  // action under test
  // 4456mg + 5000.3kg == 4.456g + 5000.3 g = 5004.756 g
  CheckTrue(AnswerValue.SetAnswerForValues(PT_ADD, pv1, pv2));
  // check
  CheckTrue(AnswerValue.eStyle = vsUnit);
  CheckTrue(AnswerValue.eUnitStyle = usWeight);
  CheckEquals(5004756, AnswerValue.iValue);
  CheckEquals(3, AnswerValue.iDecimals);
  CheckEquals(0, AnswerValue.iUnitSize);
end;

procedure TProblemValueClassesTests.SetAnswerForValues_HighValues_ShouldnotRaise_Overflows;
begin
  pv1.ClearAndAssign(MAX_PROBLEMVALUE_VALUE, 0);
  pv2.ClearAndAssign(MAX_PROBLEMVALUE_VALUE, 6);
  CheckFalse(AnswerValue.SetAnswerForValues(PT_ADD, pv1, pv2));

  pv1.ClearAndAssign(MAX_PROBLEMVALUE_VALUE, 0);
  pv2.ClearAndAssign(MAX_PROBLEMVALUE_VALUE, 6);
  CheckFalse(AnswerValue.SetAnswerForValues(PT_SUBTRACT, pv1, pv2));

  pv1.ClearAndAssign(MAX_PROBLEMVALUE_VALUE, 6);
  pv2.ClearAndAssign(MAX_PROBLEMVALUE_VALUE, 6);
  CheckFalse(AnswerValue.SetAnswerForValues(PT_MULTIPLY, pv1, pv2));

  pv1.ClearAndAssign(MAX_PROBLEMVALUE_VALUE, 0);
  pv2.ClearAndAssign(MAX_PROBLEMVALUE_VALUE, 6);
  CheckFalse(AnswerValue.SetAnswerForValues(PT_DIVIDE, pv1, pv2));

  pv1.ParseFromString('9999997 2|999');
  pv2.ParseFromString('2 998|999');
  // should not raise range check error (removed try-except in v4.4.0)
  CheckFalse(AnswerValue.SetAnswerForValues(PT_ADD, pv1, pv2));

  pv1.ParseFromString('2 1|2');
  pv2.ParseFromString('1 996|998');
  CheckFalse(AnswerValue.SetAnswerForValues(PT_SUBTRACT, pv1, pv2));
end;

procedure TProblemValueClassesTests.CheckValue_SmokeTest;
begin
  pv.Clear;
  CheckTrue(pv.CheckValue(vsNormal, 0, 0, 0, 1, 0, usNone));

  pv.ClearAndAssign(100, 2);
  CheckTrue(pv.CheckValue(vsNormal, 100, 2, 0, 1, 0, usNone));

  pv.ClearAndAssign(1234567, 6);
  CheckTrue(pv.CheckValue(vsNormal, 1234567, 6, 0, 1, 0, usNone));

  pv.Clear;
  pv.eStyle := vsMoney;
  pv.iValue := 200;
  Assert(pv.iDecimals= 2);
  CheckTrue(pv.CheckValue(vsMoney, 200, 2, 0, 1, 0, usNone));

  pv.ClearAndAssignFraction(2, 3, 4);
  CheckTrue(pv.CheckValue(vsFraction, 2, 0, 3, 4, 0, usNone));

  pv.ClearAndAssignFraction(0, 110, 10);
  CheckTrue(pv.CheckValue(vsFraction, 0, 0, 110, 10, 0, usNone));
end;

procedure TProblemValueClassesTests.IsValid_SmokeTest;
var
  CurrentDecimals: TDecimalDigits;
begin
  pv.Clear;
  CheckTrue(pv.IsValid);

  pv.ParseFromString('1.23456');
  CheckTrue(pv.IsValid);

  for CurrentDecimals := Low(TDecimalDigits) to High(TDecimalDigits) do
  begin
    SetCurrencyDecimals(CurrentDecimals);
    pv.ParseFromString('$1');
    CheckTrue(pv.IsValid);

    pv.ParseFromString('$1.234567');
    CheckTrue(pv.IsValid);

    pv.ParseFromString('$1000000');
    if CurrencyDecimals = 0 then
      CheckTrue(pv.IsValid)
    else
      CheckFalse(pv.IsValid);

    pv.ParseFromString('100%');
    pv.iDecimals := CurrentDecimals;
    CheckTrue(pv.CheckValue(vsPercentage, 100, CurrentDecimals, 0, 1, 0, usNone));
    CheckTrue(pv.IsValid);

    pv.ParseFromString('1%');
    pv.iDecimals := CurrentDecimals;
    CheckTrue(pv.CheckValue(vsPercentage, 1, CurrentDecimals, 0, 1, 0, usNone));
    CheckTrue(pv.IsValid);

    pv.ParseFromString('0.0001%');
    pv.iDecimals := CurrentDecimals;
    CheckTrue(pv.CheckValue(vsPercentage, 1, CurrentDecimals, 0, 1, 0, usNone));
    CheckTrue(pv.IsValid);

    CheckFalse(pv.ParseFromString('0.0000001%'));
  end;

  // TODO -cUnittest: Add fraction tests
  pv.ParseFromString('1 1|2');
  CheckTrue(pv.CheckValue(vsFraction, 1, 0, 1, 2, 0, usNone));
  CheckTrue(pv.IsValid);
  pv.iNumerator := 0;
  // 1 0|2
  CheckFalse(pv.IsValid);
  pv.ParseFromString('1 1|2');
  CheckTrue(pv.IsValid);
  pv.iDenominator := 1;
  // 1 1|1
  CheckFalse(pv.IsValid);

  pv.ParseFromString('1 1|200');
  CheckTrue(pv.CheckValue(vsFraction, 1, 0, 1, 200, 0, usNone));
  CheckTrue(pv.IsValid);

  pv.ParseFromString('0 1|2');
  CheckTrue(pv.CheckValue(vsFraction, 0, 0, 1, 2, 0, usNone));
  CheckTrue(pv.IsValid);
  pv.ParseFromString('1|2');
  CheckTrue(pv.CheckValue(vsFraction, 0, 0, 1, 2, 0, usNone));
  CheckTrue(pv.IsValid);
  pv.ParseFromString('1 0|2');
  CheckFalse(pv.IsValid);
  pv.ParseFromString('1 1|2');
  pv.iDecimals := 2; 
  CheckTrue(pv.CheckValue(vsFraction, 1, 2, 1, 2, 0, usNone));
  CheckFalse(pv.IsValid);

  if INCLUDE_UNITS then
    Assert(False, 'Not implemented for units');
end;

procedure TProblemValueClassesTests.TestParseFormString;
var
  ProblemValue: TProblemValue;
begin
  ProblemValue := TProblemValue.Create;
  try
    // basic validation - bad input
    Assert(not ProblemValue.ParseFromString(''));
    Assert(not ProblemValue.ParseFromString('.'));
    Assert(not ProblemValue.ParseFromString('$')); // money without value
    Assert(not ProblemValue.ParseFromString('abc'));
    Assert(not ProblemValue.ParseFromString('%')); // percentage without value
    Assert(not ProblemValue.ParseFromString('mm')); // unit without value
    Assert(not ProblemValue.ParseFromString('12345678')); // value too large
    Assert(not ProblemValue.ParseFromString('1.1234567')); // too many decimals
    if not INCLUDE_THOUSAND_SEPARATORS then
    begin
      Assert(not ProblemValue.ParseFromString('1,000.00')); // thousand separator
      Assert(not ProblemValue.ParseFromString('1 000.00')); // thousand separator
      Assert(not ProblemValue.ParseFromString('1.000,00')); // thousand separator
    end;
    // too many decimals - bad
    Assert(ProblemValue.ParseFromString('1.234567'));
    Assert(not ProblemValue.ParseFromString('1.2345678'));
    Assert(ProblemValue.ParseFromString('$1.234567'));
    Assert(not ProblemValue.ParseFromString('$1.2345678'));
    Assert(ProblemValue.ParseFromString('1.2345%'));
    Assert(not ProblemValue.ParseFromString('1.23456%'));
    // decimals mixed with fraction - bad
    Assert(not ProblemValue.ParseFromString('1.2 3|4'));

    // correct input
    Assert(ProblemValue.TestParseFromString('1', vsNormal, 1, 0, 0, 1, 0, usNone));
    Assert(ProblemValue.TestParseFromString('1234567', vsNormal, 1234567, 0, 0, 1, 0, usNone));
    Assert(ProblemValue.TestParseFromString('123456.7', vsNormal, 1234567, 1, 0, 1, 0, usNone));
    Assert(ProblemValue.TestParseFromString('1.234567', vsNormal, 1234567, 6, 0, 1, 0, usNone));
    // decimal comma
    Assert(ProblemValue.TestParseFromString('1,234567', vsNormal, 1234567, 6, 0, 1, 0, usNone));
    // trailing zeros
    Assert(ProblemValue.TestParseFromString('1.0', vsNormal, 1, 0, 0, 1, 0, usNone));
    Assert(ProblemValue.TestParseFromString('1.010', vsNormal, 101, 2, 0, 1, 0, usNone));
    // money
    Assert(ProblemValue.TestParseFromString('$ 2', vsMoney, 2, 0, 0, 1, 0, usNone));
    Assert(ProblemValue.TestParseFromString('2 $', vsMoney, 2, 0, 0, 1, 0, usNone));
    Assert(ProblemValue.TestParseFromString('$2', vsMoney, 2, 0, 0, 1, 0, usNone));
    Assert(ProblemValue.TestParseFromString('2$', vsMoney, 2, 0, 0, 1, 0, usNone));
    Assert(ProblemValue.TestParseFromString('$ 1.01', vsMoney, 101, 2, 0, 1, 0, usNone));
    // percentage
    Assert(ProblemValue.TestParseFromString('2%', vsPercentage, 2, 2, 0, 1, 0, usNone));
    Assert(ProblemValue.TestParseFromString('100%', vsPercentage, 100, 2, 0, 1, 0, usNone));
    Assert(ProblemValue.TestParseFromString('500%', vsPercentage, 500, 2, 0, 1, 0, usNone));
    Assert(ProblemValue.TestParseFromString('2.05%', vsPercentage, 205, 4, 0, 1, 0, usNone));
    Assert(ProblemValue.TestParseFromString('2 %', vsPercentage, 2, 2, 0, 1, 0, usNone));
    Assert(ProblemValue.TestParseFromString('100 %', vsPercentage, 100, 2, 0, 1, 0, usNone));
    Assert(ProblemValue.TestParseFromString('500 %', vsPercentage, 500, 2, 0, 1, 0, usNone));
    Assert(ProblemValue.TestParseFromString('2.05 %', vsPercentage, 205, 4, 0, 1, 0, usNone));
    // fractions
    Assert(ProblemValue.TestParseFromString('1 1|4', vsFraction, 1, 0, 1, 4, 0, usNone));
    Assert(ProblemValue.TestParseFromString('1|4', vsFraction, 0, 0, 1, 4, 0, usNone));
    Assert(ProblemValue.TestParseFromString('1 1|1000', vsFraction, 1, 0, 1, 1000, 0, usNone));
    Assert(ProblemValue.TestParseFromString('1 999|1000', vsFraction, 1, 0, 999, 1000, 0, usNone));
    Assert(ProblemValue.TestParseFromString('1000000 999|1000', vsFraction, 1000000, 0, 999, 1000, 0, usNone));
    Assert(ProblemValue.TestParseFromString('1 2|4', vsFraction, 1, 0, 2, 4, 0, usNone));

    if INCLUDE_IMPROPER_FRACTIONS then
    begin
      // improper fractions accepted
      Assert(ProblemValue.TestParseFromString('3|2', vsFraction, 0, 0, 3, 2, 0, usNone));
      Assert(ProblemValue.TestParseFromString('1 5|4', vsFraction, 1, 0, 5, 4, 0, usNone));
    end else
    begin
      // improper fractions are simplified
      Assert(ProblemValue.TestParseFromString('3|2', vsFraction, 1, 0, 1, 2, 0, usNone));
      Assert(ProblemValue.TestParseFromString('1 5|4', vsFraction, 2, 0, 1, 4, 0, usNone));
    end;

    // bad input
    Assert(not ProblemValue.TestParseFromString('1 1|0', vsFraction, 1, 0, 1, 0, 0, usNone));
    // bad fraction, parsed into a normal value
    Assert(not ProblemValue.TestParseFromString('123|', vsNormal, 123, 0, 1, 0, 0, usNone));


    // units
    if INCLUDE_UNITS then
    begin
      Assert(ProblemValue.TestParseFromString('1mm', vsUnit, 1, 3, 0, 1, -3, usLength));
      Assert(ProblemValue.TestParseFromString('1cm', vsUnit, 1, 2, 0, 1, -2, usLength));
      Assert(ProblemValue.TestParseFromString('1dm', vsUnit, 1, 1, 0, 1, -1, usLength));
      Assert(ProblemValue.TestParseFromString('1m', vsUnit, 1, 0, 0, 1, 0, usLength));
      Assert(ProblemValue.TestParseFromString('1hm', vsUnit, 100, 0, 0, 1, 2, usLength));
      Assert(ProblemValue.TestParseFromString('1km', vsUnit, 1000, 0, 0, 1, 3, usLength));

      Assert(ProblemValue.TestParseFromString('1mg', vsUnit, 1, 3, 0, 1, -3, usWeight));
      Assert(ProblemValue.TestParseFromString('1g', vsUnit, 1, 0, 0, 1, 0, usWeight));
      Assert(ProblemValue.TestParseFromString('1kg', vsUnit, 1000, 0, 0, 1, 3, usWeight));

      Assert(ProblemValue.TestParseFromString('1ml', vsUnit, 1, 3, 0, 1, -3, usVolume));
      Assert(ProblemValue.TestParseFromString('1cl', vsUnit, 1, 2, 0, 1, -2, usVolume));
      Assert(ProblemValue.TestParseFromString('1dl', vsUnit, 1, 1, 0, 1, -1, usVolume));
      Assert(ProblemValue.TestParseFromString('1l', vsUnit, 1, 0, 0, 1, 0, usVolume));

      Assert(ProblemValue.TestParseFromString('1 mm', vsUnit, 1, 3, 0, 1, -3, usLength));
      Assert(ProblemValue.TestParseFromString('1 mg', vsUnit, 1, 3, 0, 1, -3, usWeight));
      Assert(ProblemValue.TestParseFromString('1 ml', vsUnit, 1, 3, 0, 1, -3, usVolume));

      Assert(ProblemValue.TestParseFromString('1234g', vsUnit, 1234, 0, 0, 1, 0, usWeight));
      Assert(ProblemValue.TestParseFromString('1.234g', vsUnit, 1234, 3, 0, 1, 0, usWeight));

      // bad input - too many decimals 0.0001mg = 0.0000001g
      Assert(not ProblemValue.TestParseFromString('0.0001mg', vsUnit, 1, 4, 0, 1, -3, usWeight));
      // value too large - 12345kg = 12345000g
      Assert(not ProblemValue.TestParseFromString('12345kg', vsUnit, 12345, 0, 0, 1, 3, usWeight));
    end;

  finally
    FreeAndNil(ProblemValue);
  end;

  // TODO -cRefactoring: Use DUnit Check-functions instead of Assert()
  CheckTrue(True, 'Avoid DUnit warning: No assertions fired, so test passed');
end;

procedure TProblemValueClassesTests.Test_ClearAndAssign;
begin
  // pre-condition
  CheckNotEquals(10, pv.iValue);
  CheckNotEquals(2, pv.iDecimals);

  pv.ClearAndAssign(10, 2);

  CheckEquals(10, pv.iValue);
  CheckEquals(2, pv.iDecimals);
  CheckTrue(pv.eStyle = vsNormal);

  pv.Clear;
  pv.eStyle := vsFraction;
  pv.iNumerator := 2;
  pv.iDenominator := 3;

  pv.ClearAndAssign(20, 1);

  // should no longer be a fraction
  CheckFalse(pv.eStyle = vsFraction);
  // fraction-specific values should be cleared
  CheckNotEquals(2, pv.iNumerator);
  CheckNotEquals(3, pv.iDenominator);

  CheckEquals(20, pv.iValue);
  CheckEquals(1, pv.iDecimals);

  // just check to see if this compiles
  pv.ClearAndAssign(MAX_PROBLEMVALUE_VALUE, MAX_DECIMALS_LENGTH);
end;

procedure TProblemValueClassesTests.Test_ClearAndAssignFraction;
begin
  // pre-condition
  CheckNotEquals(2, pv.iNumerator);
  CheckNotEquals(3, pv.iDenominator);
  CheckFalse(pv.eStyle = vsFraction);

  pv.ClearAndAssignFraction(10, 2, 3);

  CheckEquals(2, pv.iNumerator);
  CheckEquals(3, pv.iDenominator);
  CheckEquals(10, pv.iValue);
  CheckTrue(pv.eStyle = vsFraction);
  // decimals are always 0 with fraction
  CheckEquals(0, pv.iDecimals);

  pv.Clear;
  pv.eStyle := vsNormal;
  pv.iValue := 2;
  pv.iDecimals := 3;

  pv.ClearAndAssignFraction(3, 1, 4);
  CheckFalse(pv.eStyle = vsNormal);
  // cleared
  CheckEquals(0, pv.iDecimals);
  // raction assigned
  CheckEquals(1, pv.iNumerator);
  CheckEquals(4, pv.iDenominator);

  // just check to see if this compiles
  pv.ClearAndAssignFraction(MAX_PROBLEMVALUE_VALUE, MAX_PROBLEMVALUE_VALUE, MAX_FRACTION_VALUE);
end;


procedure TProblemValueClassesTests.ConvertFractionToDecimal_ShouldReturn_CorrectNrOfDecimals;
begin
  // 2 1|4
  pv.ClearAndAssignFraction(2, 1, 4);

  CheckTrue(pv.ConvertFractionToDecimal);
  // 2.25
  CheckEquals(2, pv.iDecimals);
  CheckTrue(pv.eStyle = vsNormal);

  // 2 1|1000
  pv.ClearAndAssignFraction(2, 1, 1000);

  CheckTrue(pv.ConvertFractionToDecimal);
  // 2.001
  CheckEquals(3, pv.iDecimals);
  CheckTrue(pv.eStyle = vsNormal);

  // 2 5|4
  pv.ClearAndAssignFraction(2, 5, 4);

  // should accept unsimplified fractions
  CheckTrue(pv.ConvertFractionToDecimal);
  // 3.25
  CheckEquals(325, pv.iValue);
  CheckEquals(2, pv.iDecimals);
  CheckTrue(pv.eStyle = vsNormal);
end;

procedure TProblemValueClassesTests.ConvertFractionToDecimal_ShouldFail_OnInvalidFractions;
var
  i: TFractionInteger;
begin
  for i := 2 to MAX_FRACTION_VALUE do
    // all divisions by 3 or 7 result in an infinite number of decimals -> not valid
    // note: this does not cover all cases but tries to test more than just 1 occurence
    if (i mod 3 = 0) or (i mod 7 = 0) then
    begin
      // 2 1|i
      pv.ClearAndAssignFraction(2, 1, i);

      // so: cannot convert 1|i
      CheckFalse(pv.ConvertFractionToDecimal, 'Denominator='+ IntToStr(i));
      // 2 1|i
      CheckEquals(0, pv.iDecimals);
      // should still be a fraction
      CheckTrue(pv.eStyle = vsFraction);
    end;

  pv.Clear;
  CheckTrue(pv.eStyle = vsNormal);
  // must be fraction to do something
  CheckFalse(pv.ConvertFractionToDecimal);
end;

procedure TProblemValueClassesTests.ParseFromString_AssigningNonFractionAfterFraction_ShouldSucceed;
begin
  pv.ParseFromString('1 2|3');
  CheckTrue(pv.eStyle = vsFraction);

  // call ParseFromString() a second time
  // this failed in v4.2.0, because numerator value was not cleared and a fraction was expected
  // this test proves the bug is fixed
  ExpectedException := nil;
  pv.ParseFromString('$10');

  // extra check
  CheckTrue(pv.eStyle = vsMoney);
  CheckTrue(pv.IsValid);
end;

procedure TProblemValueClassesTests.ParseFromString_WithExtraText_ShouldSucceed;
begin
  // v4.4.0 and earlier: failed to trim pre- and postfix correctly
  CheckTrue(pv.ParseFromString('abc 1 2|3 def'));
  CheckTrue(pv.eStyle = vsFraction);

  CheckTrue(pv.ParseFromString('abc 123 def'));
  CheckEquals(123, pv.iValue);

  // prefix is longer
  CheckTrue(pv.ParseFromString('abcdef 456 ghi'));
  CheckEquals(456, pv.iValue);

  // postfix is longer
  CheckTrue(pv.ParseFromString('abc 789 defghi'));
  CheckEquals(789, pv.iValue);

  // extra test
  CheckTrue(pv.ParseFromString('abc 123.456 def'));
  CheckEquals(123456, pv.iValue);
  CheckEquals(3, pv.iDecimals);
end;

procedure TProblemValueClassesTests.ParseFormString_ShouldOrShouldNot_ParseUnitProblems_DependingOnCompilerFlag;
begin
  CheckTrue(pv.ParseFromString('2m'));

  if INCLUDE_UNITS then
    CheckTrue(pv.eStyle = vsUnit)
  else
    CheckTrue(pv.eStyle = vsNormal, 'ParseFromString should reject unit-problems')
end;

procedure TProblemValueClassesTests.ParseFormString_ShouldFallbck_ToHardcodedCurrencyOperator;
begin
  SetCurrencyString('$');
  CheckTrue(pv.ParseFromString('$2'));
  CheckTrue(pv.eStyle = vsMoney);

  // just to be complete
  SetCurrencyString('EUR');
  pv.Clear;
  CheckTrue(pv.ParseFromString('EUR3'));
  CheckTrue(pv.eStyle = vsMoney);
  CheckEquals(3, pv.iValue);

  // actual test: still accept $4 when currencystring has another value
  pv.Clear;
  CheckTrue(pv.ParseFromString('$4'));
  CheckTrue(pv.eStyle = vsMoney);
  CheckEquals(4, pv.iValue);

  Assert(Self is TBaseProblemTestCase, 'CurrencyString must be restored by TestSuite');
end;

procedure TProblemValueClassesTests.AddCurrencySymbol_ShouldSupport_All4CurrencyFormats;
var
  TestFormat: Integer;
  ActualText: string;
begin
  // pre-requisites
  CheckEquals('$', ProblemValueTypes.CurrencyString);
  CheckEquals(2, CurrencyDecimals);

  for TestFormat := 0 to 3 do
  begin
    SetCurrencyFormat(TestFormat);

    ActualText := pv.AddCurrencySymbol('1.25', {AOnlyAlignSpaces=}False);

    case TestFormat of
      CURRENCYSYMBOL_BEFORE_NOSPACE: CheckEquals('$1.25', ActualText);
      CURRENCYSYMBOL_BEHIND_NOSPACE: CheckEquals('1.25$', ActualText);
      CURRENCYSYMBOL_BEHIND_SPACE: CheckEquals('1.25 $', ActualText);
    else
      // CURRENCYSYMBOL_BEFORE_SPACE
      // or fallback
      CheckEquals('$ 1.25', ActualText);
    end;

    ActualText := pv.AddCurrencySymbol('1.25', {AOnlyAlignSpaces=}True);

    case TestFormat of
      CURRENCYSYMBOL_BEFORE_NOSPACE: CheckEquals(' 1.25', ActualText);
      CURRENCYSYMBOL_BEHIND_NOSPACE: CheckEquals('1.25 ', ActualText);
      CURRENCYSYMBOL_BEHIND_SPACE: CheckEquals('1.25  ', ActualText);
    else
      // CURRENCYSYMBOL_BEFORE_SPACE
      // or fallback
      CheckEquals('  1.25', ActualText);
    end;
  end;

  SetCurrencyString('US$');

  for TestFormat := 0 to 3 do
  begin
    SetCurrencyFormat(TestFormat);

    ActualText := pv.AddCurrencySymbol('1.25', {AOnlyAlignSpaces=}False);

    case TestFormat of
      CURRENCYSYMBOL_BEFORE_NOSPACE: CheckEquals('US$1.25', ActualText);
      CURRENCYSYMBOL_BEHIND_NOSPACE: CheckEquals('1.25US$', ActualText);
      CURRENCYSYMBOL_BEHIND_SPACE: CheckEquals('1.25 US$', ActualText);
    else
      // CURRENCYSYMBOL_BEFORE_SPACE
      // or fallback
      CheckEquals('US$ 1.25', ActualText);
    end;

    ActualText := pv.AddCurrencySymbol('1.25', {AOnlyAlignSpaces=}True);

    case TestFormat of
      CURRENCYSYMBOL_BEFORE_NOSPACE: CheckEquals('   1.25', ActualText);
      CURRENCYSYMBOL_BEHIND_NOSPACE: CheckEquals('1.25   ', ActualText);
      CURRENCYSYMBOL_BEHIND_SPACE: CheckEquals('1.25    ', ActualText);
    else
      // CURRENCYSYMBOL_BEFORE_SPACE
      // or fallback
      CheckEquals('    1.25', ActualText);
    end;
  end;

  Assert(Self is TBaseProblemTestCase, 'CurrencyFormat and CurrencyString must be restored by TestSuite');
end;

procedure TProblemValueClassesTests.ConvertAnswerDecimalsToCurrencyDecimals_ExpandDecimals;
begin
  AnswerValue.eStyle := vsMoney;
  AnswerValue.iDecimals := 0;
  AnswerValue.iValue := 2;

  SetCurrencyDecimals(2);
  // changes 2 -> $2.00
  AnswerValue.ConvertAnswerDecimalsToCurrencyDecimals;

  CheckTrue(AnswerValue.eStyle = vsMoney);
  CheckEquals(CurrencyDecimals, AnswerValue.iDecimals);
  CheckEquals(200, AnswerValue.iValue);

  AnswerValue.Clear;

  SetCurrencyDecimals(1);
  AnswerValue.eStyle := vsMoney;
  AnswerValue.iDecimals := 0;
  AnswerValue.iValue := 123;

  // changes 123 -> $123.0
  AnswerValue.ConvertAnswerDecimalsToCurrencyDecimals;

  CheckTrue(AnswerValue.eStyle = vsMoney);
  CheckEquals(CurrencyDecimals, AnswerValue.iDecimals);
  CheckEquals(1230, AnswerValue.iValue);

  AnswerValue.Clear;
  AnswerValue.iValue := 2;

  // not currency, nothing should change
  AnswerValue.ConvertAnswerDecimalsToCurrencyDecimals;

  CheckFalse(AnswerValue.eStyle = vsMoney);
  CheckEquals(0, AnswerValue.iDecimals);
  CheckEquals(2, AnswerValue.iValue);

  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
end;

procedure TProblemValueClassesTests.ConvertAnswerDecimalsToCurrencyDecimals_ShrinkDecimals;
begin
  SetCurrencyDecimals(2);
  AnswerValue.eStyle := vsMoney;
  AnswerValue.iDecimals := 3;
  AnswerValue.iValue := 1250; // $1.250

  // changes $1.250 -> $1.25
  AnswerValue.ConvertAnswerDecimalsToCurrencyDecimals;

  CheckTrue(AnswerValue.eStyle = vsMoney);
  CheckEquals(CurrencyDecimals, AnswerValue.iDecimals);
  CheckEquals(125, AnswerValue.iValue);

  AnswerValue.Clear;
  SetCurrencyDecimals(0);
  AnswerValue.eStyle := vsMoney;
  AnswerValue.iDecimals := 2;
  AnswerValue.iValue := 1250; // $12.50

  // changes $12.50 -> $12.5  (should not be lossy)
  AnswerValue.ConvertAnswerDecimalsToCurrencyDecimals;

  CheckTrue(AnswerValue.eStyle = vsMoney);
  CheckEquals(1, AnswerValue.iDecimals);
  CheckEquals(125, AnswerValue.iValue);

  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
end;

procedure TProblemValueClassesTests.ConvertAnswerDecimalsToCurrencyDecimals_LargeValues;
var
  StubOptions: TProblemTextOptions;
begin
  StubOptions := [toDisplaySymbol];
  
  SetCurrencyDecimals(2);
  AnswerValue.eStyle := vsMoney;
  AnswerValue.iDecimals := 0;
  AnswerValue.iValue := MAX_PROBLEMVALUE_VALUE;

  // illegal action, nothing should happen
  AnswerValue.ConvertAnswerDecimalsToCurrencyDecimals;

  CheckTrue(AnswerValue.eStyle = vsMoney);
  CheckEquals(0, AnswerValue.iDecimals);
  CheckEquals(MAX_PROBLEMVALUE_VALUE, AnswerValue.iValue);
  // extra check, make sure no exceptions are raised
  CheckNotEquals('', AnswerValue.GetProblemValueText(StubOptions));

  AnswerValue.Clear;
  SetCurrencyDecimals(MAX_DECIMALS_LENGTH); // 6 is maximum support
  AnswerValue.eStyle := vsMoney;
  AnswerValue.iDecimals := 0;
  AnswerValue.iValue := 1;

  // convert 1 -> $1,000000
  AnswerValue.ConvertAnswerDecimalsToCurrencyDecimals;

  CheckTrue(AnswerValue.eStyle = vsMoney);
  CheckEquals(MAX_DECIMALS_LENGTH, AnswerValue.iDecimals);
  CheckEquals(1000000, AnswerValue.iValue);
  // extra check, make sure no exceptions are raised
  CheckNotEquals('', AnswerValue.GetProblemValueText(StubOptions));

  // Check for division by zero
  AnswerValue.Clear;
  SetCurrencyDecimals(2);
  AnswerValue.eStyle := vsMoney;
  AnswerValue.iDecimals := 0;
  AnswerValue.iValue := 0;

  // 0 -> $0.00, no exception should occur
  AnswerValue.ConvertAnswerDecimalsToCurrencyDecimals;
  CheckEquals(0, AnswerValue.iValue);
  CheckEquals(CurrencyDecimals, AnswerValue.iDecimals);

  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
end;

procedure TProblemValueClassesTests.Fix_GetProblemValueText_ShouldNotRaiseException_ForHighCurrencyDecimals;
var
  OldValue: Boolean;
begin
  OldValue := PROBLEMVALUE_DEBUGGING;
  // otherwise test will fail, a debug exception is raised when CurrencyDecimals>6
  PROBLEMVALUE_DEBUGGING := False;
  try
    Assert(CurrencyDecimals = 2, 'set by testbase');

    AnswerValue.Clear;
    // trick to set style to vsMoney with high CurrencyDecimals
    AnswerValue.eStyle := vsMoney;
    AnswerValue.iValue := 1;
    CheckEquals(2, AnswerValue.iDecimals);
    SetCurrencyDecimals(MAX_DECIMALS_LENGTH + 1); // 6 is maximum support
    CheckTrue(AnswerValue.eStyle = vsMoney);
    // still 2 after CurrencyDecimals changed
    CheckEquals(2, AnswerValue.iDecimals);

    // test
    ExpectedException := nil;
    CheckNotEquals('', AnswerValue.GetProblemValueText([toDisplaySymbol]));
    CheckTrue(True, 'No exception was raised');

    // Extra: vsMoney does not support Decimals>6
    // TODO: This behaviour may need to change
    AnswerValue.Clear;
    AnswerValue.iValue := 1;
    SetCurrencyDecimals(MAX_DECIMALS_LENGTH + 1); // 6 is maximum supported
    AnswerValue.eStyle := vsMoney;
    // set to vsMoney is refused, because CurrencyDecimals is too large
    CheckFalse(AnswerValue.eStyle = vsMoney);
    CheckEquals(0, AnswerValue.iDecimals);

    // debugging only
    PROBLEMVALUE_DEBUGGING := True;

    AnswerValue.Clear;
    AnswerValue.iValue := 1;
    SetCurrencyDecimals(2); // valid
    AnswerValue.eStyle := vsMoney;
    SetCurrencyDecimals(MAX_DECIMALS_LENGTH + 1); // 6 is maximum supported

    // test
    ExpectedException := Exception;
    CheckNotEquals('', AnswerValue.GetProblemValueText([toDisplaySymbol]));
    Fail('Expected debug exception not raised');
  finally
    PROBLEMVALUE_DEBUGGING := OldValue;
    Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
  end;
end;

procedure TProblemValueClassesTests.SetStyle_ShouldNot_RelyOnExceptions_RegressionTest;
begin
  SetCurrencyDecimals(2);

  pv.iDecimals := 2;
  pv.iValue := 100;
  // test SetStyle
  pv.eStyle := vsMoney;
  // Normal situation  convert 2.00 -> $2.00
  CheckTrue(pv.eStyle = vsMoney);
  CheckEquals(2, pv.iDecimals);
  CheckEquals(100, pv.iValue);

  SetCurrencyDecimals(0);

  pv.Clear;
  pv.iDecimals := 2;
  pv.iValue := 300;
  // test SetStyle
  pv.eStyle := vsMoney;
  // Normal situation  convert 2.00 -> $2
  CheckTrue(pv.eStyle = vsMoney);
  CheckEquals(0, pv.iDecimals);
  CheckEquals(3, pv.iValue);

  SetCurrencyDecimals(0);

  pv.Clear;
  pv.iDecimals := 6;
  pv.iValue := 2000000;
  // test SetStyle
  pv.eStyle := vsMoney;
  // possible: convert 2.000000 to $2
  CheckTrue(pv.eStyle = vsMoney);
  // should keep old values
  CheckEquals(0, pv.iDecimals);
  CheckEquals(2, pv.iValue);

  SetCurrencyDecimals(6);

  pv.Clear;
  pv.iDecimals := 0;
  pv.iValue := 4;
  // test SetStyle
  pv.eStyle := vsMoney;
  // possible: convert 4 to $4.000000
  CheckTrue(pv.eStyle = vsMoney);
  // should keep old values
  CheckEquals(6, pv.iDecimals);
  CheckEquals(4000000, pv.iValue);

  SetCurrencyDecimals(2);

  pv.Clear;
  pv.iDecimals := 4;
  pv.iValue := 123;
  // test SetStyle
  pv.eStyle := vsMoney;
  // not possible, because changing  0.0123 -> $0.01? would lead to data loss
  CheckTrue(pv.eStyle = vsNormal);
  CheckEquals(4, pv.iDecimals);
  CheckEquals(123, pv.iValue);

  pv.Clear;
  pv.iDecimals := 6;
  pv.iValue := 123;
  // test SetStyle
  pv.eStyle := vsMoney;
  // cannot covert to vsMoney, because reducing number of decimals to 2 is not possible with value 0.000123 -> 0.00?
  CheckTrue(pv.eStyle = vsNormal);
  // should keep old values  
  CheckEquals(6, pv.iDecimals);
  CheckEquals(123, pv.iValue);

  SetCurrencyDecimals(0);

  pv.Clear;
  pv.iDecimals := 6;
  pv.iValue := 345;
  // test SetStyle
  pv.eStyle := vsMoney;
  // cannot covert to vsMoney, because reducing number of decimals to 0 is not possible with value 0.000345 -> 0?
  CheckTrue(pv.eStyle = vsNormal);
  // should keep old values
  CheckEquals(6, pv.iDecimals);
  CheckEquals(345, pv.iValue);

  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
end;

procedure TProblemValueClassesTests.SetStyle_ShouldNot_RelyOnExceptions_Fix;
begin
  SetCurrencyDecimals(6);
  pv.Clear;
  pv.iDecimals := 1;
  pv.iValue := 123;
  // test SetStyle
  pv.eStyle := vsMoney;
  // cannot covert to vsMoney, because increasing number of decimals from 1 to 6 is not possible with value 12.3 -> 12.300000
  CheckTrue(pv.eStyle = vsNormal);
  // should keep old values
  CheckEquals(1, pv.iDecimals);
  CheckEquals(123, pv.iValue);

  SetCurrencyDecimals(6);
  pv.Clear;
  pv.iDecimals := 0;
  pv.iValue := 2;
  // test SetStyle
  pv.eStyle := vsMoney;
  // successfully set to money
  CheckTrue(pv.eStyle = vsMoney);
  CheckEquals(6, pv.iDecimals);
  CheckEquals(2000000, pv.iValue);

  SetCurrencyDecimals(8);
  Assert(CurrencyDecimals > MAX_DECIMALS_LENGTH, 'This test should check to see if SetStyle still works when CurrencyDecimals is out-of-bounds');
  pv.Clear;
  pv.iDecimals := 0;
  pv.iValue := 2;
  // test SetStyle
  pv.eStyle := vsMoney;
  // cannot covert to vsMoney, because increasing number of decimals from 0 to 8 is not possible
  CheckTrue(pv.eStyle = vsNormal);
  // should keep old values
  CheckEquals(0, pv.iDecimals);
  CheckEquals(2, pv.iValue);

  SetCurrencyDecimals(0);
  pv.Clear;
  pv.iDecimals := 6;
  pv.iValue := 2000000;
  // test SetStyle
  pv.eStyle := vsMoney;
  // successfully set to money
  CheckTrue(pv.eStyle = vsMoney);
  CheckEquals(0, pv.iDecimals);
  CheckEquals(2, pv.iValue);

  SetCurrencyDecimals(0);
  pv.Clear;
  pv.iDecimals := 6;
  pv.iValue := 2;
  // test SetStyle
  pv.eStyle := vsMoney;
  // cannot covert to vsMoney, because decreasing number of decimals from 6 to 0 is not possible
  CheckTrue(pv.eStyle = vsNormal);
  // should keep old values
  CheckEquals(6, pv.iDecimals);
  CheckEquals(2, pv.iValue);

  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
end;

procedure TProblemValueClassesTests.GetValueAsIntegerConvention_AcceptanceTest;

  procedure _TestValue(const AExpectedIntValue: TProblemInteger; const AValueAsString: string);
  var
    ParseResult: Boolean;
    ValueFactor: Integer;
  begin
    pv.Clear;
    ParseResult := pv.ParseFromString(AValueAsString);
    CheckTrue(ParseResult, AValueAsString);
    Assert(pv.IsValid, AValueAsString);
    CheckEquals(AExpectedIntValue, pv.iValueAsIntegerConvention, AValueAsString);

    if pv.eStyle = vsNormal then
    begin
      // percentages
      if pv.iDecimals <= MAX_DECIMALS_LENGTH - 2 then
      begin
        pv.Clear;
        ParseResult := pv.ParseFromString(AValueAsString + '%');
        CheckTrue(ParseResult, AValueAsString + '%');
        CheckEquals(AValueAsString + '%', pv.GetProblemValueText([toDisplaySymbol]));
        Assert(pv.IsValid, AValueAsString + '%');
        CheckEquals(AExpectedIntValue, pv.iValueAsIntegerConvention, AValueAsString + '%');
      end
      else
      begin
        pv.Clear;
        ParseResult := pv.ParseFromString(AValueAsString + '%');
        // too many decimals to be a percentage, skip test
        CheckFalse(ParseResult, AValueAsString + '%');
      end;

      // money
      pv.Clear;
      ParseResult := pv.ParseFromString('$' + AValueAsString);
      // $12345.6 valid
      // $123456.7 invalid
      // $1.234567 valid
      // $1234567 invalid
      ValueFactor := 1;
      if CurrencyDecimals - pv.iDecimals > 0 then
        ValueFactor := Power10(CurrencyDecimals - pv.iDecimals);
      if (AExpectedIntValue * ValueFactor < MAX_PROBLEMVALUE_VALUE) then
      begin
        CheckTrue(ParseResult, '$' + AValueAsString);
        Assert(pv.IsValid, AValueAsString);
        CheckEquals(AExpectedIntValue, pv.iValueAsIntegerConvention, '$' + AValueAsString);
      end
      else
        CheckFalse(ParseResult, '$' + AValueAsString);
    end;
  end;
  
begin
  SetCurrencyDecimals(2);
  
  _TestValue(1, '1');
  _TestValue(10, '10');
  _TestValue(100, '100');
  _TestValue(1000, '1000');
  _TestValue(10000, '10000');
  _TestValue(100000, '100000');
  _TestValue(1000000, '1000000');

  _TestValue(1,'1');
  _TestValue(12,'12');
  _TestValue(123, '123');
  _TestValue(1234,'1234');
  _TestValue(12345,'12345');
  _TestValue(123456,'123456');
  _TestValue(1234567, '1234567');

  _TestValue(1,'1');
  _TestValue(12,'1.2');
  _TestValue(123,'1.23');
  _TestValue(1234,'1.234');
  _TestValue(12345,'1.2345');
  _TestValue(123456,'1.23456');
  _TestValue(1234567, '1.234567');

  _TestValue(1,'1');
  _TestValue(12,'12');
  _TestValue(123, '12.3');
  _TestValue(1234,'12.34');
  _TestValue(12345,'123.45');
  _TestValue(123456,'12345.6');
  _TestValue(1234567, '123.4567');

  _TestValue(2, '0.2');
  _TestValue(2, '0.02');
  _TestValue(2, '0.002');
  _TestValue(2, '0.0002');
  _TestValue(2, '0.00002');
  _TestValue(2, '0.000002');

  _TestValue(12, '1.2'); 
  _TestValue(2, '0.2');
  _TestValue(22, '0.22');
  _TestValue(202, '0.202');
  _TestValue(2002, '0.2002');
  _TestValue(20002, '0.20002');
  _TestValue(200002, '0.200002');

  _TestValue(2, '0.2');
  _TestValue(2, '0.02');
  _TestValue(2, '0.002');
  _TestValue(2, '0.0002');
  _TestValue(2, '0.00002');
  _TestValue(2, '0.000002');

  _TestValue(12, '1.2'); 
  _TestValue(2, '0.2');
  _TestValue(22, '0.22');
  _TestValue(202, '0.202');
  _TestValue(2002, '0.2002');
  _TestValue(20002, '0.20002');
  _TestValue(200002, '0.200002');

  // fractions: enforce lower limit of 200
  _TestValue(MIN_FRACTIONVALUE_INTCONVENTION, '1|2');
  _TestValue(MIN_FRACTIONVALUE_INTCONVENTION, '2 1|2');
  _TestValue(MIN_FRACTIONVALUE_INTCONVENTION, '2 1|8'); // 2*8 = 16, still less than 20
  _TestValue(24, '2 1|12');
  _TestValue(199, '1|199');
  // fractions: calculated value >200
  _TestValue(201, '1|201');
  _TestValue(250 * 2, '250 1|2');
  _TestValue(1000, '1000|2');
  _TestValue(1000, '3|1000');
  _TestValue(500 * 3, '500 2|3');
  _TestValue(1000, '1|1000');
  _TestValue(5000, '5 1|1000');
  _TestValue(1000, '5 1000|2');

  // no exceptions should be raised:
  _TestValue(MAX_PROBLEMVALUE_VALUE, '1000000 999|1000');
  _TestValue(MAX_PROBLEMVALUE_VALUE, '1000000 999999|1000');
  _TestValue(MAX_PROBLEMVALUE_VALUE, '9999998 999999|1000');

  pv.Clear;
  pv.iValue := 20;
  pv.iDecimals := 2;
  // 0.20
  CheckEquals(20, pv.iValueAsIntegerConvention);
  pv.RemoveTrailingZeros;
  // 0.2
  CheckEquals(2, pv.iValueAsIntegerConvention);

  pv.Clear;
  pv.iValue := 2000000;
  pv.iDecimals := 6;
  // 2.000000
  CheckEquals(2000000, pv.iValueAsIntegerConvention);
  pv.RemoveTrailingZeros;
  // 2
  CheckEquals(2, pv.iValueAsIntegerConvention);

  if INCLUDE_UNITS then
    Assert(False, 'Not implemented for units');  
end;

procedure TProblemValueClassesTests.GetValueAsIntegerConvention_ForPercentages;
begin
  pv.Clear;

  pv.eStyle := vsPercentage;
  pv.iValue := 50;
  pv.iDecimals := 2;
  // 50%
  CheckEquals('50%', pv.GetProblemValueText([toDisplaySymbol]));
  CheckEquals(50, pv.iValueAsIntegerConvention);

  // 51%
  pv.iValue := 51;
  CheckEquals(51, pv.iValueAsIntegerConvention);

  // 0.5%
  pv.iValue := 5;
  pv.iDecimals := 3;
  CheckEquals('0.5%', pv.GetProblemValueText([toDisplaySymbol]));
  CheckEquals(5, pv.iValueAsIntegerConvention);

  // 1.5%
  pv.iValue := 15;
  pv.iDecimals := 3;
  CheckEquals('1.5%', pv.GetProblemValueText([toDisplaySymbol]));
  CheckEquals(15, pv.iValueAsIntegerConvention);

  // 10.5%
  pv.iValue := 105;
  pv.iDecimals := 3;
  CheckEquals('10.5%', pv.GetProblemValueText([toDisplaySymbol]));
  CheckEquals(105, pv.iValueAsIntegerConvention);

  // 500%
  pv.iValue := 5;  // 5 * x == 500% * x
  pv.iDecimals := 0;
  CheckEquals('500%', pv.GetProblemValueText([toDisplaySymbol]));
  CheckEquals(500, pv.iValueAsIntegerConvention);

  // 500%
  pv.iValue := 500;  // 5.00 * x == 500% * x
  pv.iDecimals := 2;
  CheckEquals('500%', pv.GetProblemValueText([toDisplaySymbol]));
  CheckEquals(500, pv.iValueAsIntegerConvention);

  // 501%
  pv.iValue := 501;  // 5.01 * x == 501% * x
  pv.iDecimals := 2;
  CheckEquals('501%', pv.GetProblemValueText([toDisplaySymbol]));
  CheckEquals(501, pv.iValueAsIntegerConvention);

  // 0.500%
  pv.iValue := 500;
  pv.iDecimals := 5;
  CheckEquals('0.5%', pv.GetProblemValueText([toDisplaySymbol]));
  CheckEquals(500, pv.iValueAsIntegerConvention);

  // 0.512%
  pv.iValue := 512;
  pv.iDecimals := 5;
  CheckEquals('0.512%', pv.GetProblemValueText([toDisplaySymbol]));
  CheckEquals(512, pv.iValueAsIntegerConvention);
end;

procedure TProblemValueClassesTests.GetValueAsIntegerConvention_BugFix_Decimals;
begin
  SetCurrencyDecimals(3);
  pv.iValue := 512;
  pv.iDecimals := 3;
  pv.eStyle := vsMoney;

  CheckEquals(512, pv.iValueAsIntegerConvention);

  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
end;

procedure TProblemValueClassesTests.InconsistencyFix_Percentages_2DecimalsOffsetOrNot;
begin
  pv.eStyle := vsPercentage;
  pv.iValue := 50;
  pv.iDecimals := 2;
  // 50%
  CheckEquals('50%', pv.GetProblemValueText([toDisplaySymbol]));
  CheckEquals(50, pv.iValueAsIntegerConvention);
  pv.Clear;
  pv.ParseFromString('50%');
  CheckEquals(50, pv.iValue);
  CheckEquals(2, pv.iDecimals);
end;

procedure TProblemValueClassesTests.GetProblemValueMetrics_SmokeTest_CurrencyDecimals;
var
  CurrentCurrDecimals: TDecimalDigits;
  DigitsBeforeDecimal: TAlignDigits;
  DigitsAfterDecimal: TAlignDigits;
  DigitsFracNum, DigitsFracDen: TAlignDigits;
begin
  for CurrentCurrDecimals := Low(TDecimalDigits) to High(TDecimalDigits) do
  begin
    SetCurrencyDecimals(CurrentCurrDecimals);
    pv.Clear;
    // creates a 2-decimal currency, even if CurrencyDecimals=0
    pv.ParseFromString('$1.25');

    CheckEquals(2, pv.iDecimals);
    CheckEquals(125, pv.iValue);
    CheckTrue(pv.eStyle = vsMoney);

    pv.GetProblemValueMetrics({var}DigitsBeforeDecimal, {var}DigitsAfterDecimal, {var}DigitsFracNum, DigitsFracDen);

    CheckEquals(1, DigitsBeforeDecimal);

    if CurrencyDecimals <= 2 then
      // $1.25, even if currency decimals<2
      CheckEquals(2,  DigitsAfterDecimal)
    else
      // $1.250 etc.
      CheckEquals(CurrencyDecimals,  DigitsAfterDecimal);

    CheckEquals(0, DigitsFracNum);
    CheckEquals(0, DigitsFracDen);
  end;

  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
end;

procedure TProblemValueClassesTests.GetProblemValueMetrics_Fix_ShouldNotRemove_TrailingZeros;
var
  DigitsBeforeDecimal: TAlignDigits;
  DigitsAfterDecimal: TAlignDigits;
  DigitsFracNum, DigitsFracDen: TAlignDigits;
begin
  pv.Clear;
  pv.iValue := 100;
  pv.iDecimals := 2;

  CheckEquals(2, pv.iDecimals);
  CheckEquals(100, pv.iValue);
  CheckTrue(pv.eStyle = vsNormal);

  pv.GetProblemValueMetrics({var}DigitsBeforeDecimal, {var}DigitsAfterDecimal, {var}DigitsFracNum, DigitsFracDen);

  CheckEquals(2, pv.iDecimals);
  CheckEquals(100, pv.iValue);
  CheckTrue(pv.eStyle = vsNormal);

  CheckEquals(1, DigitsBeforeDecimal);
  CheckEquals(2, DigitsAfterDecimal);

  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
end;

procedure TProblemValueClassesTests.GetProblemValueText_ExtremeValues_ShouldNotRaiseExceptions;
begin
  pv.ParseFromString('9999998');
  pv.eStyle := vsPercentage;
  pv.iDecimals := 0;

  CheckNotEquals('', pv.GetProblemValueText([]));
  CheckNotEquals('', pv.GetProblemValueText([toThousandSeparator]));

  pv.iDecimals := 1;
  CheckNotEquals('', pv.GetProblemValueText([]));
  CheckNotEquals('', pv.GetProblemValueText([toThousandSeparator]));

  pv.ParseFromString('0.000001');
  CheckNotEquals('', pv.GetProblemValueText([]));
  CheckNotEquals('', pv.GetProblemValueText([toThousandSeparator]));

  pv.ParseFromString('$0.000001');
  CheckNotEquals('', pv.GetProblemValueText([]));
  CheckNotEquals('', pv.GetProblemValueText([toThousandSeparator]));

  Assert(pv.ParseFromString('$99999.98'));
  CheckNotEquals('', pv.GetProblemValueText([]));
  CheckNotEquals('', pv.GetProblemValueText([toThousandSeparator]));
  
  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
end;

procedure TProblemValueClassesTests.GetProblemValueText_AcceptanceTest_WithThousandSeparator;
begin
  SetThousandSeparator(','); // not used
  SetDecimalSeparator('.');

  pv.ParseFromString('1234567');
  CheckEquals('1234567', pv.GetProblemValueText([]));
  CheckEquals('1,234,567', pv.GetProblemValueText([toThousandSeparator]));

  pv.ParseFromString('12345 1|1000');
  CheckEquals('12345 1|1000', pv.GetProblemValueText([]));
  CheckEquals('12,345 1|1,000', pv.GetProblemValueText([toThousandSeparator]));

  pv.ParseFromString('12345 1001|1000');
  Assert(pv.CanSimplifyFraction, 'unsimplified fraction needed for test');
  CheckEquals('12345 1001|1000', pv.GetProblemValueText([]));
  CheckEquals('12,345 1,001|1,000', pv.GetProblemValueText([toThousandSeparator]));

  // only fraction (other code-path)
  pv.ParseFromString('1001|1000');
  Assert(pv.CanSimplifyFraction, 'unsimplified fraction needed for test');
  CheckEquals('1001|1000', pv.GetProblemValueText([]));
  CheckEquals('1,001|1,000', pv.GetProblemValueText([toThousandSeparator]));

  // only fraction numerator 1
  pv.Clear;
  pv.ParseFromString('1|1000');
  CheckTrue(pv.CheckValue(vsFraction, 0, 0, 1, 1000, 0, usNone));
  CheckTrue(pv.IsValid);
  CheckEquals('1|1000', pv.GetProblemValueText([]));
  CheckEquals('1|1,000', pv.GetProblemValueText([toThousandSeparator]));

  // uitbreiden met alle decimals en alle currencystrings

  // check decimals 1-6, because of case-statement, different code paths
  pv.ParseFromString('123456.7');
  CheckEquals('123456.7', pv.GetProblemValueText([]));
  CheckEquals('123,456.7', pv.GetProblemValueText([toThousandSeparator]));

  pv.ParseFromString('12345.67');
  CheckEquals('12345.67', pv.GetProblemValueText([]));
  CheckEquals('12,345.67', pv.GetProblemValueText([toThousandSeparator]));

  pv.ParseFromString('1234.567');
  CheckEquals('1234.567', pv.GetProblemValueText([]));
  CheckEquals('1,234.567', pv.GetProblemValueText([toThousandSeparator]));

  pv.ParseFromString('123.4567');
  CheckEquals('123.4567', pv.GetProblemValueText([]));
  CheckEquals('123.4567', pv.GetProblemValueText([toThousandSeparator]));

  pv.ParseFromString('12.34567');
  CheckEquals('12.34567', pv.GetProblemValueText([]));
  CheckEquals('12.34567', pv.GetProblemValueText([toThousandSeparator]));

  pv.ParseFromString('1.234567');
  CheckEquals('1.234567', pv.GetProblemValueText([]));
  CheckEquals('1.234567', pv.GetProblemValueText([toThousandSeparator]));

  // check currencydecimals 0-6, because of case-statement, different code paths
  SetCurrencyDecimals(0);
  pv.ParseFromString('$1234250');
  CheckEquals('$ 1234250', pv.GetProblemValueText([]));
  CheckEquals('$ 1,234,250', pv.GetProblemValueText([toThousandSeparator]));

  SetCurrencyDecimals(1);
  pv.ParseFromString('$12342.5');
  CheckEquals('$ 12342.5', pv.GetProblemValueText([]));
  CheckEquals('$ 12,342.5', pv.GetProblemValueText([toThousandSeparator]));

  SetCurrencyDecimals(2);
  pv.ParseFromString('$1234.25');
  CheckEquals('$ 1234.25', pv.GetProblemValueText([]));
  CheckEquals('$ 1,234.25', pv.GetProblemValueText([toThousandSeparator]));

  SetCurrencyDecimals(3);
  pv.ParseFromString('$1234.250');
  CheckEquals('$ 1234.250', pv.GetProblemValueText([]));
  CheckEquals('$ 1,234.250', pv.GetProblemValueText([toThousandSeparator]));

  SetCurrencyDecimals(4);
  pv.ParseFromString('$123.4250');
  CheckEquals('$ 123.4250', pv.GetProblemValueText([]));
  CheckEquals('$ 123.4250', pv.GetProblemValueText([toThousandSeparator]));

  SetCurrencyDecimals(5);
  pv.ParseFromString('$12.34250');
  CheckEquals('$ 12.34250', pv.GetProblemValueText([]));
  CheckEquals('$ 12.34250', pv.GetProblemValueText([toThousandSeparator]));

  SetCurrencyDecimals(6);
  pv.ParseFromString('$1.234250');
  CheckEquals('$ 1.234250', pv.GetProblemValueText([]));
  CheckEquals('$ 1.234250', pv.GetProblemValueText([toThousandSeparator]));

  pv.ParseFromString('1234.25%');
  CheckEquals('1234.25%', pv.GetProblemValueText([]));
  CheckEquals('1,234.25%', pv.GetProblemValueText([toThousandSeparator]));


  // smoke test with space separator
  SetThousandSeparator(' '); // space
  SetDecimalSeparator('.');

  pv.ParseFromString('1234567');
  CheckEquals('1 234 567', pv.GetProblemValueText([toThousandSeparator]));

  pv.ParseFromString('12345 1|1000');
  CheckEquals('12 345 1|1 000', pv.GetProblemValueText([toThousandSeparator]));

  pv.ParseFromString('12345 1001|1000');
  Assert(pv.CanSimplifyFraction, 'unsimplified fraction needed for test');
  CheckEquals('12 345 1 001|1 000', pv.GetProblemValueText([toThousandSeparator]));

  // only fraction (other code-path)
  pv.ParseFromString('1001|1000');
  Assert(pv.CanSimplifyFraction, 'unsimplified fraction needed for test');
  CheckEquals('1 001|1 000', pv.GetProblemValueText([toThousandSeparator]));

  pv.ParseFromString('1234.567');
  CheckEquals('1 234.567', pv.GetProblemValueText([toThousandSeparator]));

  pv.ParseFromString('1.234567');
  CheckEquals('1.234567', pv.GetProblemValueText([toThousandSeparator]));

  SetCurrencyDecimals(2);
  pv.ParseFromString('$1234.25');
  CheckEquals('$ 1 234.25', pv.GetProblemValueText([toThousandSeparator]));

  pv.ParseFromString('1234.25%');
  CheckEquals('1 234.25%', pv.GetProblemValueText([toThousandSeparator]));

  // smoke test with 'none' separator
  SetThousandSeparator(DO_NOT_SHOW_THOUSANDSEPARATOR_VALUE);
  Assert(DO_NOT_SHOW_THOUSANDSEPARATOR_VALUE = #0);
  SetDecimalSeparator('.');

  pv.ParseFromString('1234567');
  CheckEquals('1234567', pv.GetProblemValueText([toThousandSeparator]));

{
  SetThousandSeparator(',';
  SetDecimalSeparator('.';

  pv.ParseFromString('1234567');

  pv.ParseFromString('12,345 1|1000');

  pv.ParseFromString('12,345 1001|1000');
  Assert(pv.CanSimplifyFraction, 'unsimplified fraction needed for test');

  // only fraction (other code-path)
  pv.ParseFromString('1001|1000');
  Assert(pv.CanSimplifyFraction, 'unsimplified fraction needed for test');

  pv.ParseFromString('1234.567');

  pv.ParseFromString('1.234567');

  pv.ParseFromString('$1234.25');

  pv.ParseFromString('1234.25%');
}
  
  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

procedure TProblemValueClassesTests.GetAlignedProblemValueText_BugFix_WhenCurrencyDecimalsIsZero;
var
  CurrentCurrDecimals: TDecimalDigits;
  ActualString: string;
  Align: TProblemValueAlign;
  ExpRtfTag: string;
begin
  SetThousandSeparator(',');

  ExpRtfTag := TrimRight(STUB_PROBLEMVALUE_RTF_TAGS.sAfterValueBefUnit + STUB_PROBLEMVALUE_RTF_TAGS.sAfterValue) + STUB_PROBLEMVALUE_RTF_TAGS.sAfterProblemText;

  for CurrentCurrDecimals := Low(TDecimalDigits) to High(TDecimalDigits) do
  begin
    InitProblemValueAlign(Align);
    Align.bAlignMoneyStyle := True;

    SetCurrencyDecimals(CurrentCurrDecimals);
    pv.Clear;
    // creates a 2-decimal currency, failed with CurrencyDecimals=0
    pv.ParseFromString('$1.25');

    CheckEquals(2, pv.iDecimals);
    CheckEquals(125, pv.iValue);
    CheckTrue(pv.eStyle = vsMoney);

    ActualString := pv.GetAlignedProblemValueText([toIncludeEqualSign], Align, {IncludeSymbol=}True);
    case CurrencyDecimals of
      0, 1, 2:
        CheckEquals('$ 1.25', ActualString);
      3: CheckEquals('$ 1.250', ActualString);
      4: CheckEquals('$ 1.2500', ActualString);
      5: CheckEquals('$ 1.25000', ActualString);
      6: CheckEquals('$ 1.250000', ActualString);
    end;

    ActualString := pv.GetAlignedProblemValueTextRTF([toIncludeEqualSign], Align, STUB_PROBLEMVALUE_RTF_TAGS);
    case CurrencyDecimals of
      0, 1, 2:
        CheckEquals('$ 1.25' + ExpRtfTag, ActualString);
      3: CheckEquals('$ 1.250' + ExpRtfTag, ActualString);
      4: CheckEquals('$ 1.2500' + ExpRtfTag, ActualString);
      5: CheckEquals('$ 1.25000' + ExpRtfTag, ActualString);
      6: CheckEquals('$ 1.250000' + ExpRtfTag, ActualString);
    end;

    if INCLUDE_THOUSAND_SEPARATORS then
    begin
      // thousand separator
      pv.Clear;
      // creates a 2-decimal currency, failed with CurrencyDecimals=0
      pv.ParseFromString('$1250.00');

      CheckEquals(2, pv.iDecimals);
      CheckEquals(125000, pv.iValue);
      CheckTrue(pv.eStyle = vsMoney);

      ActualString := pv.GetAlignedProblemValueText([toIncludeEqualSign, toThousandSeparator], Align, {IncludeSymbol=}True);
      case CurrencyDecimals of
        0: CheckEquals('$ 1,250', ActualString);
        1: CheckEquals('$ 1,250.0', ActualString);
        2: CheckEquals('$ 1,250.00', ActualString);
        3: CheckEquals('$ 1,250.000', ActualString);
        4..6: ; // TODO -cRefactoring: Consider this value as invalid $1,250.0000 has 8 digits -> invalid
      end;

      ActualString := pv.GetAlignedProblemValueTextRTF([toIncludeEqualSign, toThousandSeparator], Align, STUB_PROBLEMVALUE_RTF_TAGS);
      case CurrencyDecimals of
        0: CheckEquals('$ 1,250' + ExpRtfTag, ActualString);
        1: CheckEquals('$ 1,250.0' + ExpRtfTag, ActualString);
        2: CheckEquals('$ 1,250.00' + ExpRtfTag, ActualString);
        3: CheckEquals('$ 1,250.000' + ExpRtfTag, ActualString);
        4..6: ; // TODO -cRefactoring: Consider this value as invalid $1,250.0000 has 8 digits -> invalid
      end;

      Align.iDigitsBeforeDec := 6;
      Align.iDigitsAfterDec := 3;
      Align.bAlignMoneyStyle := True;

      ActualString := pv.GetAlignedProblemValueText([toIncludeEqualSign, toThousandSeparator], Align, {IncludeSymbol=}True);
      case CurrencyDecimals of
        2: CheckEquals('$  1,250.00 ', ActualString);
      end;

      ActualString := pv.GetAlignedProblemValueTextRTF([toIncludeEqualSign, toThousandSeparator], Align, STUB_PROBLEMVALUE_RTF_TAGS);
      case CurrencyDecimals of
        2: CheckEquals('$  1,250.00' + ExpRtfTag, ActualString);
      end;
    end;

    // TODO -cUnittest: Tests below are not complete, but they should succeed
    (*
    Align.iDigitsBeforeDec := 6;
    Align.iDigitsAfterDec := 3;
    Align.bAlignMoneyStyle := True;

    ActualString := pv.GetAlignedProblemValueText([toIncludeEqualSign, toThousandSeparator], Align, {IncludeSymbol=}True);
    case CurrencyDecimals of
      0: CheckEquals('$  1,250    ', ActualString);
      1: CheckEquals('$  1,250.0  ', ActualString);
      2: CheckEquals('$  1,250.00 ', ActualString);
      3: CheckEquals('$  1,250.000', ActualString);
      4..6: CheckFalse(pv.IsValid); // Consider this value as invalid $1,250.0000 has 8 digits -> invalid
    end;

    ActualString := pv.GetAlignedProblemValueTextRTF([toIncludeEqualSign, toThousandSeparator], Align, STUB_PROBLEMVALUE_RTF_TAGS);
    case CurrencyDecimals of
      0: CheckEquals('$  1,250' + ExpRtfTag, ActualString);
      1: CheckEquals('$  1,250.0' + ExpRtfTag, ActualString);
      2: CheckEquals('$  1,250.00' + ExpRtfTag, ActualString);
      3: CheckEquals('$  1,250.000' + ExpRtfTag, ActualString);
      4..6:  CheckFalse(pv.IsValid); // Consider this value as invalid $1,250.0000 has 8 digits -> invalid
    end;
    *)
  end;


  CheckTrue(True, 'No exceptions were raised');

  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
end;

procedure TProblemValueClassesTests.GetAlignedProblemValueText_SmokeTest_ExtremeValuesShouldNotRaiseException;
var
  Align: TProblemValueAlign;
begin
  InitProblemValueAlign(Align);

  // no interest in actual values, just no exceptions should be raised

  pv.ParseFromString('101.2345%');
  Assert(pv.IsValid);
  CheckNotEquals('', pv.GetProblemValueText([], {IncludeSymbol}True));
  CheckNotEquals('', pv.GetAlignedProblemValueText([], Align, {IncludeSymbol}True));
  CheckNotEquals('', pv.GetAlignedProblemValueTextRTF([], Align, STUB_PROBLEMVALUE_RTF_TAGS));

  pv.ParseFromString('1012345%');
  Assert(pv.IsValid);
  CheckNotEquals('', pv.GetProblemValueText([], {IncludeSymbol}True));
  CheckNotEquals('', pv.GetAlignedProblemValueText([], Align, {IncludeSymbol}True));
  CheckNotEquals('', pv.GetAlignedProblemValueTextRTF([], Align, STUB_PROBLEMVALUE_RTF_TAGS));

  SetCurrencyDecimals(2);
  pv.ParseFromString('$1234567');
  Assert(not pv.IsValid);

  SetCurrencyDecimals(2);
  pv.ParseFromString('$12345.67');
  Assert(pv.IsValid);
  CheckNotEquals('', pv.GetProblemValueText([], {IncludeSymbol}True));
  CheckNotEquals('', pv.GetAlignedProblemValueText([], Align, {IncludeSymbol}True));
  CheckNotEquals('', pv.GetAlignedProblemValueTextRTF([], Align, STUB_PROBLEMVALUE_RTF_TAGS));

  SetCurrencyDecimals(0);
  pv.ParseFromString('$12345.67');
  Assert(pv.IsValid);
  CheckNotEquals('', pv.GetProblemValueText([], {IncludeSymbol}True));
  CheckNotEquals('', pv.GetAlignedProblemValueText([], Align, {IncludeSymbol}True));
  CheckNotEquals('', pv.GetAlignedProblemValueTextRTF([], Align, STUB_PROBLEMVALUE_RTF_TAGS));

  SetCurrencyDecimals(3);
  pv.ParseFromString('$1234.567');
  Assert(pv.IsValid);
  CheckNotEquals('', pv.GetProblemValueText([], {IncludeSymbol}True));
  CheckNotEquals('', pv.GetAlignedProblemValueText([], Align, {IncludeSymbol}True));
  CheckNotEquals('', pv.GetAlignedProblemValueTextRTF([], Align, STUB_PROBLEMVALUE_RTF_TAGS));

  // TODO -cUnittest: create loop with all valuesiszes, decimals. currency decimals
end;

procedure TProblemValueClassesTests.Test_GetTruncatedValue;
var
  List: TProblemList;
  ps: TProblemScenario;

  procedure _Check(const AScenario: TProblemScenario; const AExpectedTruncValueA, AExpectedTruncValueB: TProblemInteger);
  begin
    CheckEquals(AExpectedTruncValueA, List[Ord(AScenario)].pvValueA.GetTruncatedValue, List[Ord(AScenario)].GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));
    CheckEquals(AExpectedTruncValueB, List[Ord(AScenario)].pvValueB.GetTruncatedValue, List[Ord(AScenario)].GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));
  end;

begin
  List := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    for ps := Low(TProblemScenario) to High(TProblemScenario) do
    begin
      case ps of
        psSimpleAdd              { 1+2                             }: _Check(ps, 1, 2);
        psSimpleSubtract         { 2-1                             }: _Check(ps, 2, 1);
        psSimpleMultiply         { 2x3                             }: _Check(ps, 2, 3);
        psSimpleDivide           { 4:2                             }: _Check(ps, 4, 2);
        psLargestValue           { 9999998-1                       }: _Check(ps, 9999998, 1);
        psDecimals               { 1.2+3.4                         }: _Check(ps, 1, 3);
        psDecimalsSmallest       { 1.000002+3.000004               }: _Check(ps, 1, 3);
        psDecimalAnswer          { 3:1000                          }: _Check(ps, 3, 1000);
        psPercentage             { 45%x100                         }: _Check(ps, 45, 100);
        psMoney                  { $1.20+$3.40                     }: _Check(ps, 1, 3);
        psMoneyPercentage        { 25%x$5.00                       }: _Check(ps, 25, 5);
        psEqualSimpleFraction    { 1 1|5+2 1|5                     }: _Check(ps, 1, 2);
        psUnsimplifiedFraction   { 1 2|8+2 2|8                     }: _Check(ps, 1, 2);
        psUnequalSimpleFraction  { 1 1|2+1 1|3                     }: _Check(ps, 1, 1);
        psFractionLargeDen       { 1 3|500+2 999|1000              }: _Check(ps, 1, 2);
        psFractionLargeNum       { 1 9999998|1000 + 2 9999999|1000 }: _Check(ps, 1, 2);
        psFractionNoValues       { 1|4+1|3                         }: _Check(ps, 0, 0);
        psDivisionFractionAnswer { 1:3                             }: _Check(ps, 1, 3);
        psFractionDecimalsMix    { 1.25+2 1|2                      }: _Check(ps, 1, 2);
        psFractionMoneyMix       { 1|4x$4.00                       }: _Check(ps, 0, 4);
        psFractionPercentageMix  { 25%x1|2                         }: _Check(ps, 25, 0);
      else
        Assert(False);
      end;
    end;
  finally
     FreeAndNil(List);
  end;

  pv.ParseFromString('100000.1');
  CheckEquals(100000, pv.GetTruncatedValue);

  pv.ParseFromString('1.000001');
  CheckEquals(1, pv.GetTruncatedValue);

  pv.Clear;
  // 1.000000
  pv.iValue := 1000000;
  pv.iDecimals := 6;
  Assert(pv.iDecimals = 6);
  CheckEquals(1, pv.GetTruncatedValue);

  pv.ParseFromString('25.25%');
  CheckEquals(25, pv.GetTruncatedValue);
  
  pv.ParseFromString('1250%');
  CheckEquals(1250, pv.GetTruncatedValue);

  if INCLUDE_UNITS then
    Assert(False, 'This test does not test unit values');
end;

procedure TProblemValueClassesTests.ValuesAreEqualBitwise_SmokeTest;
var
  List1: TProblemList;
  List2: TProblemList;
  ps: TProblemScenario;

begin
  List1 := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  List2 := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    for ps := Low(TProblemScenario) to High(TProblemScenario) do
    begin
      CheckTrue(List1[Ord(ps)].pvValueA.ValuesAreEqualBitwise(List2[Ord(ps)].pvValueA));
      CheckTrue(List1[Ord(ps)].pvValueB.ValuesAreEqualBitwise(List2[Ord(ps)].pvValueB));

      if ps > psSimpleDivide then
      begin
        CheckFalse(List1[Ord(ps)].pvValueA.ValuesAreEqualBitwise(List2[Ord(psSimpleDivide)].pvValueA));
        CheckFalse(List1[Ord(ps)].pvValueB.ValuesAreEqualBitwise(List2[Ord(psSimpleDivide)].pvValueB));

        CheckFalse(List1[Ord(psSimpleDivide)].pvValueA.ValuesAreEqualBitwise(List2[Ord(ps)].pvValueA));
        CheckFalse(List1[Ord(psSimpleDivide)].pvValueB.ValuesAreEqualBitwise(List2[Ord(ps)].pvValueB));
      end;
    end;

    // Test trailing zeros
    pv1.Clear;
    pv2.Clear;
    pv1.iValue := 10;
    pv1.iDecimals := 1;
    pv2.iValue := 1;
    pv2.iDecimals := 0;

    CheckTrue(pv1.ValuesAreEqualBitwise(pv2));
    CheckTrue(pv2.ValuesAreEqualBitwise(pv1));

    pv1.iValue := 100;
    pv1.iDecimals := 2;
    CheckTrue(pv1.ValuesAreEqualBitwise(pv2));
    CheckTrue(pv2.ValuesAreEqualBitwise(pv1));

    pv1.iValue := 1000000;
    pv1.iDecimals := 6;
    CheckTrue(pv1.ValuesAreEqualBitwise(pv2));
    CheckTrue(pv2.ValuesAreEqualBitwise(pv1));

    // Fraction: should check for value
    pv1.Clear;
    pv2.Clear;
    pv1.CopyValues(List1[Ord(psUnequalSimpleFraction)].pvValueA);
    pv2.CopyValues(pv1);
    pv2.iValue := 999;
    Assert(pv1.iValue <> pv2.iValue);

    CheckFalse(pv1.ValuesAreEqualBitwise(pv2), 'Fraction: should check for value');

  finally
    FreeAndNil(List1);
    FreeAndNil(List2);
  end;

end;

procedure TProblemValueClassesTests.HasTrailingZeros_SmokeTest;
var
  ps: TProblemScenario;
begin
  pv.Clear;
  pv.ParseFromString('1');
  CheckFalse(pv.HasTrailingZeros);
  pv.ParseFromString('10');
  CheckFalse(pv.HasTrailingZeros);
  pv.Clear;
  pv.iValue := 10;
  pv.iDecimals := 1;
  CheckTrue(pv.HasTrailingZeros);
  pv.Clear;
  pv.iValue := 100;
  pv.iDecimals := 2;
  CheckTrue(pv.HasTrailingZeros);

  pv.Clear;
  pv.eStyle := vsPercentage;
  pv.iValue := 100;
  pv.iDecimals := 2;
  // 100%
  CheckTrue(pv.HasTrailingZeros);
  pv.iValue := 1;
  pv.iDecimals := 0;
  // 100%
  CheckFalse(pv.HasTrailingZeros);
  pv.eStyle := vsPercentage;
  pv.iValue := 1000;
  pv.iDecimals := 3;
  // 100%
  CheckTrue(pv.HasTrailingZeros);

  pv.Clear;
  SetCurrencyDecimals(2);
  pv.eStyle := vsMoney;
  pv.iValue := 100;
  pv.iDecimals := 2;
  // $1.00
  CheckTrue(pv.HasTrailingZeros);
  pv.iValue := 1;
  pv.iDecimals := 0;
  // $1
  CheckFalse(pv.HasTrailingZeros);
  pv.eStyle := vsPercentage;
  pv.iValue := 1000;
  pv.iDecimals := 3;
  // $1.000
  CheckTrue(pv.HasTrailingZeros);

  for ps := Low(TProblemScenario) to High(TProblemScenario) do
  begin
    pv.ParseFromString(PROBLEM_SCENARIO_CORRECTANSWERS[ps]);
    if ps in [psMoney, psFractionMoneyMix] then
      CheckTrue(pv.HasTrailingZeros)
    else
      CheckFalse(pv.HasTrailingZeros);
  end;

  if INCLUDE_UNITS then
    Assert(False, 'not implemented or tested for units');

  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
end;

{ TProblemValueClassesTestsForUnits }

procedure TProblemValueClassesTestsForUnits.IsValid_ShouldReturnFalse_ForUnitsWithoutUnitStyleDefined;
begin
  pv.ClearAndAssign(2, 1);
  pv.eStyle := vsUnit;
  Assert(pv.eUnitStyle = usNone);

  // should be False, because unitsyle is not defined
  CheckFalse(pv.IsValid);
end;

procedure TProblemValueClassesTestsForUnits.UnitStyleSizeValid_ShouldReturnCorrectResult_ForAllSizeStyleCombinations;
var
  Style: TPvUnitStyle;
  UnitSize: TPvUnitRange;
begin
  for Style := Low(TPvUnitStyle) to High(TPvUnitStyle) do
    for UnitSize := Low(TPvUnitRange) to High(TPvUnitRange) do
    begin
      case Style of
        usNone:
          CheckFalse(TProblemValue.UnitStyleSizeValid(Style, UnitSize));
        usLength:
          CheckEquals(VALID_DISTANCE_UNITS[UnitSize], TProblemValue.UnitStyleSizeValid(Style, UnitSize));
        usWeight:
          CheckEquals(VALID_WEIGHT_UNITS[UnitSize], TProblemValue.UnitStyleSizeValid(Style, UnitSize));
        usVolume:
          CheckEquals(VALID_VOLUME_UNITS[UnitSize], TProblemValue.UnitStyleSizeValid(Style, UnitSize));
      else
        Assert(False);
      end;
   end;
end;


procedure TProblemValueClassesTestsForUnits.ClearAndAssignUnit_ShouldUse_AssignedUnitStyleAndSize;
var
  pv: TProblemValue;
  Style: TPvUnitStyle;
  UnitSize: TPvUnitRange;
begin
  pv := TProblemValue.Create;
  try
    // will set style -> vsUnit
    for Style := usLength to usVolume do
    begin
      pv.Clear;
      CheckFalse(pv.eStyle = vsUnit);
      pv.ClearAndAssignUnit(Style, 1, 0, 0);
      CheckTrue(pv.eStyle = vsUnit);
    end;

    for Style := usLength to usVolume do
      for UnitSize := Low(TPvUnitRange) to High(TPvUnitRange) do
      begin
        pv.Clear;

        if pv.UnitStyleSizeValid(Style, UnitSize) then
        begin
          pv.ClearAndAssignUnit(Style, 4, 2, UnitSize);

          CheckEquals(UnitSize, pv.iUnitSize);
          CheckEquals(4, pv.iValue);
          CheckEquals(2, pv.iDecimals);
        end;
      end;

  finally
    FreeAndNil(pv);
  end;
end;

procedure TProblemValueClassesTestsForUnits.ClearAndAssignUnit_ShouldNotAccept_InvalidValueSizeCombination;
var
  pv: TProblemValue;
begin
  pv := TProblemValue.Create;
  try
    // normal
    Assert(VALID_DISTANCE_UNITS[0]);
    ExpectedException := nil;
    // 0.000002m is valid
    pv.ClearAndAssignUnit(usLength, 2, 6, {AUnitSize}0);

    // prerequisite
    Assert(VALID_DISTANCE_UNITS[3]);

    // test
    ExpectedException := EAssertionFailed;

    // expected to fail: 0.000002m cannot be represented as 0.000000002km
    pv.ClearAndAssignUnit(usLength, 2, 6, {AUnitSize}3);
  finally
    FreeAndNil(pv);
  end;
end;

procedure TProblemValueClassesTestsForUnits.ClearAndAssignUnit_ShouldNotAccept_InvalidSizeForStyle;
var
  pv: TProblemValue;
begin
  pv := TProblemValue.Create;
  try
    Assert(VALID_DISTANCE_UNITS[-1]);
    ExpectedException := nil;
    // trying to set 0.2dm will succeed
    pv.ClearAndAssignUnit(usLength, 2, 1, {AUnitSize}-1);

    Assert(not VALID_WEIGHT_UNITS[-1]);

    ExpectedException := EAssertionFailed;

    // trying to set 0.2dg should fail (decigrams are not supported)
    pv.ClearAndAssignUnit(usWeight, 2, 1, {AUnitSize}-1);
  finally
    FreeAndNil(pv);
  end;
end;

procedure TProblemValueClassesTestsForUnits.ClearAndAssignUnit_ShouldNotAccept_UnitStyleNone;
var
  pv: TProblemValue;
begin
  pv := TProblemValue.Create;
  try
    ExpectedException := EAssertionFailed;

    // trying to set usNone -> not good
    pv.ClearAndAssignUnit(usNone, 1, 0, {AUnitSize}0);
  finally
    FreeAndNil(pv);
  end;
end;

procedure TProblemValueClassesTestsForUnits.ConvertUnitToDecimalTextValue;
begin
  // 4m -> 4
  pv1.ClearAndAssignUnit(usLength, 4, 0, 0);

  pv1.ConvertUnitToDecimalTextValue;
  CheckTrue(pv1.eStyle = vsNormal);
  CheckEquals(4, pv1.iValue);
  CheckEquals(0, pv1.iDecimals);

  // 4mg -> 4000 (4.0 gram == 4000 mg)
  pv1.ClearAndAssignUnit(usWeight, 4, 0, -3);

  pv1.ConvertUnitToDecimalTextValue;
  CheckTrue(pv1.eStyle = vsNormal);
  CheckEquals(4000, pv1.iValue);
  CheckEquals(0, pv1.iDecimals);

  // 0.004g -> 4 (0.004 gram == 4 mg)
  pv1.ClearAndAssignUnit(usWeight, 4, 3, -3);

  pv1.ConvertUnitToDecimalTextValue;
  CheckTrue(pv1.eStyle = vsNormal);
  CheckEquals(4, pv1.iValue);
  CheckEquals(0, pv1.iDecimals);

  // 4000kg -> 4000000g (4000 kilogram == 4000000 g)
  pv1.ClearAndAssignUnit(usWeight, 4000000, 0, 3);

  pv1.ConvertUnitToDecimalTextValue;
  CheckTrue(pv1.eStyle = vsNormal);
  CheckEquals(4000, pv1.iValue);
  CheckEquals(0, pv1.iDecimals);

  // also check for volume
  // 0.004l -> 4 (0.004 liter == 4 ml)
  pv1.ClearAndAssignUnit(usVolume, 4, 3, -3);

  pv1.ConvertUnitToDecimalTextValue;
  CheckTrue(pv1.eStyle = vsNormal);
  CheckEquals(4, pv1.iValue);
  CheckEquals(0, pv1.iDecimals);

  pv1.ClearAndAssign(2, 3);
  ExpectedException := nil;
  // if pv1 is not a unit, nothing happens
  pv1.ConvertUnitToDecimalTextValue;
  CheckTrue(pv1.eStyle = vsNormal);
  CheckEquals(2, pv1.iValue);
  CheckEquals(3, pv1.iDecimals);
end;

procedure TProblemValueClassesTestsForUnits.ConvertUnitToDecimalValue;
begin
  // 1mm
  pv1.ClearAndAssignUnit(usLength, 1, 3, -3);

  // convert 1mm -> 0.001
  pv1.ConvertUnitToDecimalValue;
  CheckTrue(pv1.eStyle = vsNormal);
  CheckEquals(1, pv1.iValue);
  CheckEquals(3, pv1.iDecimals);

  // 4000kg -> 4000000g (4000 kilogram == 4000000 g)
  pv1.ClearAndAssignUnit(usWeight, 4000000, 0, 3);

  pv1.ConvertUnitToDecimalValue;
  CheckTrue(pv1.eStyle = vsNormal);
  CheckEquals(4000000, pv1.iValue);
  CheckEquals(0, pv1.iDecimals);

  // also check for volume
  // 0.004l -> 4 (0.004 liter == 4 ml)
  pv1.ClearAndAssignUnit(usVolume, 4, 3, -3);

  pv1.ConvertUnitToDecimalValue;
  CheckTrue(pv1.eStyle = vsNormal);
  CheckEquals(4, pv1.iValue);
  CheckEquals(3, pv1.iDecimals);

  pv1.ClearAndAssign(2, 3);
  ExpectedException := nil;
  // if pv1 is not a unit, nothing happens
  pv1.ConvertUnitToDecimalValue;
  CheckTrue(pv1.eStyle = vsNormal);
  CheckEquals(2, pv1.iValue);
  CheckEquals(3, pv1.iDecimals);
end;

procedure TProblemValueClassesTestsForUnits.Test_UnitStyleSizeValid;
begin
  Assert(False, 'test not implemented');
end;

procedure TProblemValueClassesTestsForUnits.Test_GetUnitStyleSizeEnabled;
begin
  Assert(False, 'test not implemented');
end;

procedure TProblemValueClassesTestsForUnits.PropertyDisplayUnitValue_ShouldReturn_CorrectDisplayValue;
begin
  Assert(False, 'test not implemented');

  // calls CalculateUnitDisplayValues, try to test with low + high extreme values
end;

procedure TProblemValueClassesTestsForUnits.PropertyDisplayUnitDecimals_ShouldReturn_CorrectDisplayValue;
begin
  Assert(False, 'test not implemented');

  // calls CalculateUnitDisplayValues, try to test with low + high extreme values
end;

{ TProblemValueClassesTestsForThousandSeparator }

function TProblemValueClassesTestsForThousandSeparator.GetStripThousandSeparatorNoChange(
  const AInputValue: string): Boolean;
var
  ProcessingValue: string;
begin
  ProcessingValue := AInputValue;
  Result := TProblemValue.StripThousandSeparator(ProcessingValue);

  if Result then
    // value should remain unchanged
    Result := SameText(ProcessingValue, AInputValue);
end;

function TProblemValueClassesTestsForThousandSeparator.GetStripThousandSeparatorValid(
  const AInputValue, AExpectedOutputValue: string): Boolean;
var
  ProcessingValue: string;
begin
  ProcessingValue := AInputValue;
  Result := TProblemValue.StripThousandSeparator(ProcessingValue);

  if Result then
    Result := SameText(ProcessingValue, AExpectedOutputValue);
end;

function TProblemValueClassesTestsForThousandSeparator.CheckStripThousandSeparatorNoChange(
  const AInputValue: string): Boolean;
begin
  Result := GetStripThousandSeparatorNoChange(AInputValue);
  CheckTrue(Result, Format('Should be valid and unchanged: %s', [AInputValue]));
end;

function TProblemValueClassesTestsForThousandSeparator.CheckStripThousandSeparatorValid(
  const AInputValue, AExpectedOutputValue: string): Boolean;
var
  ProcessingValue: string;
begin
  ProcessingValue := AInputValue;
  Result := TProblemValue.StripThousandSeparator(ProcessingValue);

  if Result then
    Result := SameText(ProcessingValue, AExpectedOutputValue);

  CheckTrue(Result, Format('Expected: %s actual: %s', [AExpectedOutputValue, ProcessingValue]));

  // Extra test: add spaces: "1 2|3" -> " 1 2 | 3 "
  ProcessingValue := ' ' + StringReplace(AInputValue, FRACTION_SEPARATOR, ' ' + FRACTION_SEPARATOR + ' ', []) + ' ';

  Result := TProblemValue.StripThousandSeparator(ProcessingValue);

  if Result then
    Result := SameText(ProcessingValue, ' ' + AExpectedOutputValue + ' ');

  CheckTrue(Result, Format('Expected: %s actual: %s', [' ' + AExpectedOutputValue + ' ', ProcessingValue]));
end;

procedure TProblemValueClassesTestsForThousandSeparator.FormatFloat_IndianStyle_Dummy;
begin
  Assert(ThousandSeparator = ' ');
  SetThousandSeparator('.');
  CheckEquals('10 00 000', FormatFloat('## ## ## ## ###', 1000000));
end;

procedure TProblemValueClassesTestsForThousandSeparator.InternalValidate_CheckStripThousandSeparatorValid;
begin
  Assert(DecimalSeparator = '.');
  Assert(ThousandSeparator = ' ');
  // ok-case should succeed
  CheckTrue(GetStripThousandSeparatorValid('123 456.7', '123456.7'));
  CheckTrue(GetStripThousandSeparatorValid('1 234 1|1 000', '1234 1|1000'));
  // always accept India-style:
  CheckTrue(GetStripThousandSeparatorValid('12 34 567', '1234567'));
  CheckTrue(GetStripThousandSeparatorValid('10 10 234 1|1 000', '1010234 1|1000'));

  // fail: string should be converted, should be non-equal
  CheckFalse(GetStripThousandSeparatorValid('123 456.78', '123 456.78'));
  // fail, and: bad inputvalue should be returned unchanged
  CheckFalse(GetStripThousandSeparatorValid('1 2.3 45 6.7 8', '1 2.3 45 6.7 8'));
end;

procedure TProblemValueClassesTestsForThousandSeparator.InternalValidate_CheckStripThousandSeparatorNoChange;
begin
  Assert(DecimalSeparator = '.');
  Assert(ThousandSeparator = ' ');

  CheckTrue(GetStripThousandSeparatorNoChange('1,234,567'));
  CheckTrue(GetStripThousandSeparatorNoChange('1,234,56'));
  CheckTrue(GetStripThousandSeparatorNoChange('1,234,56 1|1,00'));
end;

procedure TProblemValueClassesTestsForThousandSeparator.StripThousandSeparator_CommaDot;
begin
  SetThousandSeparator(',');
  SetDecimalSeparator('.');

  // valid
  CheckTrue(CheckStripThousandSeparatorValid('123456.78', '123456.78'));
  CheckTrue(CheckStripThousandSeparatorValid('123,456.78', '123456.78'));
  CheckTrue(CheckStripThousandSeparatorValid('1,234,567', '1234567'));
  CheckTrue(CheckStripThousandSeparatorValid('1 123|1000', '1 123|1000'));
  CheckTrue(CheckStripThousandSeparatorValid('1 123|1,000', '1 123|1000'));
  CheckTrue(CheckStripThousandSeparatorValid('1 1,234|1,000', '1 1234|1000'));

  // invalid value, but contains no thousand sep -> do nothing
  CheckTrue(CheckStripThousandSeparatorNoChange('1.234.567'));
  CheckTrue(CheckStripThousandSeparatorNoChange('1.2 123|1000'));

  // invalid, but accept misplaced separator anyway
  CheckTrue(CheckStripThousandSeparatorValid('123.456,7', '123.4567'));
  CheckTrue(CheckStripThousandSeparatorValid('12345,67', '1234567'));
  CheckTrue(CheckStripThousandSeparatorValid('12,345,67', '1234567'));
  CheckTrue(CheckStripThousandSeparatorValid('1,2345', '12345'));
  CheckTrue(CheckStripThousandSeparatorValid('1,2 123|1000', '12 123|1000'));
  CheckTrue(CheckStripThousandSeparatorValid('12 1,2,3|1,0,00', '12 123|1000'));

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

procedure TProblemValueClassesTestsForThousandSeparator.StripThousandSeparator_DotComma;
begin
  SetThousandSeparator('.');
  SetDecimalSeparator(',');

  // valid
  CheckTrue(CheckStripThousandSeparatorValid('123456,78', '123456,78'));
  CheckTrue(CheckStripThousandSeparatorValid('123.456,78', '123456,78'));
  CheckTrue(CheckStripThousandSeparatorValid('1.234.567', '1234567'));
  CheckTrue(CheckStripThousandSeparatorValid('1 123|1000', '1 123|1000'));
  CheckTrue(CheckStripThousandSeparatorValid('1 123|1.000', '1 123|1000'));

  // invalid value, but contains no thousand sep -> do nothing
  CheckTrue(CheckStripThousandSeparatorNoChange('1,234,567'));
  CheckTrue(CheckStripThousandSeparatorNoChange('1,2 123|1000'));

  // invalid
  CheckTrue(CheckStripThousandSeparatorValid('123456.78', '12345678'));
  CheckTrue(CheckStripThousandSeparatorValid('123,456.78', '123,45678'));
  CheckTrue(CheckStripThousandSeparatorValid('12.345.67', '1234567'));
  CheckTrue(CheckStripThousandSeparatorValid('1.2345', '12345'));
  CheckTrue(CheckStripThousandSeparatorValid('1.2 123|1000', '12 123|1000'));

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

procedure TProblemValueClassesTestsForThousandSeparator.StripThousandSeparator_SpaceComma;
begin
  SetThousandSeparator(' ');
  SetDecimalSeparator(',');

  // valid
  CheckTrue(CheckStripThousandSeparatorValid('123456,78', '123456,78'));
  CheckTrue(CheckStripThousandSeparatorValid('123 456,78', '123456,78'));
  CheckTrue(CheckStripThousandSeparatorValid('1 234 567', '1234567'));
  CheckTrue(CheckStripThousandSeparatorValid('1 123|1000', '1 123|1000'));
  CheckTrue(CheckStripThousandSeparatorValid('1 123|1 000', '1 123|1000'));

  // invalid value, but contains no thousand sep -> do nothing
  CheckTrue(CheckStripThousandSeparatorNoChange('1,234,567'));
  CheckTrue(CheckStripThousandSeparatorNoChange('1,2 123|1000'));

  // invalid value, but contains no thousand sep -> do nothing
  CheckTrue(CheckStripThousandSeparatorValid('123456 78', '12345678'));
  CheckTrue(CheckStripThousandSeparatorValid('123.456 78', '123.45678'));
  CheckTrue(CheckStripThousandSeparatorValid('12 345 67', '1234567'));
  CheckTrue(CheckStripThousandSeparatorValid('1 2345', '12345'));

  // ambiguous values: 1 2 123|1000 can be either 12 123|1000 or 1 2123|1000
  CheckTrue(CheckStripThousandSeparatorValid('1 2 123|1000', '12 123|1000'));
  CheckTrue(CheckStripThousandSeparatorValid('1 2 123|1 000', '12 123|1000'));
  CheckTrue(CheckStripThousandSeparatorValid('1 234 5 678|1 000', '12345 678|1000'));

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

procedure TProblemValueClassesTestsForThousandSeparator.StripThousandSeparator_SpaceDot;
begin
  SetThousandSeparator(' ');
  SetDecimalSeparator('.');

  // valid
  CheckTrue(CheckStripThousandSeparatorValid('123456.78', '123456.78'));
  CheckTrue(CheckStripThousandSeparatorValid('123 456.78', '123456.78'));
  CheckTrue(CheckStripThousandSeparatorValid('1 234 567', '1234567'));
  CheckTrue(CheckStripThousandSeparatorValid('1 123|1000', '1 123|1000'));
  CheckTrue(CheckStripThousandSeparatorValid('1 123|1 000', '1 123|1000'));

  // invalid value, but contains no thousand sep -> do nothing
  CheckTrue(CheckStripThousandSeparatorNoChange('1.234.567'));
  CheckTrue(CheckStripThousandSeparatorNoChange('1.2 123|1000'));

  // invalid thousans sep, but accept anyway
  CheckTrue(CheckStripThousandSeparatorValid('123456 78', '12345678'));
  CheckTrue(CheckStripThousandSeparatorValid('123.456 78', '123.45678'));
  CheckTrue(CheckStripThousandSeparatorValid('12 345 67', '1234567'));
  CheckTrue(CheckStripThousandSeparatorValid('1 2345', '12345'));
  CheckTrue(CheckStripThousandSeparatorValid('1 2 123|1000', '12 123|1000'));
  CheckTrue(CheckStripThousandSeparatorValid('1 2 1 23|1 000', '121 23|1000'));

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

procedure TProblemValueClassesTestsForThousandSeparator.StripThousandSeparator_SpecialCases;
begin
  SetThousandSeparator(' ');
  SetDecimalSeparator('.');

  // large values, valid for stripping (but not in RekenTest)
  CheckTrue(CheckStripThousandSeparatorValid('1 234 567 890', '1234567890'));
  // text after
  CheckTrue(CheckStripThousandSeparatorValid('1 234 567 abc', '1234567 abc'));
  // text before and after
  CheckTrue(CheckStripThousandSeparatorValid('abc 1 234 567 def', 'abc 1234567 def'));
  // money
  CheckTrue(CheckStripThousandSeparatorValid('$ 1 000.00', '$ 1000.00'));
  CheckTrue(CheckStripThousandSeparatorValid('1 000.00 EUR', '1000.00 EUR'));

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

procedure TProblemValueClassesTestsForThousandSeparator.StripThousandSeparator_ExtraSpaces;
var
  TestValue: string;
begin
  SetThousandSeparator(' ');
  SetDecimalSeparator('.');

  TestValue := '1  2  |  3';
  CheckTrue(TProblemValue.StripThousandSeparator(TestValue));
  CheckEquals('1 2|3', TestValue);

  // spaces before and after should not be changed/removed
  TestValue := ' 1,234,56  1 | 1,00';
  CheckTrue(TProblemValue.StripThousandSeparator(TestValue));
  CheckEquals(' 1,234,56 1|1,00', TestValue);

  // even more spaces
  TestValue := '  1,234,56    1    |   1,00  ';
  CheckTrue(TProblemValue.StripThousandSeparator(TestValue));
  CheckEquals('  1,234,56 1|1,00  ', TestValue);

  // string with only spaces
  TestValue := '   a   ';
  CheckTrue(TProblemValue.StripThousandSeparator(TestValue));
  CheckEquals('   a   ', TestValue);

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

procedure TProblemValueClassesTestsForThousandSeparator.ParseFromString_ExistingCodeV430AndEarlier_WithoutThousandSep_ShouldKeepWorking;
begin
  // 1234.567 1234,567
  // 12 345|678

  SetThousandSeparator(',');
  SetDecimalSeparator('.');
  CheckTrue(pv.TestParseFromString('234.567', vsNormal, 234567, 3, 0, 1, 0, usNone));
  CheckTrue(pv.TestParseFromString('12 345|678', vsFraction, 12, 0, 345, 678, 0, usNone));
  CheckTrue(pv.TestParseFromString('12345|678', vsFraction, 0, 0, 12345, 678, 0, usNone));

  SetThousandSeparator('.');
  SetDecimalSeparator(',');
  CheckTrue(pv.TestParseFromString('234,567', vsNormal, 234567, 3, 0, 1, 0, usNone));

  SetThousandSeparator(' ');
  SetDecimalSeparator('.');
  CheckTrue(pv.TestParseFromString('12 345|678', vsFraction, 12, 0, 345, 678, 0, usNone));
  CheckTrue(pv.TestParseFromString('12345|678', vsFraction, 0, 0, 12345, 678, 0, usNone));
  CheckTrue(pv.TestParseFromString('12 345|1000', vsFraction, 12, 0, 345, 1000, 0, usNone));
  CheckTrue(pv.TestParseFromString('12 3456|1000', vsFraction, 12, 0, 3456, 1000, 0, usNone));

  // with text before
  CheckTrue(pv.TestParseFromString('abc123', vsNormal, 123, 0, 0, 1, 0, usNone));
  CheckTrue(pv.TestParseFromString('abc 123', vsNormal, 123, 0, 0, 1, 0, usNone));
  CheckTrue(pv.TestParseFromString('abc 123 ', vsNormal, 123, 0, 0, 1, 0, usNone));

  CheckTrue(pv.TestParseFromString('abc123def', vsNormal, 123, 0, 0, 1, 0, usNone));
  CheckTrue(pv.TestParseFromString('abc 123def', vsNormal, 123, 0, 0, 1, 0, usNone));
  CheckTrue(pv.TestParseFromString('abc 123 def', vsNormal, 123, 0, 0, 1, 0, usNone));
  CheckTrue(pv.TestParseFromString(' abc 123 def ', vsNormal, 123, 0, 0, 1, 0, usNone));
  CheckFalse(pv.TestParseFromString(' abc 123 def ignore 456', vsNormal, 123, 0, 0, 1, 0, usNone));
  
  CheckTrue(pv.TestParseFromString('abc12 345|1000def', vsFraction, 12, 0, 345, 1000, 0, usNone));
  CheckTrue(pv.TestParseFromString('abc 12 345|1000 def', vsFraction, 12, 0, 345, 1000, 0, usNone));
  CheckTrue(pv.TestParseFromString('abc 12 345 | 1000 def', vsFraction, 12, 0, 345, 1000, 0, usNone));

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

procedure TProblemValueClassesTestsForThousandSeparator.ParseFromString_SimpleValue;
begin
  // pre-condition
  Assert(pv.TestParseFromString('1234567', vsNormal, 1234567, 0, 0, 1, 0, usNone));

  pv.Clear;
  SetThousandSeparator(' ');
  CheckTrue(pv.TestParseFromString('1 234 567', vsNormal, 1234567, 0, 0, 1, 0, usNone));
  CheckEquals(1234567, pv.iValue);

  pv.Clear;
  SetThousandSeparator(',');
  SetDecimalSeparator('.');
  CheckTrue(pv.TestParseFromString('1,234,567', vsNormal, 1234567, 0, 0, 1, 0, usNone));
  CheckEquals(1234567, pv.iValue);

  pv.Clear;
  SetThousandSeparator('.');
  SetDecimalSeparator(',');
  CheckTrue(pv.TestParseFromString('1.234.567', vsNormal, 1234567, 0, 0, 1, 0, usNone));
  CheckEquals(1234567, pv.iValue);

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

procedure TProblemValueClassesTestsForThousandSeparator.ParseFromString_SimpleValue_BadFormatsShouldFail;
begin
  // pre-condition
  SetThousandSeparator(',');
  Assert(pv.TestParseFromString('1,234,567', vsNormal, 1234567, 0, 0, 1, 0, usNone));

  pv.Clear;
  SetThousandSeparator(' ');
  CheckTrue(pv.ParseFromString('12 34 567'));
  CheckTrue(pv.ParseFromString('123 456 7'));
  CheckTrue(pv.ParseFromString('1 234 56'));
  CheckTrue(pv.ParseFromString('1234 567')); 
  CheckTrue(pv.ParseFromString('123 4567'));
  CheckTrue(pv.ParseFromString('1 2345'));

  SetThousandSeparator(',');
  SetDecimalSeparator('.');
  CheckTrue(pv.ParseFromString('12,34,567'));
  CheckTrue(pv.ParseFromString('123,456,7'));
  CheckTrue(pv.ParseFromString('1,234,56'));
  CheckTrue(pv.ParseFromString('1234,567')); // incomplete rather than invalid -> ok
  CheckTrue(pv.ParseFromString('123,4567'));
  CheckTrue(pv.ParseFromString('1,2345')); // value 12345
  CheckTrue(pv.ParseFromString('1.2345')); // value 1.2345
  CheckTrue(pv.ParseFromString('1,23.45')); // value 123.45
  CheckTrue(pv.ParseFromString('1.23,45')); // value 1.2345
  CheckFalse(pv.ParseFromString('1.23.45')); // invalid

  SetThousandSeparator('.');
  SetDecimalSeparator(',');
  CheckTrue(pv.ParseFromString('12.34.567'));
  CheckTrue(pv.ParseFromString('123.456.7'));
  CheckTrue(pv.ParseFromString('1.234.56'));
  CheckTrue(pv.ParseFromString('1234.567'));
  CheckTrue(pv.ParseFromString('123.4567'));
  CheckTrue(pv.ParseFromString('1.2345')); // value 12345
  CheckTrue(pv.ParseFromString('1,2345')); // value 1.2345
  CheckTrue(pv.ParseFromString('1,23.45')); // value 1.2345
  CheckTrue(pv.ParseFromString('1.23,45')); // value 123.45
  CheckFalse(pv.ParseFromString('1,23,45')); // invalid

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

procedure TProblemValueClassesTestsForThousandSeparator.ParseFromString_DecimalValue;
begin
  // pre-condition
  SetDecimalSeparator('.');
  SetThousandSeparator(',');
  Assert(pv.TestParseFromString('1,234.567', vsNormal, 1234567, 3, 0, 1, 0, usNone));

  pv.Clear;
  SetThousandSeparator(' ');
  CheckTrue(pv.ParseFromString('12 34.567'));
  CheckTrue(pv.ParseFromString('123 45.6 7'));
  CheckTrue(pv.ParseFromString('1 23.456'));
  CheckTrue(pv.ParseFromString('1234 5.67'));
  CheckTrue(pv.ParseFromString('123 45.67'));
  CheckTrue(pv.TestParseFromString('1 234.5', vsNormal, 12345, 1, 0, 1, 0, usNone));
  CheckTrue(pv.ParseFromString('12 345.67'));
  CheckTrue(pv.ParseFromString('1 2345,67')); // value 12345.67
  CheckTrue(pv.ParseFromString('1.234567'));
  CheckTrue(pv.TestParseFromString('1.234 567', vsNormal, 1234567, 6, 0, 1, 0, usNone));
  CheckTrue(pv.TestParseFromString('1.234 5', vsNormal, 12345, 4, 0, 1, 0, usNone));

  SetThousandSeparator(',');
  SetDecimalSeparator('.');
  CheckTrue(pv.ParseFromString('12,34,56.7'));
  CheckTrue(pv.ParseFromString('123,456.7'));
  CheckTrue(pv.TestParseFromString('1,234.56', vsNormal, 123456, 2, 0, 1, 0, usNone));
  CheckTrue(pv.ParseFromString('1234.567'));
  CheckTrue(pv.ParseFromString('1,234.567'));
  CheckTrue(pv.ParseFromString('12,3456.7'));
  CheckTrue(pv.ParseFromString('1,2345.67')); // value 12345.67
  CheckTrue(pv.ParseFromString('1.2345')); // value 1.2345
  CheckTrue(pv.ParseFromString('1.234567')); // value 1.234567

  SetThousandSeparator('.');
  SetDecimalSeparator(',');
  CheckTrue(pv.ParseFromString('12.34,567'));
  CheckTrue(pv.ParseFromString('123456,7'));
  CheckTrue(pv.TestParseFromString('123.456,7', vsNormal, 1234567, 1, 0, 1, 0, usNone));
  CheckTrue(pv.ParseFromString('1.234,56'));
  CheckTrue(pv.ParseFromString('1234,567'));
  CheckTrue(pv.ParseFromString('1.2345,67')); // value 12345.67
  CheckTrue(pv.ParseFromString('1,234567')); // value 1.234567

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

procedure TProblemValueClassesTestsForThousandSeparator.ParseFromString_Money;
const
  CURRENCY_FORMATTING: array[0..3] of integer = (
    CURRENCYSYMBOL_BEFORE_NOSPACE,
    CURRENCYSYMBOL_BEHIND_NOSPACE,
    CURRENCYSYMBOL_BEFORE_SPACE,
    CURRENCYSYMBOL_BEHIND_SPACE
    );

  CURRENCY_TEST_SYMBOLS: array[0..2] of string = (
    '$',
    'US$',
    'EUR'
  );

var
  ThisCurSymbol: Integer;
  ThisCurFormat: Integer;
  TestValue: string;
begin
  for ThisCurSymbol := Low(CURRENCY_TEST_SYMBOLS) to High(CURRENCY_TEST_SYMBOLS) do
    for ThisCurFormat := Low(CURRENCY_FORMATTING) to High(CURRENCY_FORMATTING) do
    begin
      SetCurrencyString(CURRENCY_TEST_SYMBOLS[ThisCurSymbol]);
      SetCurrencyFormat(CURRENCY_FORMATTING[ThisCurFormat]);

      SetThousandSeparator(' ');
      SetDecimalSeparator('.');
      // invalid money value
      TestValue := pv.AddCurrencySymbol('12 34.567', False);
      CheckTrue(pv.TestParseFromString(TestValue,vsMoney, 1234567, 3, 0, 1, 0, usNone));
      // valid money value
      TestValue := pv.AddCurrencySymbol('1 234.56', False);
      CheckTrue(pv.TestParseFromString(TestValue,vsMoney, 123456, 2, 0, 1, 0, usNone));

      SetThousandSeparator(',');
      SetDecimalSeparator('.');
      // invalid money value
      TestValue := pv.AddCurrencySymbol('12,34.567', False);
      CheckTrue(pv.TestParseFromString(TestValue,vsMoney, 1234567, 3, 0, 1, 0, usNone));
      // valid mone value
      TestValue := pv.AddCurrencySymbol('1,234.56', False);
      CheckTrue(pv.TestParseFromString(TestValue,vsMoney, 123456, 2, 0, 1, 0, usNone));

      SetThousandSeparator('.');
      SetDecimalSeparator(',');
      // invalid money value
      TestValue := pv.AddCurrencySymbol('12.34,567', False);
      CheckTrue(pv.TestParseFromString(TestValue,vsMoney, 1234567, 3, 0, 1, 0, usNone));
      // valid mone value
      TestValue := pv.AddCurrencySymbol('1.234,56', False);
      CheckTrue(pv.TestParseFromString(TestValue,vsMoney, 123456, 2, 0, 1, 0, usNone));
    end;

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

procedure TProblemValueClassesTestsForThousandSeparator.ParseFromString_Percentage;
const
  PERCENTAGE_CASES: array[0..4] of string = (
    '%',
    ' %',
    '  %',
    ' % ',
    '  % '
    );
var
  i: Integer;    
begin
  // pre-condition
  SetDecimalSeparator('.');
  SetThousandSeparator(',');
  Assert(pv.TestParseFromString('1,234.567%', vsPercentage, 1234567, 5, 0, 1, 0, usNone));

  for i := Low(PERCENTAGE_CASES) to High(PERCENTAGE_CASES) do
  begin
    pv.Clear;
    SetThousandSeparator(' ');
    SetDecimalSeparator('.');
    CheckTrue(pv.ParseFromString('12 34.567' + PERCENTAGE_CASES[i]));
    CheckTrue(pv.ParseFromString('123 45.6 7' + PERCENTAGE_CASES[i]));
    CheckTrue(pv.ParseFromString('1 23.456' + PERCENTAGE_CASES[i]));
    CheckTrue(pv.TestParseFromString('1234 5.67' + PERCENTAGE_CASES[i], vsPercentage, 1234567, 4, 0, 1, 0, usNone));
    CheckTrue(pv.ParseFromString('123 45.67' + PERCENTAGE_CASES[i]));
    CheckTrue(pv.TestParseFromString('1 234.5' + PERCENTAGE_CASES[i], vsPercentage, 12345, 3, 0, 1, 0, usNone));
    CheckTrue(pv.ParseFromString('12 345.67' + PERCENTAGE_CASES[i]));
    CheckTrue(pv.ParseFromString('1 2345,67' + PERCENTAGE_CASES[i])); // value 12345.67
    CheckTrue(pv.ParseFromString('1.2345' + PERCENTAGE_CASES[i]));
    CheckTrue(pv.TestParseFromString('1.234 5', vsNormal, 12345, 4, 0, 1, 0, usNone));
    CheckTrue(pv.TestParseFromString('1.234 5' + PERCENTAGE_CASES[i], vsPercentage, 12345, 6, 0, 1, 0, usNone));

    SetThousandSeparator(',');
    SetDecimalSeparator('.');
    CheckTrue(pv.ParseFromString('12,34,56.7' + PERCENTAGE_CASES[i]));   
    CheckTrue(pv.ParseFromString('123,456.7' + PERCENTAGE_CASES[i]));
    CheckTrue(pv.TestParseFromString('1,234.56' + PERCENTAGE_CASES[i], vsPercentage, 123456, 4, 0, 1, 0, usNone));
    CheckTrue(pv.ParseFromString('1234.567' + PERCENTAGE_CASES[i]));
    CheckTrue(pv.ParseFromString('1,234.567' + PERCENTAGE_CASES[i]));
    CheckTrue(pv.ParseFromString('12,3456.7' + PERCENTAGE_CASES[i]));
    CheckTrue(pv.ParseFromString('1,2345.67' + PERCENTAGE_CASES[i])); // value 12345.67
    CheckTrue(pv.ParseFromString('1.2345' + PERCENTAGE_CASES[i])); // value 1.2345
    CheckFalse(pv.ParseFromString('1.234567' + PERCENTAGE_CASES[i])); // value 1.234567% not valid

    SetThousandSeparator('.');
    SetDecimalSeparator(',');
    CheckTrue(pv.ParseFromString('12.34,567' + PERCENTAGE_CASES[i]));
    CheckTrue(pv.ParseFromString('123456,7' + PERCENTAGE_CASES[i]));
    CheckTrue(pv.TestParseFromString('123.456,7' + PERCENTAGE_CASES[i], vsPercentage, 1234567, 3, 0, 1, 0, usNone));
    CheckTrue(pv.ParseFromString('1.234,56' + PERCENTAGE_CASES[i]));
    CheckTrue(pv.ParseFromString('1234,567' + PERCENTAGE_CASES[i]));
    CheckTrue(pv.ParseFromString('1.2345,67' + PERCENTAGE_CASES[i])); // value 12345.67
    CheckFalse(pv.ParseFromString('1,234567' + PERCENTAGE_CASES[i])); // value 1.234567% not valid
  end;  

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

procedure TProblemValueClassesTestsForThousandSeparator.ParseFromString_Fractions;
begin
  SetDecimalSeparator('.');
  SetThousandSeparator(',');

  CheckTrue(pv.TestParseFromString('2 1,234|1,000', vsFraction, 2, 0, 1234, 1000, 0, usNone));
  CheckTrue(pv.TestParseFromString(' 2  1,234 | 1,000 ', vsFraction, 2, 0, 1234, 1000, 0, usNone));
  CheckTrue(pv.TestParseFromString('1,234|1,000', vsFraction, 0, 0, 1234, 1000, 0, usNone));
  CheckTrue(pv.TestParseFromString('  1,234 | 1,000 ', vsFraction, 0, 0, 1234, 1000, 0, usNone));

  SetDecimalSeparator('.');
  SetThousandSeparator(' ');

  CheckTrue(pv.TestParseFromString('2 1234|1000', vsFraction, 2, 0, 1234, 1000, 0, usNone));
  CheckTrue(pv.TestParseFromString(' 2  1234 | 1000 ', vsFraction, 2, 0, 1234, 1000, 0, usNone));

  CheckTrue(pv.TestParseFromString('1 234|1000', vsFraction, 1, 0, 234, 1000, 0, usNone));
  CheckTrue(pv.TestParseFromString(' 1  234 | 1000 ', vsFraction, 1, 0, 234, 1000, 0, usNone));
  CheckTrue(pv.TestParseFromString('1 234|1 000', vsFraction, 1, 0, 234, 1000, 0, usNone));
  CheckTrue(pv.TestParseFromString('1   234 | 1 000 ', vsFraction, 1, 0, 234, 1000, 0, usNone));

  CheckTrue(pv.TestParseFromString(' 2  1 234 | 1000 ', vsFraction, 21, 0, 234, 1000, 0, usNone));

  CheckTrue(pv.TestParseFromString('1234|1000', vsFraction, 0, 0, 1234, 1000, 0, usNone));
  CheckTrue(pv.TestParseFromString('1234 | 1000 ', vsFraction, 0, 0, 1234, 1000, 0, usNone));

  SetDecimalSeparator(',');
  SetThousandSeparator('.');

  pv.ParseFromString('1 1|200');
  CheckTrue(pv.CheckValue(vsFraction, 1, 0, 1, 200, 0, usNone));
  CheckTrue(pv.IsValid);
  
end;

procedure TProblemValueClassesTestsForThousandSeparator.ParseFromString_Units;
begin
  if INCLUDE_UNITS then
    Assert(False, 'test with thousand separator not implemented for units')
  else
    CheckTrue(True, 'nothing to do');
end;

procedure TProblemValueClassesTestsForThousandSeparator.PostProcessAlignForThousandSeparator_Test;
var
  ActualAlign: TProblemValueAlign;

  DigitsBeforeDecimal: TAlignDigits;
  DigitsAfterDecimal: TAlignDigits;
  DigitsFracNum, DigitsFracDen: TAlignDigits;
begin
  SetThousandSeparator(',');
  
  CheckEquals('3;0', GetLocaleStr(GetThreadLocale, LOCALE_SGROUPING, '0'),
    'This test only works for digit grouping in this style: 1,000,000,000 '
    + 'but digit grouping style on this machine is different.'
    + ' Delphi does not recognize LOCALE_SGROUPING, this test will not pass on this machine.');

  InitProblemValueAlign(ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 0, 0, 1, False, False, False);

  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 0, 0, 1, False, False, False);

  ActualAlign.iDigitsBeforeDec := 2;
  CheckAlign(ActualAlign, 2, 0, 0, 0, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 2, 0, 0, 0, 1, False, False, False);

  ActualAlign.iDigitsBeforeDec := 3;
  CheckAlign(ActualAlign, 3, 0, 0, 0, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 3, 0, 0, 0, 1, False, False, False);

  ActualAlign.iDigitsBeforeDec := 4;
  CheckAlign(ActualAlign, 4, 0, 0, 0, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 5, 0, 0, 0, 1, False, False, False);

  ActualAlign.iDigitsBeforeDec := 5;
  CheckAlign(ActualAlign, 5, 0, 0, 0, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 6, 0, 0, 0, 1, False, False, False);

  ActualAlign.iDigitsBeforeDec := 6;
  CheckAlign(ActualAlign, 6, 0, 0, 0, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 7, 0, 0, 0, 1, False, False, False);

  ActualAlign.iDigitsBeforeDec := 7;
  CheckAlign(ActualAlign, 7, 0, 0, 0, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 9, 0, 0, 0, 1, False, False, False);


  InitProblemValueAlign(ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 0, 0, 1, False, False, False);

  ActualAlign.iDigitsFracNum := 1;
  CheckAlign(ActualAlign, 1, 0, 1, 0, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 1, 0, 1, False, False, False);

  ActualAlign.iDigitsFracNum := 2;
  CheckAlign(ActualAlign, 1, 0, 2, 0, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 2, 0, 1, False, False, False);

  ActualAlign.iDigitsFracNum := 3;
  CheckAlign(ActualAlign, 1, 0, 3, 0, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 3, 0, 1, False, False, False);

  ActualAlign.iDigitsFracNum := 4;
  CheckAlign(ActualAlign, 1, 0, 4, 0, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 5, 0, 1, False, False, False);

  ActualAlign.iDigitsFracNum := 5;
  CheckAlign(ActualAlign, 1, 0, 5, 0, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 6, 0, 1, False, False, False);

  ActualAlign.iDigitsFracNum := 6;
  CheckAlign(ActualAlign, 1, 0, 6, 0, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 7, 0, 1, False, False, False);

  ActualAlign.iDigitsFracNum := 7;
  CheckAlign(ActualAlign, 1, 0, 7, 0, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 9, 0, 1, False, False, False);


  InitProblemValueAlign(ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 0, 0, 1, False, False, False);

  ActualAlign.iDigitsFracDen := 1;
  CheckAlign(ActualAlign, 1, 0, 0, 1, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 0, 1, 1, False, False, False);

  ActualAlign.iDigitsFracDen := 2;
  CheckAlign(ActualAlign, 1, 0, 0, 2, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 0, 2, 1, False, False, False);

  ActualAlign.iDigitsFracDen := 3;
  CheckAlign(ActualAlign, 1, 0, 0, 3, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 0, 3, 1, False, False, False);

  ActualAlign.iDigitsFracDen := 4;
  CheckAlign(ActualAlign, 1, 0, 0, 4, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 0, 5, 1, False, False, False);

  ActualAlign.iDigitsFracDen := 5;
  CheckAlign(ActualAlign, 1, 0, 0, 5, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 0, 6, 1, False, False, False);

  ActualAlign.iDigitsFracDen := 6;
  CheckAlign(ActualAlign, 1, 0, 0, 6, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 0, 7, 1, False, False, False);

  ActualAlign.iDigitsFracDen := 7;
  CheckAlign(ActualAlign, 1, 0, 0, 7, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 0, 9, 1, False, False, False);

  // all together
  ActualAlign.iDigitsBeforeDec := 7;
  ActualAlign.iDigitsFracNum := 7;
  ActualAlign.iDigitsFracDen := 7;
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 9, 0, 9, 9, 1, False, False, False);

  // real world example
  InitProblemValueAlign(ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 0, 0, 1, False, False, False);

  pv.ParseFromString('12345 1001|1000');
  pv.GetProblemValueMetrics({var}DigitsBeforeDecimal, {var}DigitsAfterDecimal, {var}DigitsFracNum, DigitsFracDen);
  ActualAlign.iDigitsBeforeDec := DigitsBeforeDecimal;
  ActualAlign.iDigitsAfterDec := DigitsAfterDecimal;
  ActualAlign.iDigitsFracNum := DigitsFracNum;
  ActualAlign.iDigitsFracDen := DigitsFracDen;
  CheckAlign(ActualAlign, 5, 0, 4, 4, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 6, 0, 5, 5, 1, False, False, False);

  InitProblemValueAlign(ActualAlign);
  CheckAlign(ActualAlign, 1, 0, 0, 0, 1, False, False, False);
  pv.ParseFromString('1234.567');
  pv.GetProblemValueMetrics({var}DigitsBeforeDecimal, {var}DigitsAfterDecimal, {var}DigitsFracNum, DigitsFracDen);
  ActualAlign.iDigitsBeforeDec := DigitsBeforeDecimal;
  ActualAlign.iDigitsAfterDec := DigitsAfterDecimal;
  CheckAlign(ActualAlign, 4, 3, 0, 0, 1, False, False, False);
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  CheckAlign(ActualAlign, 5, 3, 0, 0, 1, False, False, False);

  // no thousandseparator -> should do nothing
  SetThousandSeparator(DO_NOT_SHOW_THOUSANDSEPARATOR_VALUE);
  InitProblemValueAlign(ActualAlign);
  ActualAlign.iDigitsBeforeDec := 7;
  ActualAlign.iDigitsFracNum := 7;
  ActualAlign.iDigitsFracDen := 7;
  TProblemValue.PostProcessAlignForThousandSeparator({var}ActualAlign);
  // should be unchanged
  CheckAlign(ActualAlign, 7, 0, 7, 7, 1, False, False, False);

  Assert(Self is TBaseProblemTestCase, 'ThousandSeparator must be restored by TestSuite');  
end;

procedure TProblemValueClassesTestsForThousandSeparator.GetAlignedProblemValueText_SmokeTest_WithThousandSeparator;
var
  Align: TProblemValueAlign;
  ExpRtfTag: string;
begin
  InitProblemValueAlign(Align);
  Align.iDigitsBeforeDec := 6;
  SetThousandSeparator(',');
  ExpRtfTag := TrimRight(STUB_PROBLEMVALUE_RTF_TAGS.sAfterValueBefUnit + STUB_PROBLEMVALUE_RTF_TAGS.sAfterValue) + STUB_PROBLEMVALUE_RTF_TAGS.sAfterProblemText;

  pv.ParseFromString('10');
  CheckEquals('    10', pv.GetAlignedProblemValueText([], Align, {IncludeSymbol}False));
  CheckEquals('    10', pv.GetAlignedProblemValueText([toThousandSeparator], Align, {IncludeSymbol}False));

  CheckEquals('    10' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([], Align, STUB_PROBLEMVALUE_RTF_TAGS));
  CheckEquals('    10' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([toThousandSeparator], Align, STUB_PROBLEMVALUE_RTF_TAGS));

  pv.ParseFromString('1000');
  CheckEquals('  1000', pv.GetAlignedProblemValueText([], Align, {IncludeSymbol}False));
  CheckEquals(' 1,000', pv.GetAlignedProblemValueText([toThousandSeparator], Align, {IncludeSymbol}False));
  CheckEquals('  1000' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([], Align, STUB_PROBLEMVALUE_RTF_TAGS));
  CheckEquals(' 1,000' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([toThousandSeparator], Align, STUB_PROBLEMVALUE_RTF_TAGS));


  Align.iDigitsBeforeDec := 9;
  CheckEquals('     1000', pv.GetAlignedProblemValueText([], Align, {IncludeSymbol}False));
  CheckEquals('    1,000', pv.GetAlignedProblemValueText([toThousandSeparator], Align, {IncludeSymbol}False));
  CheckEquals('     1000' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([], Align, STUB_PROBLEMVALUE_RTF_TAGS));
  CheckEquals('    1,000' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([toThousandSeparator], Align, STUB_PROBLEMVALUE_RTF_TAGS));

  pv.ParseFromString('100000');
  Align.iDigitsBeforeDec := 7;
  CheckEquals(' 100000', pv.GetAlignedProblemValueText([], Align, {IncludeSymbol}False));
  CheckEquals('100,000', pv.GetAlignedProblemValueText([toThousandSeparator], Align, {IncludeSymbol}False));
  CheckEquals(' 100000' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([], Align, STUB_PROBLEMVALUE_RTF_TAGS));
  CheckEquals('100,000' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([toThousandSeparator], Align, STUB_PROBLEMVALUE_RTF_TAGS));

  pv.ParseFromString('1000000');
  Align.iDigitsBeforeDec := 9;
  CheckEquals('  1000000', pv.GetAlignedProblemValueText([], Align, {IncludeSymbol}False));
  CheckEquals('1,000,000', pv.GetAlignedProblemValueText([toThousandSeparator], Align, {IncludeSymbol}False));
  CheckEquals('  1000000' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([], Align, STUB_PROBLEMVALUE_RTF_TAGS));
  CheckEquals('1,000,000' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([toThousandSeparator], Align, STUB_PROBLEMVALUE_RTF_TAGS));

  pv.ParseFromString('1234.567');
  Align.iDigitsBeforeDec := 5;
  Align.iDigitsAfterDec := 3;
  CheckEquals(' 1234.567', pv.GetAlignedProblemValueText([], Align, {IncludeSymbol}False));
  CheckEquals('1,234.567', pv.GetAlignedProblemValueText([toThousandSeparator], Align, {IncludeSymbol}False));
  CheckEquals(' 1234.567' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([], Align, STUB_PROBLEMVALUE_RTF_TAGS));
  CheckEquals('1,234.567' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([toThousandSeparator], Align, STUB_PROBLEMVALUE_RTF_TAGS));

  SetCurrencyDecimals(2);
  pv.ParseFromString('$1234.56');
  InitProblemValueAlign(Align);
  Align.iDigitsBeforeDec := 5;
  Align.iDigitsAfterDec := 3;
  Align.bAlignMoneyStyle := True;
  CheckEquals('$  1234.56 ', pv.GetAlignedProblemValueText([], Align, {IncludeSymbol}True));
  CheckEquals('$ 1,234.56 ', pv.GetAlignedProblemValueText([toThousandSeparator], Align, {IncludeSymbol}True));
  CheckEquals('$  1234.56' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([], Align, STUB_PROBLEMVALUE_RTF_TAGS));
  CheckEquals('$ 1,234.56' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([toThousandSeparator], Align, STUB_PROBLEMVALUE_RTF_TAGS));

  pv.ParseFromString('1000000');
  InitProblemValueAlign(Align);
  Align.iDigitsBeforeDec := 5;
  // does not fit
  CheckEquals('1000000', pv.GetAlignedProblemValueText([], Align, {IncludeSymbol}False));
  CheckEquals('1,000,000', pv.GetAlignedProblemValueText([toThousandSeparator], Align, {IncludeSymbol}False));
  CheckEquals('1000000' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([], Align, STUB_PROBLEMVALUE_RTF_TAGS));
  CheckEquals('1,000,000' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([toThousandSeparator], Align, STUB_PROBLEMVALUE_RTF_TAGS));

  pv.ParseFromString('1234.5%');
  InitProblemValueAlign(Align);
  Align.iDigitsBeforeDec := 6;
  Align.iDigitsAfterDec := 3;
  Align.bAlignPercentageStyle := True;
  ExpRtfTag := TrimRight(STUB_PROBLEMVALUE_RTF_TAGS.sAfterValueBefUnit + '  %' + STUB_PROBLEMVALUE_RTF_TAGS.sAfterValue) + STUB_PROBLEMVALUE_RTF_TAGS.sAfterProblemText;
  CheckEquals('  1234.5  %', pv.GetAlignedProblemValueText([], Align, {IncludeSymbol}True));
  CheckEquals(' 1,234.5  %', pv.GetAlignedProblemValueText([toThousandSeparator], Align, {IncludeSymbol}True));
  CheckEquals('  1234.5' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([], Align, STUB_PROBLEMVALUE_RTF_TAGS));
  CheckEquals(' 1,234.5' + ExpRtfTag, pv.GetAlignedProblemValueTextRTF([toThousandSeparator], Align, STUB_PROBLEMVALUE_RTF_TAGS));
end;

procedure TProblemValueClassesTestsForThousandSeparator.GetAlignedProblemValueText_NoExtraDigitsFor_ThousandSeparatorNone;
var
  Align: TProblemValueAlign;
begin
  SetDecimalSeparator('.');
  SetThousandSeparator(',');

  pv.ParseFromString('123456.7');

  InitProblemValueAlign(Align);
  Align.iDigitsBeforeDec := 7;
  Align.iDigitsAfterDec := 1;
  TProblemValue.PostProcessAlignForThousandSeparator(Align);

  // note: 2 leading spaces
  CheckEquals('  123,456.7', pv.GetAlignedProblemValueText([toThousandSeparator], Align, {IncludeSymbol}False));

  SetThousandSeparator(DO_NOT_SHOW_THOUSANDSEPARATOR_VALUE);
  // calculate again
  InitProblemValueAlign(Align);
  Align.iDigitsBeforeDec := 7;
  Align.iDigitsAfterDec := 1;
  TProblemValue.PostProcessAlignForThousandSeparator(Align);

  // note: 1 leading space
  CheckEquals(' 123456.7', pv.GetAlignedProblemValueText([toThousandSeparator], Align, {IncludeSymbol}False));

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

procedure TProblemValueClassesTestsForThousandSeparator.GetAlignedProblemValueTextRTF_NoExtraDigitsFor_ThousandSeparatorNone;
var
  Align: TProblemValueAlign;
begin
  SetDecimalSeparator('.');
  SetThousandSeparator(',');

  pv.ParseFromString('123456.7');

  InitProblemValueAlign(Align);
  Align.iDigitsBeforeDec := 7;
  Align.iDigitsAfterDec := 1;
  TProblemValue.PostProcessAlignForThousandSeparator(Align);

  // note: 2 leading spaces
  CheckEquals('  123,456.7\i \i0\tab ', pv.GetAlignedProblemValueTextRTF([toThousandSeparator], Align, STUB_PROBLEMVALUE_RTF_TAGS));
  SetThousandSeparator(DO_NOT_SHOW_THOUSANDSEPARATOR_VALUE);
  // calculate again
  InitProblemValueAlign(Align);
  Align.iDigitsBeforeDec := 7;
  Align.iDigitsAfterDec := 1;
  TProblemValue.PostProcessAlignForThousandSeparator(Align);

  // note: 1 leading space
  CheckEquals(' 123456.7\i \i0\tab ', pv.GetAlignedProblemValueTextRTF([toThousandSeparator], Align, STUB_PROBLEMVALUE_RTF_TAGS));

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

{ TProblemValueBulkClassesTests }

procedure TProblemValueBulkClassesTests.BulkTestSimpleOperations_WholeNumbers_Add_CorrectAnswerUpTo1001;
var
  ValueA, ValueB: TProblemInteger;
  Factor: Double;
const
  MAX_VALUE_FOR_TEST = 1001;
begin
  Factor := (MAX_PROBLEMVALUE_VALUE - 1) / MAX_VALUE_FOR_TEST / 2;

  for ValueA := 0 to MAX_VALUE_FOR_TEST do
    for ValueB := 0 to MAX_VALUE_FOR_TEST do
    begin
      PerformAndCheckWholeNumbers(PT_ADD, ValueA, ValueB);

      // some larger values
      PerformAndCheckWholeNumbers(PT_ADD, Trunc(ValueA * Factor), Trunc(ValueB * Factor));
    end;
end;

procedure TProblemValueBulkClassesTests.BulkTestSimpleOperations_WholeNumbers_Subtract_CorrectAnswerUpTo1001;
var
  ValueA, ValueB: TProblemInteger;
  Factor: Double;
const
  MAX_VALUE_FOR_TEST = 1001;
begin
  Factor := (MAX_PROBLEMVALUE_VALUE - 1) / MAX_VALUE_FOR_TEST / 2;

  for ValueB := 0 to MAX_VALUE_FOR_TEST do
    for ValueA := ValueB to MAX_VALUE_FOR_TEST do
    begin
      PerformAndCheckWholeNumbers(PT_SUBTRACT, ValueA, ValueB);

      // some larger values
      PerformAndCheckWholeNumbers(PT_SUBTRACT, Trunc(ValueA * Factor), Trunc(ValueB * Factor));
    end;
end;

procedure TProblemValueBulkClassesTests.BulkTestSimpleOperations_WholeNumbers_Multiply_CorrectAnswerUpTo101;
var
  ValueA, ValueB: TProblemInteger;
  Factor: Double;
const
  MAX_VALUE_FOR_TEST = 101;
begin
  // 101 * Factor * 101 * Factor = MAX_PROBLEMVALUE_VALUE
  Factor := Sqrt(MAX_PROBLEMVALUE_VALUE) / MAX_VALUE_FOR_TEST;

  for ValueB := 0 to MAX_VALUE_FOR_TEST do
    for ValueA := 0 to MAX_VALUE_FOR_TEST do
    begin
      PerformAndCheckWholeNumbers(PT_MULTIPLY, ValueA, ValueB);

      // some larger values
      PerformAndCheckWholeNumbers(PT_MULTIPLY, Trunc(ValueA * Factor), Trunc(ValueB * Factor));
    end;
end;

procedure TProblemValueBulkClassesTests.BulkTestSimpleOperations_WholeNumbers_Divide_CorrectAnswerUpTo101;
var
  ValueA, ValueB: TProblemInteger;
  Factor: Double;
const
  MAX_VALUE_FOR_TEST = 101;
begin
  // 101 * Factor * 101 * Factor = MAX_PROBLEMVALUE_VALUE
  Factor := Sqrt(MAX_PROBLEMVALUE_VALUE) / MAX_VALUE_FOR_TEST;

  for ValueB := 1 to MAX_VALUE_FOR_TEST do  // 1 based to avoid division by zero
    for ValueA := 0 to MAX_VALUE_FOR_TEST do
    begin
      PerformAndCheckWholeNumbers(PT_DIVIDE, ValueA * ValueB, ValueB);

      // some larger values (beware of rounding errors here)
      PerformAndCheckWholeNumbers(PT_DIVIDE, Trunc(ValueA * Factor) * Trunc(ValueB * Factor), Trunc(ValueB * Factor));
    end;
end;


{ TAbstractValidateProblemsOperators }

const
  VALID_TEXT_OPERATORS_STUB: TProblemTypeOperators = (
    Add: 'add';
    Subtract: 'subtract';
    Multiply: 'multiply';
    MultiplyPercentage: 'multiply';
    Divide: 'divide';
  );

procedure TAbstractValidateProblemsOperators.ValidateProblemsOperators_ShouldReturnOk_ForValidOperators;
begin
  CheckTrue(FValidateOperatorsMethod(DEFAULT_PROBLEMTYPEOPERATORS) = povOk);

  CheckTrue(FValidateOperatorsMethod(VALID_TEXT_OPERATORS_STUB) = povOk);
end;

procedure TAbstractValidateProblemsOperators.ValidateProblemsOperators_ShouldReturnEqual_ForSomeInvalidOperators;
const
  INVALID_OPERATORS_STUB1: TProblemTypeOperators = (
    Add: 'add';
    Subtract: 'add'; // same value as Add
    Multiply: 'multiply';
    MultiplyPercentage: 'multiplyperc';
    Divide: 'divide';
  );
  INVALID_OPERATORS_STUB2: TProblemTypeOperators = (
    Add: '^';
    Subtract: '^';
    Multiply: '^';
    MultiplyPercentage: '^';
    Divide: '^';
  );

begin
  CheckTrue(FValidateOperatorsMethod(INVALID_OPERATORS_STUB1) = povEqual);
end;

// this test uses hardcoded values, but it succeeds, so no point in removing it IMHO
procedure TAbstractValidateProblemsOperators.ValidateProblemsOperators_ShouldReturnReserved_ForSomeInvalidOperators_version1;
const
  INVALID_OPERATORS_RESERVED_FOR_OTHERS1 : TProblemTypeOperators = (
    Add: '-';
    Subtract: 'x';
    Multiply: ':';
    MultiplyPercentage: '/';
    Divide: '*';
  );
  INVALID_OPERATORS_RESERVED_FOR_OTHERS2 : TProblemTypeOperators = (
    Add: '+';
    Subtract: '-';
    Multiply: 'x';
    MultiplyPercentage: 'x';
    Divide: '*'; // <- reject on this value
  );
  INVALID_OPERATORS_RESERVED_FOR_OTHERS3 : TProblemTypeOperators = (
    Add: ':'; // <- reject on this value
    Subtract: '-';
    Multiply: 'x';
    MultiplyPercentage: 'x';
    Divide: '/';
  );
  INVALID_OPERATORS_RESERVED_FOR_OTHERS4 : TProblemTypeOperators = (
    Add: '+';
    Subtract: 'x'; // <- reject on this value
    Multiply: '*';
    MultiplyPercentage: '*';
    Divide: '/';
  );
  INVALID_OPERATORS_RESERVED_FOR_OTHERS5 : TProblemTypeOperators = (
    Add: '-'; // <- reject on this value
    Subtract: '_';
    Multiply: '*';
    MultiplyPercentage: '*';
    Divide: '/';
  );
  INVALID_OPERATORS_RESERVED_FOR_OTHERS6 : TProblemTypeOperators = (
    Add: '&';
    Subtract: '+'; // <- reject on this value
    Multiply: '*';
    MultiplyPercentage: '*';
    Divide: '/';
  );
  INVALID_OPERATORS_RESERVED_FOR_OTHERS7 : TProblemTypeOperators = (
    Add: '+';
    Subtract: '-';
    Multiply: '/'; // <- reject on this value
    MultiplyPercentage: '*';
    Divide: ':';
  );
  INVALID_OPERATORS_RESERVED_FOR_OTHERS8 : TProblemTypeOperators = (
    Add: '+';
    Subtract: 'minus/'; // <- reject on this value
    Multiply: '*';
    MultiplyPercentage: '*';
    Divide: ':';
  );
  INVALID_OPERATORS_RESERVED_FOR_OTHERS9 : TProblemTypeOperators = (
    Add: '+';
    Subtract: 'minus';
    Multiply: '÷'; // <- reject on this value
    MultiplyPercentage: '*';
    Divide: ':';
  );
begin
  CheckTrue(FValidateOperatorsMethod(INVALID_OPERATORS_RESERVED_FOR_OTHERS1) = povReservedForOtherProblemType);
  CheckTrue(FValidateOperatorsMethod(INVALID_OPERATORS_RESERVED_FOR_OTHERS2) = povReservedForOtherProblemType);
  CheckTrue(FValidateOperatorsMethod(INVALID_OPERATORS_RESERVED_FOR_OTHERS3) = povReservedForOtherProblemType);
  CheckTrue(FValidateOperatorsMethod(INVALID_OPERATORS_RESERVED_FOR_OTHERS4) = povReservedForOtherProblemType);
  CheckTrue(FValidateOperatorsMethod(INVALID_OPERATORS_RESERVED_FOR_OTHERS5) = povReservedForOtherProblemType);
  CheckTrue(FValidateOperatorsMethod(INVALID_OPERATORS_RESERVED_FOR_OTHERS6) = povReservedForOtherProblemType);
  CheckTrue(FValidateOperatorsMethod(INVALID_OPERATORS_RESERVED_FOR_OTHERS7) = povReservedForOtherProblemType);
  CheckTrue(FValidateOperatorsMethod(INVALID_OPERATORS_RESERVED_FOR_OTHERS8) = povReservedForOtherProblemType);
  CheckTrue(FValidateOperatorsMethod(INVALID_OPERATORS_RESERVED_FOR_OTHERS9) = povReservedForOtherProblemType);
end;


procedure TAbstractValidateProblemsOperators.ValidateProblemsOperators_ShouldReturnReserved_ForSomeInvalidOperators_version2;
var
  Operators: TProblemTypeOperators;
  k: Integer;
begin
  for k := Low(PROBLEM_OPERATORS_COMMON_VALUES) to High(PROBLEM_OPERATORS_COMMON_VALUES) do
  begin
    Operators := DEFAULT_PROBLEMTYPEOPERATORS;
    case PROBLEM_OPERATORS_COMMON_VALUES[k].PrOperator of
      ptoAdd:
        // Example: "Add" operators are invalid for "Subtract" -> should result in povReservedForOtherProblemType
        Operators.Subtract := PROBLEM_OPERATORS_COMMON_VALUES[k].Value;
      ptoSubtract:
        Operators.Multiply := PROBLEM_OPERATORS_COMMON_VALUES[k].Value;
      ptoMultiply:
        Operators.Divide := PROBLEM_OPERATORS_COMMON_VALUES[k].Value;
      ptoMultiplyPercentage:
        Operators.Add := PROBLEM_OPERATORS_COMMON_VALUES[k].Value;
      ptoDivide:
        Operators.MultiplyPercentage := PROBLEM_OPERATORS_COMMON_VALUES[k].Value;
    else
      Assert(False);
    end;

    CheckTrue(FValidateOperatorsMethod(Operators) in [povEqual, povReservedForOtherProblemType]);
  end;

  for k := Low(PROBLEM_OPERATORS_COMMON_VALUES) to High(PROBLEM_OPERATORS_COMMON_VALUES) do
  begin
    Operators := DEFAULT_PROBLEMTYPEOPERATORS;
    case PROBLEM_OPERATORS_COMMON_VALUES[k].PrOperator of
      ptoMultiply:
        Operators.MultiplyPercentage := PROBLEM_OPERATORS_COMMON_VALUES[k].Value;
      ptoMultiplyPercentage:
        Operators.Multiply := PROBLEM_OPERATORS_COMMON_VALUES[k].Value;
    else
      // nothing to do
    end;

    // multiply and multiply-pecrentage are compatible -> return povOk
    CheckTrue(FValidateOperatorsMethod(Operators) = povOk);
  end;
end;

procedure TAbstractValidateProblemsOperators.ValidateProblemsOperators_ShouldReturnEmpty_ForSomeInvalidOperators;
var
  Operators: TProblemTypeOperators;
begin
  Operators := DEFAULT_PROBLEMTYPEOPERATORS;
  CheckTrue(FValidateOperatorsMethod(Operators) = povOk);

  Operators.Add := '';
  CheckTrue(FValidateOperatorsMethod(Operators) = povEmpty);

  Operators := DEFAULT_PROBLEMTYPEOPERATORS;
  Operators.Subtract := '';
  CheckTrue(FValidateOperatorsMethod(Operators) = povEmpty);

  Operators := DEFAULT_PROBLEMTYPEOPERATORS;
  Operators.Multiply := '';
  CheckTrue(FValidateOperatorsMethod(Operators) = povEmpty);

  Operators := DEFAULT_PROBLEMTYPEOPERATORS;
  Operators.MultiplyPercentage := '';
  CheckTrue(FValidateOperatorsMethod(Operators) = povEmpty);

  Operators := DEFAULT_PROBLEMTYPEOPERATORS;
  Operators.Divide := '';
  CheckTrue(FValidateOperatorsMethod(Operators) = povEmpty);
end;

procedure TAbstractValidateProblemsOperators.ValidateProblemsOperators_ShouldReturnTooLong_ForSomeInvalidOperators;
var
  Operators: TProblemTypeOperators;
  i: TProblemOperatorEnum;
const
  VALID_BUT_TOO_LONG = 'abcdefghjklmnopqrstuvwyz'; // no "x" because it is reserved for Multiply
begin
  Operators := DEFAULT_PROBLEMTYPEOPERATORS;
  // test the test
  Operators.Add := Copy(VALID_BUT_TOO_LONG, 1, PROBLEMOPERATOR_MAXLENGTH -1);
  CheckTrue(FValidateOperatorsMethod(Operators) = povOk);

  for i := Low(TProblemOperatorEnum) to High(TProblemOperatorEnum) do
  begin
    Operators := DEFAULT_PROBLEMTYPEOPERATORS;
    case i of
      ptoAdd:
        Operators.Add := VALID_BUT_TOO_LONG;
      ptoSubtract:
        Operators.Subtract := VALID_BUT_TOO_LONG;
      ptoMultiply:
        Operators.Multiply := VALID_BUT_TOO_LONG;
      ptoMultiplyPercentage:
        Operators.MultiplyPercentage := VALID_BUT_TOO_LONG;
      ptoDivide:
        Operators.Divide := VALID_BUT_TOO_LONG;
    else
      Assert(False);
    end;

    CheckTrue(FValidateOperatorsMethod(Operators) = povTooLong);
  end
end;

procedure TAbstractValidateProblemsOperators.ValidateProblemsOperators_ShouldReturnInvalidChars_ForSomeInvalidOperators;
var
  Operators: TProblemTypeOperators;
  i: TProblemOperatorEnum;
  k: Integer;
begin
  Operators := DEFAULT_PROBLEMTYPEOPERATORS;
  // test the test
  Operators.Add := '@';
  CheckTrue(FValidateOperatorsMethod(Operators) = povOk);


  for i := Low(TProblemOperatorEnum) to High(TProblemOperatorEnum) do
    for k := Low(PROBLEM_OPERATORS_INVALID_SUBSTRINGS) to High(PROBLEM_OPERATORS_INVALID_SUBSTRINGS) do
    begin
      Operators := DEFAULT_PROBLEMTYPEOPERATORS;
      case i of
        ptoAdd:
          Operators.Add := '@'+ PROBLEM_OPERATORS_INVALID_SUBSTRINGS[k];
        ptoSubtract:
          Operators.Subtract := '@'+ PROBLEM_OPERATORS_INVALID_SUBSTRINGS[k];
        ptoMultiply:
          Operators.Multiply := '@'+ PROBLEM_OPERATORS_INVALID_SUBSTRINGS[k];
        ptoMultiplyPercentage:
          Operators.MultiplyPercentage := '@'+ PROBLEM_OPERATORS_INVALID_SUBSTRINGS[k];
        ptoDivide:
          Operators.Divide := '@'+ PROBLEM_OPERATORS_INVALID_SUBSTRINGS[k];
      else
        Assert(False);
      end;

      CheckTrue(FValidateOperatorsMethod(Operators) = povContainsInvalidChars, '"' + PROBLEM_OPERATORS_INVALID_SUBSTRINGS[k] + '"');
    end;
end;

procedure TAbstractValidateProblemsOperators.SetUp;
begin
  inherited;

  AssignValidateOperatorsMethod;
end;

{ TProblemValidateProblemsOperators }

procedure TProblemValidateProblemsOperators.AssignValidateOperatorsMethod;
begin
  FValidateOperatorsMethod := TProblem.ValidateProblemOperators;
end;

{ TProblemClassesTests }

procedure TProblemClassesTests.SetUp;
begin
  inherited;

  pr := TProblem.Create;
end;

procedure TProblemClassesTests.TearDown;
begin
  FreeAndNil(pr);

  inherited;
end;


procedure TProblemClassesTests.Validate2plus3andClear(const AProblem: TProblem);
begin
  Assert(AProblem.pvValueA.eStyle = vsNormal);
  Assert(AProblem.pvValueA.iValue = 2);
  Assert(AProblem.pvValueA.iDecimals = 0);

  Assert(AProblem.pvValueB.eStyle = vsNormal);
  Assert(AProblem.pvValueB.iValue = 3);
  Assert(AProblem.pvValueB.iDecimals = 0);

  AProblem.Clear;
end;

procedure TProblemClassesTests.TestParseProblemOperators;
var
  rOperators: TProblemTypeOperators;
begin
  // test string parsing operators
  rOperators := DEFAULT_PROBLEMTYPEOPERATORS;
  pr.Clear;
  Assert(not pr.ParseFromString('2', rOperators));
  Assert(not pr.ParseFromString('2+', rOperators));
  Assert(pr.ParseFromString('2+3', rOperators));
  Validate2plus3andClear(pr);
  Assert(pr.ParseFromString('2+3=', rOperators));
  Validate2plus3andClear(pr);
  Assert(pr.ParseFromString('2+3=6', rOperators)); // correct answer not needed
  Validate2plus3andClear(pr);
  Assert(pr.ParseFromString('2+3=5', rOperators)); // incorrect answer will be ignored
  Validate2plus3andClear(pr);
  Assert(not pr.ParseFromString('+3=6', rOperators));

  // one space
  Assert(not pr.ParseFromString('2 +', rOperators));
  Assert(pr.ParseFromString('2 +3', rOperators));
  Validate2plus3andClear(pr);
  Assert(pr.ParseFromString('2 +3 =', rOperators));
  Validate2plus3andClear(pr);
  Assert(pr.ParseFromString('2 +3 =6', rOperators)); // correct answer not needed
  Validate2plus3andClear(pr);
  Assert(pr.ParseFromString('2 +3 =5', rOperators)); // incorrect answer will be ignored
  Validate2plus3andClear(pr);
  Assert(not pr.ParseFromString('+3 =6', rOperators));

  // other one space
  Assert(not pr.ParseFromString('2+ ', rOperators));
  Assert(pr.ParseFromString('2+ 3', rOperators));
  Validate2plus3andClear(pr);
  Assert(pr.ParseFromString('2+ 3= ', rOperators));
  Validate2plus3andClear(pr);
  Assert(pr.ParseFromString('2+ 3= 6', rOperators)); // correct answer not needed
  Validate2plus3andClear(pr);
  Assert(pr.ParseFromString('2+ 3= 5', rOperators)); // incorrect answer will be ignored
  Validate2plus3andClear(pr);
  Assert(not pr.ParseFromString('+ 3= 6', rOperators));

  // all spaces
  Assert(not pr.ParseFromString('2 +', rOperators));
  Assert(pr.ParseFromString('2 + 3', rOperators));
  Validate2plus3andClear(pr);
  Assert(pr.ParseFromString('2 + 3 =', rOperators));
  Validate2plus3andClear(pr);
  Assert(pr.ParseFromString('2 + 3 = 6', rOperators)); // correct answer not needed
  Validate2plus3andClear(pr);
  Assert(pr.ParseFromString('2 + 3 = 5', rOperators)); // incorrect answer will be ignored
  Validate2plus3andClear(pr);
  Assert(not pr.ParseFromString('+ 3 = 6', rOperators));

  // garbage
  rOperators := DEFAULT_PROBLEMTYPEOPERATORS;
  pr.Clear;
  Assert(not pr.ParseFromString('dfg+ sdfg', rOperators));
  Assert(not pr.ParseFromString('dfg', rOperators));
  Assert(not pr.ParseFromString('+', rOperators));

  // TODO -cRefactoring: Use DUnit Check-functions instead of Assert()
  CheckTrue(True, 'Avoid DUnit warning: No assertions fired, so test passed');
end;

procedure TProblemClassesTests.ParseFromString_ShouldCorrectlyParse_CustomOperators;
var
  rOperators: TProblemTypeOperators;
begin
  // custom operator
  rOperators := DEFAULT_PROBLEMTYPEOPERATORS;
  rOperators.Add := 'plus';
  Assert(TProblem.ValidateProblemOperators(rOperators) = povOk);
  CheckTrue(pr.ParseFromString('2 plus 3', rOperators));
  CheckEquals(PT_ADD, pr.iProblemType);
  Validate2plus3andClear(pr);

  rOperators.Subtract := 'minus';
  Assert(TProblem.ValidateProblemOperators(rOperators) = povOk);
  CheckTrue(pr.ParseFromString('3 minus 2', rOperators));
  CheckEquals(PT_SUBTRACT, pr.iProblemType);

  rOperators.Multiply := 'multipliedby';
  Assert(TProblem.ValidateProblemOperators(rOperators) = povOk);
  CheckTrue(pr.ParseFromString('3 multipliedby 2', rOperators));
  CheckEquals(PT_MULTIPLY, pr.iProblemType);

  rOperators.MultiplyPercentage := 'multipliedbyperc';
  Assert(TProblem.ValidateProblemOperators(rOperators) = povOk);
  CheckTrue(pr.ParseFromString('30% multipliedbyperc 2', rOperators));
  CheckEquals(PT_MULTIPLY, pr.iProblemType);

  rOperators.Divide := 'dividedby';
  Assert(TProblem.ValidateProblemOperators(rOperators) = povOk);
  CheckTrue(pr.ParseFromString('3 dividedby 2', rOperators));
  CheckEquals(PT_DIVIDE, pr.iProblemType);

  // bad operator
  // space = bad -> not possible in real life, will be catched by validation
  rOperators.Add := ' plus';
  // this should fail
  CheckFalse(pr.ParseFromString('2 plus 3', rOperators));

  // number = bad -> not possible in real life, will be catched by validation
  rOperators.Add := ' plus1';
  // this should fail
  CheckFalse(pr.ParseFromString('2 plus1 3', rOperators));

  // empty = bad -> not possible in real life, will be catched by validation
  rOperators.Add := '';
  // this should fail
  CheckFalse(pr.ParseFromString('2 plus 3', rOperators));
end;

procedure TProblemClassesTests.ParseFromString_ShouldBeAbleTo_ParseHardcodedDefaultOperators;
const
  CUSTOM_OPERATORS: TProblemTypeOperators = (
    Add: 'add';
    Subtract: 'subtract';
    Multiply: 'multiply*';
    MultiplyPercentage: 'multiplyperc';
    Divide: 'divide';
  );
var
  rOperators: TProblemTypeOperators;
  i: Integer;
begin
  for i := Low(PROBLEM_OPERATORS_COMMON_VALUES) to High(PROBLEM_OPERATORS_COMMON_VALUES) do
  begin
    // CUSTOM_OPERATORS should not be equal to PROBLEM_OPERATORS_COMMON_VALUES
    Assert(not SameText(PROBLEM_OPERATORS_COMMON_VALUES[i].Value, CUSTOM_OPERATORS.Add));
    Assert(not SameText(PROBLEM_OPERATORS_COMMON_VALUES[i].Value, CUSTOM_OPERATORS.Subtract));
    Assert(not SameText(PROBLEM_OPERATORS_COMMON_VALUES[i].Value, CUSTOM_OPERATORS.Multiply));
    Assert(not SameText(PROBLEM_OPERATORS_COMMON_VALUES[i].Value, CUSTOM_OPERATORS.MultiplyPercentage));
    Assert(not SameText(PROBLEM_OPERATORS_COMMON_VALUES[i].Value, CUSTOM_OPERATORS.Divide));
  end;

  rOperators := CUSTOM_OPERATORS;
  CheckTrue(pr.ParseFromString('2 + 3', rOperators));
  Validate2plus3andClear(pr);

  CheckTrue(pr.ParseFromString('3 - 2', rOperators));
  CheckEquals(PT_SUBTRACT, pr.iProblemType);

  CheckTrue(pr.ParseFromString('3 x 2', rOperators));
  CheckEquals(PT_MULTIPLY, pr.iProblemType);
  CheckTrue(pr.ParseFromString('3 * 2', rOperators));
  CheckEquals(PT_MULTIPLY, pr.iProblemType);

  CheckTrue(pr.ParseFromString('30% x 2', rOperators));
  CheckEquals(PT_MULTIPLY, pr.iProblemType);
  CheckTrue(pr.ParseFromString('30% * 2', rOperators));
  CheckEquals(PT_MULTIPLY, pr.iProblemType);

  CheckTrue(pr.ParseFromString('3 : 2', rOperators));
  CheckEquals(PT_DIVIDE, pr.iProblemType);
  CheckTrue(pr.ParseFromString('3 / 2', rOperators));
  CheckEquals(PT_DIVIDE, pr.iProblemType);
  CheckTrue(pr.ParseFromString('3 ÷ 2', rOperators));
  CheckEquals(PT_DIVIDE, pr.iProblemType);

  // tests the same as above, but less verbose
  for i := Low(PROBLEM_OPERATORS_COMMON_VALUES) to High(PROBLEM_OPERATORS_COMMON_VALUES) do
    CheckTrue(pr.ParseFromString(
      Format('4 %s 2', [PROBLEM_OPERATORS_COMMON_VALUES[i].Value]),
      rOperators),
      'Operator=' + PROBLEM_OPERATORS_COMMON_VALUES[i].Value);

  // just to be sure: unknown string should be rejected
  CheckFalse(pr.ParseFromString('3 # 2', rOperators));
  CheckEquals(0, pr.pvValueA.iValue);
  CheckEquals(0, pr.pvValueB.iValue);
  CheckEquals(PT_ADD, pr.iProblemType);
end;

procedure TProblemClassesTests.ParseFromString_ShouldOrShouldNot_ParseUnitProblems_DependingOnCompilerFlag;
begin
  pr.ParseFromString('2m+3m', DEFAULT_PROBLEMTYPEOPERATORS);

  if INCLUDE_UNITS then
    CheckTrue((pr.pvValueA.eStyle = vsUnit) and (pr.pvValueB.eStyle = vsUnit))
  else
    CheckTrue((pr.pvValueA.eStyle = vsNormal) and (pr.pvValueB.eStyle = vsNormal), 'ParseFromString should reject unit-problems')
end;

procedure TProblemClassesTests.GetHighestValueAsIntConvention_Test;

  procedure _RunAllProblemTypes;
  var
    ProblemType: TProblemTypeRange;
  begin
    for ProblemType := Low(TProblemTypeRange) to High(TProblemTypeRange) do
    begin
      pr.iProblemType := ProblemType;
      CheckNotEquals(0, pr.GetHighestValueAsIntConvention);
    end;
  end;

var
  List: TProblemList;
  ps: TProblemScenario;
  ExpectedValue: TProblemInteger;
begin
  List := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    ExpectedValue := 1; // init
    for ps := Low(TProblemScenario) to High(TProblemScenario) do
    begin
      case ps of
        psSimpleAdd              { 1+2                             = 3              }: ExpectedValue := 3;
        psSimpleSubtract         { 2-1                             = 1              }: ExpectedValue := 2;
        psSimpleMultiply         { 2x3                             = 6              }: ExpectedValue := 6;
        psSimpleDivide           { 4:2                             = 2              }: ExpectedValue := 4;
        psLargestValue           { 9999998-1                       = 9999997        }: ExpectedValue := 9999998;
        psDecimals               { 1.2+3.4                         = 4.6            }: ExpectedValue := 46;
        psDecimalsSmallest       { 1.000002+3.000004               = 4.000006       }: ExpectedValue := 4000006;
        psDecimalAnswer          { 3:1000                          = 0.003          }: ExpectedValue := 1000;
        psPercentage             { 45%x100                         = 45             }: ExpectedValue := 45*100;
        psMoney                  { $1.20+$3.40                     = $ 4.60         }: ExpectedValue := 460;
        psMoneyPercentage        { 25%x$5.00                       = $ 1.25         }: ExpectedValue := 25*500;
        psEqualSimpleFraction    { 1 1|5+2 1|5                     = 3 2|5          }: ExpectedValue := MIN_FRACTIONVALUE_INTCONVENTION+MIN_FRACTIONVALUE_INTCONVENTION;
        psUnsimplifiedFraction   { 1 2|8+2 2|8                     = 3 1|2          }: ExpectedValue := MIN_FRACTIONVALUE_INTCONVENTION+MIN_FRACTIONVALUE_INTCONVENTION;
        psUnequalSimpleFraction  { 1 1|2+1 1|3                     = 2 5|6          }: ExpectedValue := MIN_FRACTIONVALUE_INTCONVENTION+MIN_FRACTIONVALUE_INTCONVENTION;
        psFractionLargeDen       { 1 3|500+2 999|1000              = 4 1|200        }: ExpectedValue := 500+2000;
        psFractionLargeNum       { 1 9999998|1000 + 2 9999999|1000 = 20002 997|1000 }: ExpectedValue := 9999999;
        psFractionNoValues       { 1|4+1|3                         = 7|12           }: ExpectedValue := MIN_FRACTIONVALUE_INTCONVENTION+MIN_FRACTIONVALUE_INTCONVENTION;
        psDivisionFractionAnswer { 1:3                             = 1|3            }: ExpectedValue := MIN_FRACTIONVALUE_INTCONVENTION;
        psFractionDecimalsMix    { 1.25+2 1|2                      = 3 3|4          }: ExpectedValue := 125+MIN_FRACTIONVALUE_INTCONVENTION;
        psFractionMoneyMix       { 1|4x$4.00                       = $ 1.00         }: ExpectedValue := MIN_FRACTIONVALUE_INTCONVENTION*400;
        psFractionPercentageMix  { 25%x1|2                         = 1|8            }: ExpectedValue := 25*MIN_FRACTIONVALUE_INTCONVENTION;
      else
        Assert(False);  
      end;

      CheckEquals(ExpectedValue, List[Ord(ps)].GetHighestValueAsIntConvention, List[Ord(ps)].GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));
    end;
  finally
     FreeAndNil(List); 
  end;

  pr.Clear;
  pr.iProblemType := PT_ADD;
  pr.pvValueA.iValue := 5;
  pr.pvValueA.iDecimals := 1;
  pr.pvValueB.iValue := 5;
  pr.pvValueB.iDecimals := 1;
  // 0.5 + 0.5 = 1 counts as 5+5, even if the answer is just 1
  CheckEquals(5+5, pr.GetHighestValueAsIntConvention);

  // extreme values
  ExpectedException := nil;
  pr.Clear;
  pr.pvValueA.iValue := 1234567;
  pr.pvValueA.iDecimals := 6;
  pr.pvValueB.iValue := 1234567;
  pr.pvValueB.iDecimals := 6;

  _RunAllProblemTypes;

  pr.pvValueB.iValue := 2;
  pr.pvValueB.iDecimals := 0;

  _RunAllProblemTypes;

  pr.Clear;
  pr.pvValueA.iValue := 9999998;
  pr.pvValueA.iDecimals := 0;
  pr.pvValueB.iValue := 1;
  pr.pvValueB.iDecimals := 0;

  _RunAllProblemTypes;

  pr.Clear;
  pr.pvValueA.iValue := 1;
  pr.pvValueA.iDecimals := 0;
  pr.pvValueB.iValue := 9999998;
  pr.pvValueB.iDecimals := 0;

  _RunAllProblemTypes;

  // all zeros
  pr.pvValueA.iValue := 0;
  pr.pvValueA.iDecimals := 0;
  pr.pvValueB.iValue := 0;
  pr.pvValueB.iDecimals := 0;

  _RunAllProblemTypes;
end;

procedure TProblemClassesTests.Fix_AvoidExceptionWhenCalculating_LargeAnswerValues;
begin
  pr.iProblemType := PT_MULTIPLY;
  pr.pvValueA.iValue := MAX_PROBLEMVALUE_VALUE;
  pr.pvValueB.iValue := MAX_PROBLEMVALUE_VALUE;

  CheckEquals(0, pr.pvCorrectAnswer.iValue);
  CheckFalse(pr.IsValid);

  // valid problems should still work of course
  pr.pvValueA.iValue := 2;
  pr.pvValueB.iValue := 3;

  CheckEquals(6,pr.pvCorrectAnswer.iValue);
  CheckTrue(pr.IsValid);
end;

procedure TProblemClassesTests.GetNumberOfDecimals_Test;
var
  List: TProblemList;
  ps: TProblemScenario;
  ExpectedValue: TDecimalDigits;
begin
  List := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    ExpectedValue := 1; // init
    for ps := Low(TProblemScenario) to High(TProblemScenario) do
    begin
      case ps of
        psSimpleAdd              { 1+2                             = 3              }: ExpectedValue := 0;
        psSimpleSubtract         { 2-1                             = 1              }: ExpectedValue := 0;
        psSimpleMultiply         { 2x3                             = 6              }: ExpectedValue := 0;
        psSimpleDivide           { 4:2                             = 2              }: ExpectedValue := 0;
        psLargestValue           { 9999998-1                       = 9999997        }: ExpectedValue := 0;
        psDecimals               { 1.2+3.4                         = 4.6            }: ExpectedValue := 1;
        psDecimalsSmallest       { 1.000002+3.000004               = 4.000006       }: ExpectedValue := 6;
        psDecimalAnswer          { 3:1000                          = 0.003          }: ExpectedValue := 3;
        psPercentage             { 45%x100                         = 45             }: ExpectedValue := 0;
        psMoney                  { $1.20+$3.40                     = $ 4.60         }: ExpectedValue := 2;
        psMoneyPercentage        { 25%x$5.00                       = $ 1.25         }: ExpectedValue := 2;
        psEqualSimpleFraction    { 1 1|5+2 1|5                     = 3 2|5          }: ExpectedValue := 0;
        psUnsimplifiedFraction   { 1 2|8+2 2|8                     = 3 1|2          }: ExpectedValue := 0;
        psUnequalSimpleFraction  { 1 1|2+1 1|3                     = 2 5|6          }: ExpectedValue := 0;
        psFractionLargeDen       { 1 3|500+2 999|1000              = 4 1|200        }: ExpectedValue := 0;
        psFractionLargeNum       { 1 9999998|1000 + 2 9999999|1000 = 20002 997|1000 }: ExpectedValue := 0;
        psFractionNoValues       { 1|4+1|3                         = 7|12           }: ExpectedValue := 0;
        psDivisionFractionAnswer { 1:3                             = 1|3            }: ExpectedValue := 0;
        psFractionDecimalsMix    { 1.25+2 1|2                      = 3 3|4          }: ExpectedValue := 2;
        psFractionMoneyMix       { 1|4x$4.00                       = $ 1.00         }: ExpectedValue := 2;
        psFractionPercentageMix  { 25%x1|2                         = 1|8            }: ExpectedValue := 0;
      else
        Assert(False);
      end;

      CheckEquals(ExpectedValue, List[Ord(ps)].GetNumberOfDecimals, List[Ord(ps)].GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));
    end;
  finally
     FreeAndNil(List);
  end;

  pr.Clear;
  pr.iProblemType := PT_ADD;
  pr.pvValueA.iValue := 105;
  pr.pvValueA.iDecimals := 2;
  pr.pvValueB.iValue := 105;
  pr.pvValueB.iDecimals := 2;
  // 1.05+1.05=2.1
  CheckEquals(2, pr.GetNumberOfDecimals, pr.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

  pr.Clear;
  pr.iProblemType := PT_SUBTRACT;
  pr.pvValueA.iValue := 21;
  pr.pvValueA.iDecimals := 1;
  pr.pvValueB.iValue := 105;
  pr.pvValueB.iDecimals := 2;
  // 2.1+1.05=2.05
  CheckEquals(2, pr.GetNumberOfDecimals, pr.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

  pr.Clear;
  pr.iProblemType := PT_MULTIPLY;
  pr.pvValueA.iValue := 21;
  pr.pvValueA.iDecimals := 1;
  pr.pvValueB.iValue := 21;
  pr.pvValueB.iDecimals := 1;
  // 2.1*2.1=4.41
  CheckEquals(2, pr.GetNumberOfDecimals, pr.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

  pr.Clear;
  pr.iProblemType := PT_MULTIPLY;
  pr.pvValueA.iValue := 625;
  pr.pvValueA.iDecimals := 2;
  pr.pvValueB.iValue := 20;
  pr.pvValueB.iDecimals := 0;
  // 6.25*20=125
  CheckEquals(2, pr.GetNumberOfDecimals, pr.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

  pr.Clear;
  pr.iProblemType := PT_MULTIPLY;
  pr.pvValueA.eStyle := vsPercentage;
  pr.pvValueA.iValue := 25;
  pr.pvValueA.iDecimals := 3;
  pr.pvValueB.iValue := 20;
  pr.pvValueB.iDecimals := 0;
  // 2.5%*20=0.5
  CheckEquals(1, pr.GetNumberOfDecimals, pr.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

  pr.Clear;
  pr.iProblemType := PT_MULTIPLY;
  pr.pvValueA.iValue := 20;
  pr.pvValueA.iDecimals := 0;
  pr.pvValueB.eStyle := vsPercentage;
  pr.pvValueB.iValue := 25;
  pr.pvValueB.iDecimals := 3;
  // 20*2.5%=0.5
  CheckEquals(1, pr.GetNumberOfDecimals, pr.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

  pr.Clear;
  pr.iProblemType := PT_MULTIPLY;
  pr.pvValueA.eStyle := vsPercentage;
  pr.pvValueA.iValue := 25;
  pr.pvValueA.iDecimals := 1;
  pr.pvValueB.iValue := 20;
  pr.pvValueB.iDecimals := 0;
  // 250%*20=50
  CheckEquals(0, pr.GetNumberOfDecimals, pr.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

  pr.Clear;
  pr.iProblemType := PT_MULTIPLY;
  pr.pvValueA.iValue := 20;
  pr.pvValueA.iDecimals := 0;
  pr.pvValueB.eStyle := vsPercentage;
  pr.pvValueB.iValue := 25;
  pr.pvValueB.iDecimals := 1;
  // 20*250%=50
  CheckEquals(0, pr.GetNumberOfDecimals, pr.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

  pr.Clear;
  pr.iProblemType := PT_DIVIDE;
  pr.pvValueA.iValue := 125;
  pr.pvValueA.iDecimals := 0;
  pr.pvValueB.iValue := 20;
  pr.pvValueB.iDecimals := 0;
  // 125/20=6.25
  CheckEquals(2, pr.GetNumberOfDecimals, pr.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

  // extreme values
  pr.Clear;
  pr.iProblemType := PT_DIVIDE;
  pr.pvValueA.iValue := 2;
  pr.pvValueA.iDecimals := 0;
  pr.pvValueB.iValue := 1;
  pr.pvValueB.iDecimals := 6;
  // 2/0.000001=
  CheckEquals(6, pr.GetNumberOfDecimals, pr.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

  pr.Clear;
  pr.iProblemType := PT_DIVIDE;
  pr.pvValueA.iValue := 2;
  pr.pvValueA.iDecimals := 0;
  pr.pvValueB.iValue := 1000000;
  pr.pvValueB.iDecimals := 0;
  // 2/1000000=0.000002
  CheckEquals(6, pr.GetNumberOfDecimals, pr.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

  // invalid problems
  pr.Clear;
  pr.iProblemType := PT_MULTIPLY;
  pr.pvValueA.iValue := 1234567;
  pr.pvValueA.iDecimals := 6;
  pr.pvValueB.iValue := 1234567;
  pr.pvValueB.iDecimals := 6;
  // 1.234567*1.234567=invalid
  CheckEquals(0, pr.GetNumberOfDecimals, pr.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

  pr.Clear;
  pr.iProblemType := PT_DIVIDE;
  pr.pvValueA.iValue := 0;
  pr.pvValueA.iDecimals := 0;
  pr.pvValueB.iValue := 0;
  pr.pvValueB.iDecimals := 0;
  // 0/0=division by zero
  CheckEquals(0, pr.GetNumberOfDecimals, pr.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));
end;

procedure TProblemClassesTests.InconsistencyFix_Percentages_2DecimalsOffsetOrNot;
begin
  pr.ParseFromString('5%*100', DEFAULT_PROBLEMTYPEOPERATORS);
  CheckEquals('5', pr.pvCorrectAnswer.GetProblemValueText([toDisplaySymbol]));

  CheckEquals(5, pr.pvValueA.iValue);
  CheckEquals(2, pr.pvValueA.iDecimals);
  CheckEquals(100, pr.pvValueB.iValue);
  CheckEquals(0, pr.pvValueB.iDecimals);
end;

procedure TProblemClassesTests.SetReadOnly_ShouldLock_SetProblemType;
begin
  pr.iProblemType := PT_SUBTRACT;
  CheckEquals(PT_SUBTRACT, pr.iProblemType);

  pr.SetReadOnly;

  // can read
  CheckEquals(PT_SUBTRACT, pr.iProblemType);
  try
    // cannot write
    pr.iProblemType := PT_ADD;

    Fail('Assertion failure expected');
  except
    // Ok, continue
  end;

  pr.SetWritable;
  pr.iProblemType := PT_MULTIPLY;

  CheckEquals(PT_MULTIPLY, pr.iProblemType);
end;

procedure TProblemClassesTests.SetReadOnly_ShouldLock_SetProblemValueA;
begin
  pr.pvValueA.iValue := 123;
  CheckEquals(123, pr.pvValueA.iValue);
  pr.SetReadOnly;

  // can read
  CheckEquals(123, pr.pvValueA.iValue);
  try
    // cannot write
    pr.pvValueA.iValue := 124;

    Fail('Assertion failure expected');
  except
    // Ok, continue
  end;

  pr.SetWritable;
  pr.pvValueA.iValue := 125;
  CheckEquals(125, pr.pvValueA.iValue);
end;

procedure TProblemClassesTests.SetReadOnly_ShouldLock_SetProblemValueB;
begin
  pr.pvValueB.iValue := 123;
  CheckEquals(123, pr.pvValueB.iValue);
  pr.SetReadOnly;

  // can read
  CheckEquals(123, pr.pvValueB.iValue);
  try
    // cannot write
    pr.pvValueB.iValue := 124;

    Fail('Assertion failure expected');
  except
    // Ok, continue
  end;

  pr.SetWritable;
  pr.pvValueB.iValue := 125;
  CheckEquals(125, pr.pvValueB.iValue);
end;

procedure TProblemClassesTests.SetReadOnly_ShouldStillReturn_CorrectAnswers;
var
  pv: TProblemValue;
  ps: TProblemScenario;
  OldValue: Boolean;
begin
  OldValue := PROBLEMVALUE_DEBUGGING;
  PROBLEMVALUE_DEBUGGING := True;

  pv := TProblemValue.Create;
  try
    for ps := Low(TProblemScenario) to High(TProblemScenario) do
    begin
      pr.SetWritable;
      pr.Clear;

      pr.ParseFromString(PROBLEM_SCENARIO_VALUES[ps], DEFAULT_PROBLEMTYPEOPERATORS);
      pv.ParseFromString(PROBLEM_SCENARIO_CORRECTANSWERS[ps]);

      // pre-requisite, calculates correct answer
      CheckTrue(pr.pvCorrectAnswer.ValuesAreEqualBitwise(pv));

      pr.Clear;

      pr.ParseFromString(PROBLEM_SCENARIO_VALUES[ps], DEFAULT_PROBLEMTYPEOPERATORS);
      pv.ParseFromString(PROBLEM_SCENARIO_CORRECTANSWERS[ps]);

      pr.SetReadOnly;
      // test, uses cached correct answer
      CheckTrue(pr.pvCorrectAnswer.ValuesAreEqualBitwise(pv));
    end;
  finally
    FreeAndNil(pv);
    PROBLEMVALUE_DEBUGGING := OldValue;
  end;
end;

{ TProblemClassesTestsForThousandSeparator }

procedure TProblemClassesTestsForThousandSeparator.SetUp;
begin
  inherited;

  pr := TProblem.Create;
end;

procedure TProblemClassesTestsForThousandSeparator.TearDown;
begin
  FreeAndNil(pr);

  inherited;
end;

{ TProblemClassesTests2 }

procedure TProblemClassesTests2.ProblemSelfTest;
var
  pv: TProblemValue;
  pr: TProblem;
  rOperators: TProblemTypeOperators;
begin
  pr := TProblem.Create;
  pv := TProblemValue.Create;
  try
    pr.Clear;
    // after calling Clear the problem is valid and empty
    Assert(pr.IsEmpty);
    Assert(pr.IsValid);
    pr.iProblemType := PT_DIVIDE;

    pr.pvValueA.ClearAndAssign(1234, 0);
    pr.pvValueB.ClearAndAssign(10000, 0);

    Assert( pr.pvCorrectAnswer.iDecimals = 4 );

    // after assigning values the problem is no longer empty
    Assert(not pr.IsEmpty);

    pr.iProblemType := PT_MULTIPLY;

    pr.pvValueA.eStyle := vsPercentage;
    pr.pvValueA.iValue := 2;
    pr.pvValueA.iDecimals := 1;

    pr.pvValueB.eStyle := vsMoney;
    pr.pvValueB.iValue := 25;
    pr.pvValueB.iDecimals := 2;

    Assert( pr.pvCorrectAnswer.iValue = 5 );
    Assert( pr.pvCorrectAnswer.iDecimals = 2 );
    Assert( pr.pvCorrectAnswer.eStyle = vsMoney );


    if INCLUDE_FRACTIONS then
    begin
      pr.Clear;

      pr.iProblemType := PT_ADD;

      pr.pvValueA.ClearAndAssignFraction(10, 1, 2);
      pr.pvValueB.ClearAndAssignFraction(10, 1, 2);

      Assert( pr.pvCorrectAnswer.iValue = 21 );
      Assert( pr.pvCorrectAnswer.iNumerator = 0 );

      Assert( pr.pvValueB.ConvertFractionToDecimal );
      Assert( pr.GetGivenAnswerIsCorrect(pr.pvCorrectAnswer, False ));

      Assert( pr.pvValueB.ConvertDecimalToFraction );

      pr.pvValueB.eStyle := vsFraction;
      pr.pvValueB.iValue := 10;
      pr.pvValueB.iNumerator := 1;
      pr.pvValueB.iDenominator := 6;

      Assert( pr.pvCorrectAnswer.iValue = 20 );
      Assert( pr.pvCorrectAnswer.iNumerator = 2 );
      Assert( pr.pvCorrectAnswer.iDenominator = 3 );

      pr.Clear;

      pr.iProblemType := PT_SUBTRACT;

      pr.pvValueA.eStyle := vsFraction;
      pr.pvValueA.iValue := 10;
      pr.pvValueA.iNumerator := 1;
      pr.pvValueA.iDenominator := 6;

      pr.pvValueB.eStyle := vsFraction;
      pr.pvValueB.iValue := 8;
      pr.pvValueB.iNumerator := 1;
      pr.pvValueB.iDenominator := 6;

      Assert( pr.pvCorrectAnswer.iValue = 2 );
      Assert( pr.pvCorrectAnswer.iNumerator = 0 );

      pr.pvValueB.eStyle := vsFraction;
      pr.pvValueB.iValue := 8;
      pr.pvValueB.iNumerator := 2;
      pr.pvValueB.iDenominator := 3;

      Assert( pr.pvCorrectAnswer.iValue = 1 );
      Assert( pr.pvCorrectAnswer.iNumerator = 1 );
      Assert( pr.pvCorrectAnswer.iDenominator = 2 );

      pr.iProblemType := PT_MULTIPLY;


      // 10 1/6 * 8 2/3 = 80 + 20/3 + 1 1/3 + 2/18 = 88 2/18
      Assert( pr.pvCorrectAnswer.iValue = 88 );
      Assert( pr.pvCorrectAnswer.iNumerator = 1 );
      Assert( pr.pvCorrectAnswer.iDenominator = 9 );

      pv.CopyValues( pr.pvCorrectAnswer );

      pv.iNumerator := 2;
      pv.iDenominator := 18;

      pr.iProblemType := PT_DIVIDE;

      pr.pvValueB.eStyle := vsFraction;
      pr.pvValueB.iValue := 1;
      pr.pvValueB.iNumerator := 1;
      pr.pvValueB.iDenominator := 12;

      // 10 1/6 / 1 1/12 = 61/6 / 13/12 = 61*12 / 6*13 = 610+122 / 78 = 732/78 = 9 30/78 = 9 5/13
      Assert( pr.pvCorrectAnswer.iValue = 9 );
      Assert( pr.pvCorrectAnswer.iNumerator = 5 );
      Assert( pr.pvCorrectAnswer.iDenominator = 13 );

      pr.Clear;
      rOperators := DEFAULT_PROBLEMTYPEOPERATORS;

      Assert( pr.ParseFromString( '1 2|3+4 5|6', rOperators ));
      Assert( pr.iProblemType = PT_ADD );
      Assert( pr.pvValueA.eStyle = vsFraction );
      Assert( pr.pvValueA.iValue = 1 );
      Assert( pr.pvValueA.iNumerator = 2 );
      Assert( pr.pvValueA.iDenominator = 3 );
      Assert( pr.pvValueB.eStyle = vsFraction );
      Assert( pr.pvValueB.iValue = 4 );
      Assert( pr.pvValueB.iNumerator = 5 );
      Assert( pr.pvValueB.iDenominator = 6 );

      pr.Clear;
      Assert( pr.ParseFromString( '4 5|6-1 2|3', rOperators ));
      Assert( pr.iProblemType = PT_SUBTRACT );

      pr.Clear;
      Assert( pr.ParseFromString( '1 1|2*2 1|4', rOperators ));
      Assert( pr.iProblemType = PT_MULTIPLY );

      pr.Clear;
      Assert( pr.ParseFromString( '3/0 2|4', rOperators ));
      Assert( pr.iProblemType = PT_DIVIDE );

      // unlikely combi's: fractions and percentages
      pr.pvValueA.Clear;
      pr.pvValueA.eStyle := vsNormal;
      pr.pvValueA.iValue := 10;
      pr.pvValueA.iDecimals := 2;

      pr.pvValueB.eStyle := vsFraction;
      pr.pvValueB.iValue := 1;
      pr.pvValueB.iNumerator := 1;
      pr.pvValueB.iDenominator := 2;

      pr.iProblemType := PT_MULTIPLY;

      // 0,1 * 1 1|2 = 3|20 = 0,15
      Assert( pr.pvCorrectAnswer.eStyle = vsFraction ); // though decimals are valid too, here
      Assert( pr.pvCorrectAnswer.iValue = 0 );
      Assert( pr.pvCorrectAnswer.iNumerator = 3 );
      Assert( pr.pvCorrectAnswer.iDenominator = 20 );

      pr.pvValueA.eStyle := vsPercentage;
      // 10% * 1 1|2 = 3|20 = 0,15
      Assert( pr.pvCorrectAnswer.eStyle = vsFraction );
      Assert( pr.pvCorrectAnswer.iValue = 0 );
      Assert( pr.pvCorrectAnswer.iNumerator = 3 );
      Assert( pr.pvCorrectAnswer.iDenominator = 20 );

      // $4,5 * 1 1|2 = $6,75
      if CurrencyDecimals = 2 then
      begin
        pr.pvValueA.Clear;
        pr.pvValueA.eStyle := vsMoney;
        pr.pvValueA.iValue := 450;
        pr.pvValueA.iDecimals := 2;

        Assert( pr.pvCorrectAnswer.eStyle = vsMoney );
        Assert( pr.pvCorrectAnswer.iValue = 675 );
        Assert( pr.pvCorrectAnswer.iDecimals = 2 );
      end;
    end;

    if INCLUDE_UNITS then
    begin
      pr.Clear;

      pr.pvValueA.Clear;
      pr.pvValueA.eStyle := vsPercentage;
      pr.pvValueA.iValue := 49;
      pr.pvValueA.iDecimals := 2;

      pr.pvValueB.Clear;
      pr.pvValueB.eStyle := vsUnit;
      pr.pvValueB.eUnitStyle := usVolume;
      pr.pvValueB.iValue := 1;
      pr.pvValueB.iDecimals := 1;
      pr.pvValueB.iUnitSize := -3; // 10^-3

      // 49% * 100ml=49ml=0.049l
      pr.iProblemType := PT_MULTIPLY;
      Assert( pr.IsValid );
      Assert( pr.pvCorrectAnswer.iValue = 49 );
      Assert( pr.pvCorrectAnswer.iDecimals = 3 );
      Assert( pr.pvCorrectAnswer.iUnitSize = 0); // 0.049 l

      // TODO -cUnits: Test correct answer for all problemtypes

      pr.Clear;

      // valid units
      Assert( pr.ParseFromString( '1 km + 10m', rOperators ));
      Assert( pr.ParseFromString( '1 kg + 10g', rOperators ));
      Assert( pr.ParseFromString( '1 l + 10ml', rOperators ));
      Assert( pr.ParseFromString( '1 cl + 10 dl', rOperators ));
      // valid values
      Assert( pr.ParseFromString( '1 km + 1mm', rOperators ));
      Assert( pr.ParseFromString( '1000 km + 1m', rOperators ));
      // valid combinations
      Assert( pr.ParseFromString( '0.1 * 1m', rOperators ));
      Assert( pr.ParseFromString( '10% * 1m', rOperators ));

      // invalid units
      Assert( not pr.ParseFromString( '1 km + 10ml', rOperators ));
      Assert( not pr.ParseFromString( '1 km + 10 kg', rOperators ));
      Assert( not pr.ParseFromString( '1 ml + 10 kg', rOperators ));
      // invalid values
      Assert( not pr.ParseFromString( '10 km + 1mm', rOperators ));
      Assert( not pr.ParseFromString( '1000 km + 0.1m', rOperators ));
      // invalid combinations
      Assert( not pr.ParseFromString( '0.1m * 1m', rOperators ));
      Assert( not pr.ParseFromString( '$10 * 1m', rOperators ));
    end;

    // units/fractions combi
    if INCLUDE_FRACTIONS and INCLUDE_UNITS then
    begin
      pr.Clear;

      pr.pvValueA.Clear;
      pr.pvValueA.iValue := 1;
      pr.pvValueA.eStyle := vsFraction;
      pr.pvValueA.iNumerator := 1;
      pr.pvValueA.iDenominator := 2;

      pr.pvValueB.Clear;
      pr.pvValueB.eStyle := vsUnit;
      pr.pvValueB.eUnitStyle := usWeight;
      // 110g
      pr.pvValueB.iValue := 110;
      pr.pvValueB.iDecimals := 0;
      pr.pvValueB.iUnitSize := 0;

      pr.iProblemType := PT_MULTIPLY;
      // 1 1|2 * 110g
      Assert( pr.IsValid );

      // 1 1|3
      pr.pvValueA.iDenominator := 3;

      // 1 1|3 * 110g
      Assert( not pr.IsValid );
    end;

  finally
    pr.Free;
    pv.Free;
  end;

  // TODO -cRefactoring: Use DUnit Check-functions instead of Assert()
  CheckTrue(True, 'Avoid DUnit warning: No assertions fired, so test passed');
end;

procedure TProblemClassesTests2.ProblemCorrectAnswerTest;
var
  pv1, pv2: TProblemValue;
  AnswerValue: TProblemValue;
  Problem: TProblem;
const
  TEST_OPERATORS: TProblemTypeOperators = (
    Add: '+';
    Subtract: '-';
    Multiply: '*';
    MultiplyPercentage: '*';
    Divide: '/';
  );
begin
  pv1 := TProblemValue.Create;
  pv2 := TProblemValue.Create;
  AnswerValue := TProblemValue.Create;
  Problem := TProblem.Create;
  try
    pv1.Clear;
    pv1.iValue := 42;
    pv1.iDecimals := 0;

    pv2.Clear;
    pv2.iValue := 2;
    pv2.iDecimals := 0;

    AnswerValue.Clear;
    AnswerValue.SetAnswerForValues(PT_ADD, pv1, pv2);
    Problem.AssignValues(PT_ADD, pv1, pv2);
    Assert(Problem.GetGivenAnswerIsCorrect(AnswerValue, {ARequireSimplifiedFractions}True));
    // 42 + 2 = 44
    Assert(AnswerValue.iValue = 44);
    Assert(AnswerValue.iDecimals = 0);
    AnswerValue.iValue := 1;
    // 42 + 2 = 44 same value but not ok, 44<>1
    Assert(not Problem.GetGivenAnswerIsCorrect(AnswerValue, {ARequireSimplifiedFractions}True));

    Assert(Problem.TestProblemAgainstAnswer('42+2', '44', True, TEST_OPERATORS, 'Whole nummbers' ));
    Assert(not Problem.TestProblemAgainstAnswer('42+2', '1', True, TEST_OPERATORS, 'Whole nummbers' ));

    pv1.Clear;
    // 4.2
    pv1.iValue := 42;
    pv1.iDecimals := 1;

    pv2.Clear;
    // 0.25
    pv2.iValue := 25;
    pv2.iDecimals := 2;

    AnswerValue.Clear;
    AnswerValue.SetAnswerForValues(PT_ADD, pv1, pv2);
    Problem.AssignValues(PT_ADD, pv1, pv2);
    Assert(Problem.GetGivenAnswerIsCorrect(AnswerValue, {ARequireSimplifiedFractions}True));
    // 4.2 + 0.25 = 4.45
    Assert(Problem.pvCorrectAnswer.iValue = 445);
    Assert(Problem.pvCorrectAnswer.iDecimals = 2);
    Assert(Problem.pvCorrectAnswer.eStyle = vsNormal);
    AnswerValue.iValue := 1;
    // still 4.2 + 0.25 = 4.45 same value but not ok
    Assert(not Problem.GetGivenAnswerIsCorrect(AnswerValue, {ARequireSimplifiedFractions}True));
    Assert(Problem.pvCorrectAnswer.iValue = 445);
    Assert(Problem.pvCorrectAnswer.iDecimals = 2);
    Assert(Problem.pvCorrectAnswer.eStyle = vsNormal);

    Assert(Problem.TestProblemAgainstAnswer('4.2+0.25', '4.45', True, TEST_OPERATORS, 'Decimals' ));
    Assert(not Problem.TestProblemAgainstAnswer('4.2+0.25', '1', True, TEST_OPERATORS, 'Decimals' ));

    pv1.Clear;
    pv1.iValue := 1;
    pv1.iDecimals := 0;
    pv1.eStyle := vsFraction;
    pv1.iNumerator := 1;
    pv1.iDenominator := 4;

    pv2.Clear;
    pv2.iValue := 2;
    pv2.iDecimals := 0;
    pv2.eStyle := vsFraction;
    pv2.iNumerator := 1;
    pv2.iDenominator := 4;

    AnswerValue.Clear;
    AnswerValue.SetAnswerForValues(PT_ADD, pv1, pv2 );
    Problem.AssignValues(PT_ADD, pv1, pv2);
    // 1 1|4 + 2 1|4 = 3 1|2
    Assert(Problem.pvCorrectAnswer.iValue = 3);
    Assert(Problem.pvCorrectAnswer.iDecimals = 0);
    Assert(Problem.pvCorrectAnswer.iNumerator = 1);
    Assert(Problem.pvCorrectAnswer.iDenominator = 2);
    Assert(Problem.pvCorrectAnswer.eStyle = vsFraction);
    // unsimplified
    AnswerValue.iNumerator := 2;
    AnswerValue.iDenominator := 4;
    // 1 1|4 + 2 1|4 = 3 2|4 -> not simplified, not ok
    Assert(not Problem.GetGivenAnswerIsCorrect(AnswerValue, {ARequireSimplifiedFractions}True));
    // 1 1|4 + 2 1|4 = 3 2|4 -> not simplified, but now ok
    Assert(Problem.GetGivenAnswerIsCorrect(AnswerValue, {ARequireSimplifiedFractions}False));
    Assert(Problem.pvCorrectAnswer.iValue = 3);
    Assert(Problem.pvCorrectAnswer.iDecimals = 0);
    Assert(Problem.pvCorrectAnswer.iNumerator = 1);
    Assert(Problem.pvCorrectAnswer.iDenominator = 2);
    Assert(Problem.pvCorrectAnswer.eStyle = vsFraction);
    // make sure input value is unsimplified
    Assert(AnswerValue.iNumerator = 2);
    Assert(AnswerValue.iDenominator = 4);

    // trailing zeros
    pv1.Clear;
    pv1.iValue := 400;
    pv1.iDecimals := 2;
    pv2.Clear;
    pv2.iValue := 200;
    pv2.iDecimals := 2;
    // 4.00 / 2.00 = 2
    Assert(AnswerValue.SetAnswerForValues(PT_DIVIDE, pv1, pv2));
    Problem.AssignValues(PT_DIVIDE, pv1, pv2);
    Assert(Problem.GetGivenAnswerIsCorrect(AnswerValue, {ARequireSimplifiedFractions}True));
    // 4.00 / 2.00 = 2
    Assert(Problem.pvCorrectAnswer.iValue = 2);
    Assert(Problem.pvCorrectAnswer.iDecimals = 0);
    Assert(Problem.pvCorrectAnswer.eStyle = vsNormal);
    // make sure input values are not changed/optimized
    Assert(pv1.iValue = 400);
    Assert(pv1.iDecimals = 2);
    Assert(pv2.iValue = 200);
    Assert(pv2.iDecimals = 2);

  finally
    FreeAndNil(pv1);
    FreeAndNil(pv2);
    FreeAndNil(AnswerValue);
    FreeAndNil(Problem);
  end;

  // TODO -cRefactoring: Use DUnit Check-functions instead of Assert()
  CheckTrue(True, 'Avoid DUnit warning: No assertions fired, so test passed');
end;

{ TProblemClassesTestsForUnits }

procedure TProblemClassesTestsForUnits.Test_GetAnswerUnitSize;
begin
  // TProblem.GetAnswerUnitSize
  Assert(False, 'test not implemented');
end;

{ TProblemClassesToTextTests }

procedure TProblemClassesToTextTests.GetProblemMetrics_ProblemAlign_TestAllCombinations;
var
  List: TProblemList;
  ActualAlign: TProblemValueAlign;
  CurrentOperators: TProblemTypeOperators;
  (*
const
  TEST_OPERATORS: TProblemTypeOperators = (
    Add: '+';
    Subtract: '-';
    Multiply: '*';
    MultiplyPercentage: '*';
    Divide: '/';
  );
  *)

  function _AddProblemToList(const AProblem: string): Integer;
  begin
    Result := List.Add(TProblem.Create);
    List[List.Count - 1].ParseFromString(AProblem, DEFAULT_PROBLEMTYPEOPERATORS);
    Assert(List[List.Count - 1].IsValid);
    Assert(not List[List.Count - 1].IsEmpty);
  end;

  procedure _CheckProblemText(AExpectedText: string; const AProblem: TProblem; const AHasOperators, AConvertToOperators: TProblemTypeOperators);
  begin
  //
  end;

var
  Index: Integer;
begin
  List := TProblemList.Create;
  try
    CurrentOperators := DEFAULT_PROBLEMTYPEOPERATORS;

    InitProblemValueAlign(ActualAlign);
    CheckAlign(ActualAlign, 1, 0, 0, 0, 1, False, False, False);

    // empty list
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 1, 0, 0, 0, 1, False, False, False);

    _AddProblemToList('1+1');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 1, 0, 0, 0, 1, False, False, False);
    CheckEquals('1 + 1 = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    _AddProblemToList('10+1');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 2, 0, 0, 0, 1, False, False, False);
    CheckEquals(' 1 +  1 = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    // Value B increases digits
    _AddProblemToList('1+100');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 3, 0, 0, 0, 1, False, False, False);
    CheckEquals('  1 +   1 = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    // Answersize increases digits
    _AddProblemToList('900+101');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 4, 0, 0, 0, 1, False, False, False);
    CheckEquals('   1 +    1 = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    // max digits
    _AddProblemToList('8000000+1100100');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 7, 0, 0, 0, 1, False, False, False);
    CheckEquals('      1 +       1 = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    // decimals
    Index := _AddProblemToList('1+0.1');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 7, 1, 0, 0, 1, False, False, False);
    CheckEquals('      1   +       1   = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('      1   +       0.1 = ', List[Index].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    // max decimals
    Index := _AddProblemToList('2+1.000001');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 7, 6, 0, 0, 1, False, False, False);
    CheckEquals('      1        +       1        = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('      2        +       1.000001 = ', List[Index].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    // enter fractions
    Index := _AddProblemToList('2 1|2+1 1|4');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 7, 6, 1, 1, 1, False, False, False);
    // no extra space behind values needed here
    CheckEquals('      1        +       1        = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('      2 1|2    +       1 1|4    = ', List[Index].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    Index := _AddProblemToList('2 1|10+1 1|4');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 7, 6, 1, 2, 1, False, False, False);
    CheckEquals('      1        +       1        = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('      2 1|10   +       1 1| 4   = ', List[Index].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    Index := _AddProblemToList('2 1|10+1 11|20');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 7, 6, 2, 2, 1, False, False, False);
    CheckEquals('      1        +       1        = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('      2  1|10  +       1 11|20  = ', List[Index].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('      1        +       0.1      = ', List[Index - 4].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('      2        +       1.000001 = ', List[Index - 3].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    Index := _AddProblemToList('1 998|1000 + 1 1|1000'); // answer is 1|999
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 7, 6, 3, 4, 1, False, False, False);
    CheckEquals('      1          +       1          = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('      1 998|1000 +       1   1|1000 = ', List[Index].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('      2          +       1.000001   = ', List[Index - 4].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    // money
    Index := _AddProblemToList('$1+$1.25');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 7, 6, 3, 4, 1, True, False, False);
    CheckEquals('        1          +         1          = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('$       1.00       + $       1.25       = ', List[Index].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    // percentage
    Index := _AddProblemToList('50%*100');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 7, 6, 3, 4, 1, True, True, False);
    CheckEquals('        1           +         1           = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('       50         % x       100           = ', List[Index].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    //
    // == start over ==
    //
    List.Clear;

    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 1, 0, 0, 0, 1, False, False, False);

    _AddProblemToList('1+1');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 1, 0, 0, 0, 1, False, False, False);
    CheckEquals('1 + 1 = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    // money
    Index := _AddProblemToList('$1+$1.25');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 1, 2, 0, 0, 1, True, False, False);
    CheckEquals('  1    +   1    = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('$ 1.00 + $ 1.25 = ', List[Index].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    // percentage
    Index := _AddProblemToList('50%*100');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 3, 2, 0, 0, 1, True, True, False);
    CheckEquals('    1     +     1     = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('   50   % x   100     = ', List[Index].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    //
    // == start over ==
    //
    List.Clear;

    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 1, 0, 0, 0, 1, False, False, False);

    _AddProblemToList('1+1');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 1, 0, 0, 0, 1, False, False, False);
    CheckEquals('1 + 1 = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    // percentage
    Index := _AddProblemToList('50%*10');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 2, 0, 0, 0, 1, False, True, False);
    CheckEquals(' 1  +  1  = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('50% x 10  = ', List[Index].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

    // money
    Index := _AddProblemToList('$1+$1.25');
    ActualAlign := List.GetProblemMetrics(CurrentOperators);
    CheckAlign(ActualAlign, 2, 2, 0, 0, 1, True, True, False);
    CheckEquals('   1     +    1     = ', List[0].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('$  1.00  + $  1.25  = ', List[Index].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));
    CheckEquals('  50   % x   10     = ', List[Index - 1].GetProblemText([toIncludeEqualSign], ActualAlign, CurrentOperators));

  finally
    FreeAndNil(List);
  end;
end;

procedure TProblemClassesToTextTests.GetProblemMetrics_AlignWithDecimals_DecimalsInAnswersOnly;
var
  Problem: TProblem;
  List: TProblemList;
  Align: TProblemValueAlign;
const
  NORMAL_OPERATORS: TProblemTypeOperators = (
    Add: '+';
    Subtract: '-';
    Multiply: '*';
    MultiplyPercentage: '*';
    Divide: '/';
  );
begin
  Problem := TProblem.Create;
  List := TProblemList.Create;
  try
    // 5/2=2.5
    Problem.ParseFromString('5/2=', NORMAL_OPERATORS);
    List.Add(Problem);
    Align := List.GetProblemMetrics(NORMAL_OPERATORS);
    // make sure answer-only decimal is counted
    CheckEquals(1, Align.iDigitsAfterDec);
  finally
    FreeAndNil(List);

    // Problem was owned by list, so no Free
  end;
end;

procedure TProblemClassesToTextTests.GetProblemMetrics_OperatorLengthLongestToShortest_ShouldReturnCorrectLength;
const
  NORMAL_OPERATORS: TProblemTypeOperators = (
    Add: 'add'; // 3
    Subtract: 'subtract'; // 8
    Multiply: 'multiply*'; // 9
    MultiplyPercentage: 'multiplyperc'; // 12
    Divide: 'divide'; // 6
  );
var
  List: TProblemList;
  Align: TProblemValueAlign;
begin
  List := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    Align := List.GetProblemMetrics(NORMAL_OPERATORS);
    CheckEquals(Length(NORMAL_OPERATORS.MultiplyPercentage), Align.iOperatorLength);

    TProblemScenarioUtils.RemoveProblemTypeFromList(List, ptoMultiplyPercentage);
    Align := List.GetProblemMetrics(NORMAL_OPERATORS);
    // Multiply is now the longest operator
    CheckEquals(Length(NORMAL_OPERATORS.Multiply), Align.iOperatorLength);

    TProblemScenarioUtils.RemoveProblemTypeFromList(List, ptoMultiply);
    Align := List.GetProblemMetrics(NORMAL_OPERATORS);
    CheckEquals(Length(NORMAL_OPERATORS.Subtract), Align.iOperatorLength);

    TProblemScenarioUtils.RemoveProblemTypeFromList(List, ptoSubtract);
    Align := List.GetProblemMetrics(NORMAL_OPERATORS);
    CheckEquals(Length(NORMAL_OPERATORS.Divide), Align.iOperatorLength);

    TProblemScenarioUtils.RemoveProblemTypeFromList(List, ptoDivide);
    Align := List.GetProblemMetrics(NORMAL_OPERATORS);
    CheckEquals(Length(NORMAL_OPERATORS.Add), Align.iOperatorLength);

    // post-test check
    TProblemScenarioUtils.RemoveProblemTypeFromList(List, ptoAdd);
    CheckEquals(0, List.Count);

  finally
    FreeAndNil(List);
  end;
end;

procedure TProblemClassesToTextTests.GetProblemMetrics_OperatorLengthRandom_ShouldReturnCorrectLength;
const
  NORMAL_OPERATORS: TProblemTypeOperators = (
    Add: 'add'; // 3
    Subtract: 'subtract'; // 8
    Multiply: 'multiply*'; // 9
    MultiplyPercentage: 'multiplyperc'; // 12
    Divide: 'divide'; // 6
  );
var
  List: TProblemList;
  Align: TProblemValueAlign;
  i: Integer;

  // TODO -cRefactoring: Move this helper function to TProblemScenarioUtils code
  procedure _RemoveProblemType(const AProblemType: TProblemTypeRange);
  var
    j: Integer;
  begin
    j := List.Count - 1;
    while j >= 0 do
    begin
      if List[j].iProblemType = AProblemType then
        List.Delete(j);

      Dec(j);
    end;
  end;

begin
  List := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    Align := List.GetProblemMetrics(NORMAL_OPERATORS);
    CheckEquals(Length(NORMAL_OPERATORS.MultiplyPercentage), Align.iOperatorLength);

    _RemoveProblemType(PT_SUBTRACT);
    Align := List.GetProblemMetrics(NORMAL_OPERATORS);
    // percentage is still the longest operators
    CheckEquals(Length(NORMAL_OPERATORS.MultiplyPercentage), Align.iOperatorLength);

    // remove percentages
    i := List.Count - 1;
    while i >= 0 do
    begin
      if (List[i].pvValueA.eStyle = vsPercentage) or (List[i].pvValueB.eStyle = vsPercentage) then
        List.Delete(i);

      Dec(i);
    end;

    Align := List.GetProblemMetrics(NORMAL_OPERATORS);
    // Multiply is now the longest operator
    CheckEquals(Length(NORMAL_OPERATORS.Multiply), Align.iOperatorLength);

    _RemoveProblemType(PT_DIVIDE);
    Align := List.GetProblemMetrics(NORMAL_OPERATORS);
    // Multiply is still the longest operator
    CheckEquals(Length(NORMAL_OPERATORS.Multiply), Align.iOperatorLength);

    _RemoveProblemType(PT_MULTIPLY);
    Align := List.GetProblemMetrics(NORMAL_OPERATORS);
    // add is now the longest operator
    CheckEquals(Length(NORMAL_OPERATORS.Add), Align.iOperatorLength);

    // post-test check
    _RemoveProblemType(PT_ADD);
    CheckEquals(0, List.Count);

  finally
    FreeAndNil(List);
  end;
end;

procedure TProblemClassesToTextTests.GetProblemText_ShouldReturn_CustomProblemOperators;
var
  Problem: TProblem;
  Align: TProblemValueAlign;
const
  NORMAL_OPERATORS: TProblemTypeOperators = (
    Add: '+';
    Subtract: '-';
    Multiply: '*';
    MultiplyPercentage: '*';
    Divide: '/';
  );
  CUSTOM_OPERATORS: TProblemTypeOperators = (
    Add: '&';
    Subtract: '_';
    Multiply: 'x';
    MultiplyPercentage: '#';
    Divide: ':';
  );
begin
  InitProblemValueAlign(Align);

  Problem := TProblem.Create;
  try
    pv1.ClearAndAssign(2, 0);
    pv2.ClearAndAssign(1, 0);

    Problem.AssignValues(PT_ADD, pv1, pv2);
    CheckEquals('2 + 1 = ', Problem.GetProblemText([toIncludeEqualSign], Align, NORMAL_OPERATORS));
    CheckEquals('2 & 1 = ', Problem.GetProblemText([toIncludeEqualSign], Align, CUSTOM_OPERATORS));

    Problem.AssignValues(PT_SUBTRACT, pv1, pv2);
    CheckEquals('2 - 1 = ', Problem.GetProblemText([toIncludeEqualSign], Align, NORMAL_OPERATORS));
    CheckEquals('2 _ 1 = ', Problem.GetProblemText([toIncludeEqualSign], Align, CUSTOM_OPERATORS));

    Problem.AssignValues(PT_MULTIPLY, pv1, pv2);
    CheckEquals('2 * 1 = ', Problem.GetProblemText([toIncludeEqualSign], Align, NORMAL_OPERATORS));
    CheckEquals('2 x 1 = ', Problem.GetProblemText([toIncludeEqualSign], Align, CUSTOM_OPERATORS));

    Align.bAlignPercentageStyle := True;
    pv1.eStyle := vsPercentage;
    Problem.AssignValues(PT_MULTIPLY, pv1, pv2);
    CheckEquals('200% * 1  = ', Problem.GetProblemText([toIncludeEqualSign], Align, NORMAL_OPERATORS));
    CheckEquals('200% # 1  = ', Problem.GetProblemText([toIncludeEqualSign], Align, CUSTOM_OPERATORS));
    pv1.eStyle := vsNormal;
    pv2.eStyle := vsPercentage;
    Problem.AssignValues(PT_MULTIPLY, pv1, pv2);
    CheckEquals('2  * 100% = ', Problem.GetProblemText([toIncludeEqualSign], Align, NORMAL_OPERATORS));
    CheckEquals('2  # 100% = ', Problem.GetProblemText([toIncludeEqualSign], Align, CUSTOM_OPERATORS));

    Align.bAlignPercentageStyle := False;
    pv1.eStyle := vsNormal;
    pv2.eStyle := vsNormal;
    Problem.AssignValues(PT_DIVIDE, pv1, pv2);
    CheckEquals('2 / 1 = ', Problem.GetProblemText([toIncludeEqualSign], Align, NORMAL_OPERATORS));
    CheckEquals('2 : 1 = ', Problem.GetProblemText([toIncludeEqualSign], Align, CUSTOM_OPERATORS));

  finally
    FreeAndNil(Problem);
  end;
end;

procedure TProblemClassesToTextTests.GetProblemTextRTF_ShouldReturn_CustomProblemOperators;
var
  Problem: TProblem;
  Align: TProblemValueAlign;
const
  NORMAL_OPERATORS: TProblemTypeOperators = (
    Add: '+';
    Subtract: '-';
    Multiply: '*';
    MultiplyPercentage: '*';
    Divide: '/';
  );
  CUSTOM_OPERATORS: TProblemTypeOperators = (
    Add: '&';
    Subtract: '_';
    Multiply: 'x';
    MultiplyPercentage: '#';
    Divide: ':';
  );
begin
  Problem := TProblem.Create;
  try
    pv1.ClearAndAssign(2, 0);
    pv2.ClearAndAssign(1, 0);

    InitProblemValueAlign(Align);
    Problem.AssignValues(PT_ADD, pv1, pv2);

    CheckEquals('2\i \i0\tab + 1\i \i0\tab = ', Problem.GetProblemTextRTF([toIncludeEqualSign], Align, NORMAL_OPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));
    CheckEquals('2\i \i0\tab & 1\i \i0\tab = ', Problem.GetProblemTextRTF([toIncludeEqualSign], Align, CUSTOM_OPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));

    Problem.AssignValues(PT_SUBTRACT, pv1, pv2);
    CheckEquals('2\i \i0\tab - 1\i \i0\tab = ', Problem.GetProblemTextRTF([toIncludeEqualSign], Align, NORMAL_OPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));
    CheckEquals('2\i \i0\tab _ 1\i \i0\tab = ', Problem.GetProblemTextRTF([toIncludeEqualSign], Align, CUSTOM_OPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));

    Problem.AssignValues(PT_MULTIPLY, pv1, pv2);
    CheckEquals('2\i \i0\tab * 1\i \i0\tab = ', Problem.GetProblemTextRTF([toIncludeEqualSign], Align, NORMAL_OPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));
    CheckEquals('2\i \i0\tab x 1\i \i0\tab = ', Problem.GetProblemTextRTF([toIncludeEqualSign], Align, CUSTOM_OPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));

    Problem.AssignValues(PT_DIVIDE, pv1, pv2);
    CheckEquals('2\i \i0\tab / 1\i \i0\tab = ', Problem.GetProblemTextRTF([toIncludeEqualSign], Align, NORMAL_OPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));
    CheckEquals('2\i \i0\tab : 1\i \i0\tab = ', Problem.GetProblemTextRTF([toIncludeEqualSign], Align, CUSTOM_OPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));

    Align.bAlignPercentageStyle := True;
    pv1.eStyle := vsPercentage;
    Problem.AssignValues(PT_MULTIPLY, pv1, pv2);
    CheckEquals('200\i  %\i0\tab * 1\i \i0\tab = ', Problem.GetProblemTextRTF([toIncludeEqualSign], Align, NORMAL_OPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));
    CheckEquals('200\i  %\i0\tab # 1\i \i0\tab = ', Problem.GetProblemTextRTF([toIncludeEqualSign], Align, CUSTOM_OPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));

  finally
    FreeAndNil(Problem);
  end;
end;


procedure TProblemClassesToTextTests.GetProblemText_ShouldSupport_All4CurrencyFormats;
begin
  // GetProblemText has a big case-statement with money style, test all code-paths

  Assert(False, 'test not implemented');
end;

procedure TProblemClassesToTextTests.GetProblemTextRTF_ShouldSupport_All4CurrencyFormats;
begin
  // GetProblemTextRTF has a big case-statement with money style, test all code-paths

  Assert(False, 'test not implemented');
end;

const
  EXPECTED_PROBLEMTEXT_TXT_LISTALLALIGNED_OPERATOR: array[TProblemScenario] of string = (
    {             psSimpleAdd}'        1               %0:s         2               = ',
    {        psSimpleSubtract}'        2               %1:s         1               = ',
    {        psSimpleMultiply}'        2               %2:s         3               = ',
    {          psSimpleDivide}'        4               %3:s         2               = ',
    {          psLargestValue}'  9999998               %1:s         1               = ',
    {              psDecimals}'        1.2             %0:s         3.4             = ',
    {      psDecimalsSmallest}'        1.000002        %0:s         3.000004        = ',
    {         psDecimalAnswer}'        3               %3:s      1000               = ',
    {            psPercentage}'       45             %% %4:s       100               = ',
    {                 psMoney}'$       1.20            %0:s $       3.40            = ',
    {       psMoneyPercentage}'       25             %% %4:s $       5.00            = ',
    {   psEqualSimpleFraction}'        1       1|   5  %0:s         2       1|   5  = ',
    {  psUnsimplifiedFraction}'        1       2|   8  %0:s         2       2|   8  = ',
    { psUnequalSimpleFraction}'        1       1|   2  %0:s         1       1|   3  = ',
    {      psFractionLargeDen}'        1       3| 500  %0:s         2     999|1000  = ',
    {      psFractionLargeNum}'        1 9999998|1000  %0:s         2 9999999|1000  = ',
    {      psFractionNoValues}'                1|   4  %0:s                 1|   3  = ',
    {psDivisionFractionAnswer}'        1               %3:s         3               = ',
    {   psFractionDecimalsMix}'        1.25            %0:s         2       1|   2  = ',
    {      psFractionMoneyMix}'                1|   4  %2:s $       4.00            = ',
    { psFractionPercentageMix}'       25             %% %4:s                 1|   2  = '
  );

const
  EXPECTED_PROBLEMTEXT_RTF_LISTALL_ALIGNED_OPERATOR: array[TProblemScenario] of string = (
    {             psSimpleAdd}'        1\i \i0\tab %0:s         2\i \i0\tab = ',
    {        psSimpleSubtract}'        2\i \i0\tab %1:s         1\i \i0\tab = ',
    {        psSimpleMultiply}'        2\i \i0\tab %2:s         3\i \i0\tab = ',
    {          psSimpleDivide}'        4\i \i0\tab %3:s         2\i \i0\tab = ',
    {          psLargestValue}'  9999998\i \i0\tab %1:s         1\i \i0\tab = ',
    {              psDecimals}'        1.2\i \i0\tab %0:s         3.4\i \i0\tab = ',
    {      psDecimalsSmallest}'        1.000002\i \i0\tab %0:s         3.000004\i \i0\tab = ',
    {         psDecimalAnswer}'        3\i \i0\tab %3:s      1000\i \i0\tab = ',
    {            psPercentage}'       45\i        %%\i0\tab %4:s       100\i \i0\tab = ',
    {                 psMoney}'$       1.20\i \i0\tab %0:s $       3.40\i \i0\tab = ',
    {       psMoneyPercentage}'       25\i        %%\i0\tab %4:s $       5.00\i \i0\tab = ',
    {   psEqualSimpleFraction}'        1\i \i0  \fs20\super 1\nosupersub /\i0 \sub 5\nosupersub\fs24\tab %0:s         2\i \i0  \fs20\super 1\nosupersub /\i0 \sub 5\nosupersub\fs24\tab = ',
    {  psUnsimplifiedFraction}'        1\i \i0  \fs20\super 2\nosupersub /\i0 \sub 8\nosupersub\fs24\tab %0:s         2\i \i0  \fs20\super 2\nosupersub /\i0 \sub 8\nosupersub\fs24\tab = ',
    { psUnequalSimpleFraction}'        1\i \i0  \fs20\super 1\nosupersub /\i0 \sub 2\nosupersub\fs24\tab %0:s         1\i \i0  \fs20\super 1\nosupersub /\i0 \sub 3\nosupersub\fs24\tab = ',
    {      psFractionLargeDen}'        1\i \i0  \fs20\super 3\nosupersub /\i0 \sub 500\nosupersub\fs24\tab %0:s         2\i \i0  \fs20\super 999\nosupersub /\i0 \sub 1000\nosupersub\fs24\tab = ',
    {      psFractionLargeNum}'        1\i \i0  \fs20\super 9999998\nosupersub /\i0 \sub 1000\nosupersub\fs24\tab %0:s         2\i \i0  \fs20\super 9999999\nosupersub /\i0 \sub 1000\nosupersub\fs24\tab = ',
    {      psFractionNoValues}'         \i \i0  \fs20\super 1\nosupersub /\i0 \sub 4\nosupersub\fs24\tab %0:s          \i \i0  \fs20\super 1\nosupersub /\i0 \sub 3\nosupersub\fs24\tab = ',
    {psDivisionFractionAnswer}'        1\i \i0\tab %3:s         3\i \i0\tab = ',
    {   psFractionDecimalsMix}'        1.25\i \i0\tab %0:s         2\i \i0  \fs20\super 1\nosupersub /\i0 \sub 2\nosupersub\fs24\tab = ',
    {      psFractionMoneyMix}'         \i \i0  \fs20\super 1\nosupersub /\i0 \sub 4\nosupersub\fs24\tab %2:s $       4.00\i \i0\tab = ',
    { psFractionPercentageMix}'       25\i        %%\i0\tab %4:s          \i \i0  \fs20\super 1\nosupersub /\i0 \sub 2\nosupersub\fs24\tab = '
  );

procedure TProblemClassesToTextTests.GetProblemText_ShouldCorrectlyAlign_CustomProblemOperators;
var
  List: TProblemList;
  ps: TProblemScenario;
  Align: TProblemValueAlign;
  Expected: string;
const
  TEXT_OPERATORS: TProblemTypeOperators = (
    Add: 'add'; // 3
    Subtract: 'subtract'; // 8
    Multiply: 'multiply*'; // 9
    MultiplyPercentage: 'multiplyperc'; // 12
    Divide: 'divide'; // 6
  );

  TEXT_EXPECTED_OPERATOR_TEXT:  TProblemTypeOperators = (
    Add:                '         add'; // 3
    Subtract:           '    subtract'; // 8
    Multiply:           '   multiply*'; // 9
    MultiplyPercentage: 'multiplyperc'; // 12
    Divide:             '      divide'; // 6
   );

  TEXT_EXPECTED_OPERATOR_TEXT_WH_PERCENTAGES:  TProblemTypeOperators = (
    Add:                '      add'; // 3
    Subtract:           ' subtract'; // 8
    Multiply:           'multiply*'; // 9
    MultiplyPercentage: 'multiplyperc'; // 12
    Divide:             '   divide'; // 6
   );

begin
  List := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    Align := List.GetProblemMetrics(TEXT_OPERATORS);

    // operator length is covered by another test, but just to be sure...
    CheckEquals(12, Align.iOperatorLength);

    for ps := Low(TProblemScenario) to High(TProblemScenario) do
    begin
      Expected := FormatCaptionForProblemOperator(EXPECTED_PROBLEMTEXT_TXT_LISTALLALIGNED_OPERATOR[ps], TEXT_EXPECTED_OPERATOR_TEXT);
      CheckEquals(
        Expected,
        List[Ord(ps)].GetProblemText([toIncludeEqualSign], Align, TEXT_OPERATORS),
        PROBLEM_SCENARIO_VALUES[ps]);
    end;

    TProblemScenarioUtils.RemoveProblemTypeFromList(List, ptoMultiplyPercentage);

    Align := List.GetProblemMetrics(TEXT_OPERATORS);
    // operator length is covered by another test, but just to be sure...
    CheckEquals(9, Align.iOperatorLength);


    // hack: fake percentage presence, so we can use same expected const
    Assert(not Align.bAlignPercentageStyle);
    Align.bAlignPercentageStyle := True;

    // List was decimated, so check scenarios without percentages
    for ps := psSimpleAdd to psDecimalAnswer do
    begin
      Expected := FormatCaptionForProblemOperator(EXPECTED_PROBLEMTEXT_TXT_LISTALLALIGNED_OPERATOR[ps], TEXT_EXPECTED_OPERATOR_TEXT_WH_PERCENTAGES);
      CheckEquals(
        Expected,
        List[Ord(ps)].GetProblemText([toIncludeEqualSign], Align, TEXT_OPERATORS),
        PROBLEM_SCENARIO_VALUES[ps]);
    end;

  finally
    FreeAndNil(List);
  end;
end;

procedure TProblemClassesToTextTests.GetProblemTextRTF_ShouldCorrectlyAlign_CustomProblemOperators;
var
  List: TProblemList;
  ps: TProblemScenario;
  Align: TProblemValueAlign;
  Expected: string;
const
  TEXT_OPERATORS: TProblemTypeOperators = (
    Add: 'add'; // 3
    Subtract: 'subtract'; // 8
    Multiply: 'multiply*'; // 9
    MultiplyPercentage: 'multiplyperc'; // 12
    Divide: 'divide'; // 6
  );

  TEXT_EXPECTED_OPERATOR_TEXT:  TProblemTypeOperators = (
    Add:                '         add'; // 3
    Subtract:           '    subtract'; // 8
    Multiply:           '   multiply*'; // 9
    MultiplyPercentage: 'multiplyperc'; // 12
    Divide:             '      divide'; // 6
   );

  TEXT_EXPECTED_OPERATOR_TEXT_WH_PERCENTAGES:  TProblemTypeOperators = (
    Add:                '      add'; // 3
    Subtract:           ' subtract'; // 8
    Multiply:           'multiply*'; // 9
    MultiplyPercentage: 'multiplyperc'; // 12
    Divide:             '   divide'; // 6
   );

begin
  List := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    Align := List.GetProblemMetrics(TEXT_OPERATORS);

    // operator length is covered by another test, but just to be sure...
    CheckEquals(12, Align.iOperatorLength);

    for ps := Low(TProblemScenario) to High(TProblemScenario) do
    begin
      Expected := FormatCaptionForProblemOperator(EXPECTED_PROBLEMTEXT_RTF_LISTALL_ALIGNED_OPERATOR[ps], TEXT_EXPECTED_OPERATOR_TEXT);
      CheckEquals(
        Expected,
        List[Ord(ps)].GetProblemTextRTF([toIncludeEqualSign], Align, TEXT_OPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS),
        PROBLEM_SCENARIO_VALUES[ps]);
    end;

    TProblemScenarioUtils.RemoveProblemTypeFromList(List, ptoMultiplyPercentage);
    Align := List.GetProblemMetrics(TEXT_OPERATORS);

    // operator length is covered by another test, but just to be sure...
    CheckEquals(9, Align.iOperatorLength);

    // hack: fake percentage presence, so we can use same expected const
    Assert(not Align.bAlignPercentageStyle);
    Align.bAlignPercentageStyle := True;

    // List was decimated, so check scenarios without percentages
    for ps := psSimpleAdd to psDecimalAnswer do
    begin
      Expected := FormatCaptionForProblemOperator(EXPECTED_PROBLEMTEXT_RTF_LISTALL_ALIGNED_OPERATOR[ps], TEXT_EXPECTED_OPERATOR_TEXT_WH_PERCENTAGES);
      CheckEquals(
        Expected,
        List[Ord(ps)].GetProblemTextRTF([toIncludeEqualSign], Align, TEXT_OPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS),
        PROBLEM_SCENARIO_VALUES[ps]);
    end;

  finally
    FreeAndNil(List);
  end;
end;

procedure TProblemClassesToTextTests.GetProblemText_ShouldReturnAndCorrectlyAlign_CustomProblemOperators_Units;
begin
  if INCLUDE_UNITS then
    Fail('Unit problems are not (unit)tested in combination with problem operators');

  CheckTrue(True, '');
end;

procedure TProblemClassesToTextTests.GetProblemTextRTF_ShouldReturnAndCorrectlyAlign_CustomProblemOperators_Units;
begin
  if INCLUDE_UNITS then
    Fail('Unit problems are not (unit)tested in combination with problem operators');

  CheckTrue(True, '');
end;

procedure TProblemClassesToTextTests.GetProblemText_SmokeTest_ThousandSeparators;
var
  Problem: TProblem;
  Align: TProblemValueAlign;
begin
  SetDecimalSeparator('.');
  SetThousandSeparator(',');
  // test without alignment
  InitProblemValueAlign(Align);

  Problem := TProblem.Create;
  try
    Problem.ParseFromString('1234+1234', DEFAULT_PROBLEMTYPEOPERATORS);
    CheckEquals('1234 + 1234 = ', Problem.GetProblemText([toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));
    CheckEquals('1,234 + 1,234 = ', Problem.GetProblemText([toThousandSeparator, toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));

    Problem.ParseFromString('1234.5-1000 1001|1000', DEFAULT_PROBLEMTYPEOPERATORS);
    CheckEquals('1234.5 - 1000 1001|1000 = ', Problem.GetProblemText([toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));
    CheckEquals('1,234.5 - 1,000 1,001|1,000 = ', Problem.GetProblemText([toThousandSeparator, toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));

    // numerator 1
    Problem.ParseFromString('1234.5-1000 1|1000', DEFAULT_PROBLEMTYPEOPERATORS);
    CheckTrue(Problem.pvValueB.CheckValue(vsFraction, 1000, 0, 1, 1000, 0, usNone));
    CheckEquals('1234.5 - 1000 1|1000 = ', Problem.GetProblemText([toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));
    CheckEquals('1,234.5 - 1,000 1|1,000 = ', Problem.GetProblemText([toThousandSeparator, toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));
    
    // no-value fraction
    Problem.ParseFromString('1001|1000+1234.5', DEFAULT_PROBLEMTYPEOPERATORS);
    CheckEquals('  1001|1000 + 1234.5 = ', Problem.GetProblemText([toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));
    CheckEquals('  1,001|1,000 + 1,234.5 = ', Problem.GetProblemText([toThousandSeparator, toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));

    Problem.ParseFromString('12.5*$1234.50', DEFAULT_PROBLEMTYPEOPERATORS);
    Align.bAlignMoneyStyle := True;
    CheckEquals('  12.5 x $ 1234.50 = ', Problem.GetProblemText([toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));
    CheckEquals('  12.5 x $ 1,234.50 = ', Problem.GetProblemText([toThousandSeparator, toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));

    Problem.ParseFromString('1025.5%*10', DEFAULT_PROBLEMTYPEOPERATORS);
    Align.bAlignMoneyStyle := False;
    Align.bAlignPercentageStyle := True;
    CheckEquals('1025.5% x 10  = ', Problem.GetProblemText([toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));
    CheckEquals('1,025.5% x 10  = ', Problem.GetProblemText([toThousandSeparator, toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));

  finally
    FreeAndNil(Problem);
  end;

  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
end;

procedure TProblemClassesToTextTests.GetProblemText_ThousandSeparators_AlignmentFix;
var
  List: TProblemList;
  Align: TProblemValueAlign;
begin
  SetThousandSeparator(',');

  List := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    Align := List.GetProblemMetrics(DEFAULT_PROBLEMTYPEOPERATORS);
    CheckEquals('  9999998               -         1               = ', List[Ord(psLargestValue)].GetProblemText([toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));
//              '   9,999,998                 -         1                   =   9999997                                               0<ID15103> ',

    TProblemValue.PostProcessAlignForThousandSeparator(Align);

    if INCLUDE_THOUSAND_SEPARATORS then
      CheckEquals('  9,999,998                  -           1                  = ', List[Ord(psLargestValue)].GetProblemText([toIncludeEqualSign, toThousandSeparator], Align, DEFAULT_PROBLEMTYPEOPERATORS))
    else
      // nothing should change
      CheckEquals('  9999998               -         1               = ', List[Ord(psLargestValue)].GetProblemText([toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));
  finally
    FreeAndNil(List);
  end;

  List := TProblemScenarioUtils.CreateAndPopulateProblemListNoFractions;
  try
    Align := List.GetProblemMetrics(DEFAULT_PROBLEMTYPEOPERATORS);
    CheckEquals('  9999998         -         1         = ', List[Ord(psLargestValue)].GetProblemText([toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));

    TProblemValue.PostProcessAlignForThousandSeparator(Align);
    if INCLUDE_THOUSAND_SEPARATORS then
      CheckEquals('  9,999,998         -           1         = ', List[Ord(psLargestValue)].GetProblemText([toIncludeEqualSign, toThousandSeparator], Align, DEFAULT_PROBLEMTYPEOPERATORS))
    else
      // nothing should change
      CheckEquals('  9999998         -         1         = ', List[Ord(psLargestValue)].GetProblemText([toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS));
  finally
    FreeAndNil(List);
  end;
  
end;

procedure TProblemClassesToTextTests.GetProblemTextRTF_SmokeTest_ThousandSeparators;
var
  Problem: TProblem;
  Align: TProblemValueAlign;
begin
  SetDecimalSeparator('.');
  SetThousandSeparator(',');
  // test without alignment
  InitProblemValueAlign(Align);

  CheckEquals('\i \i0 \tab ', STUB_PROBLEMVALUE_RTF_TAGS.sAfterValueBefUnit + STUB_PROBLEMVALUE_RTF_TAGS.sAfterValue + STUB_PROBLEMVALUE_RTF_TAGS.sAfterProblemText);

  Problem := TProblem.Create;
  try
    Problem.ParseFromString('1234+1234', DEFAULT_PROBLEMTYPEOPERATORS);
    CheckEquals('1234\i \i0\tab + 1234\i \i0\tab = ', Problem.GetProblemTextRTF([toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));
    CheckEquals('1,234\i \i0\tab + 1,234\i \i0\tab = ', Problem.GetProblemTextRTF([toThousandSeparator, toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));

    Problem.ParseFromString('1234.5-1000 1001|1000', DEFAULT_PROBLEMTYPEOPERATORS);
    CheckEquals('1234.5\i \i0\tab - 1000\i \i0  \fs20\super 1001\nosupersub /\i0 \sub 1000\nosupersub\fs24\tab = ', Problem.GetProblemTextRTF([toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));
    CheckEquals('1,234.5\i \i0\tab - 1,000\i \i0  \fs20\super 1,001\nosupersub /\i0 \sub 1,000\nosupersub\fs24\tab = ', Problem.GetProblemTextRTF([toThousandSeparator, toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));

    // no-value fraction
    Problem.ParseFromString('1001|1000+1234.5', DEFAULT_PROBLEMTYPEOPERATORS);
    CheckEquals(' \i \i0  \fs20\super 1001\nosupersub /\i0 \sub 1000\nosupersub\fs24\tab + 1234.5\i \i0\tab = ', Problem.GetProblemTextRTF([toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));
    CheckEquals(' \i \i0  \fs20\super 1,001\nosupersub /\i0 \sub 1,000\nosupersub\fs24\tab + 1,234.5\i \i0\tab = ', Problem.GetProblemTextRTF([toThousandSeparator, toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));

    // 1 numerator
    Problem.ParseFromString('1234.5-1000 1|1000', DEFAULT_PROBLEMTYPEOPERATORS);
    CheckTrue(Problem.pvValueB.CheckValue(vsFraction, 1000, 0, 1, 1000, 0, usNone));
    CheckEquals('1234.5\i \i0\tab - 1000\i \i0  \fs20\super 1\nosupersub /\i0 \sub 1000\nosupersub\fs24\tab = ', Problem.GetProblemTextRTF([toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));
    CheckEquals('1,234.5\i \i0\tab - 1,000\i \i0  \fs20\super 1\nosupersub /\i0 \sub 1,000\nosupersub\fs24\tab = ', Problem.GetProblemTextRTF([toThousandSeparator, toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));

    Problem.ParseFromString('12.5*$1234.50', DEFAULT_PROBLEMTYPEOPERATORS);
    Align.bAlignMoneyStyle := True;
    CheckEquals('  12.5\i \i0\tab x $ 1234.50\i \i0\tab = ', Problem.GetProblemTextRTF([toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));
    CheckEquals('  12.5\i \i0\tab x $ 1,234.50\i \i0\tab = ', Problem.GetProblemTextRTF([toThousandSeparator, toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));

    Problem.ParseFromString('1025.5%*10', DEFAULT_PROBLEMTYPEOPERATORS);
    Align.bAlignMoneyStyle := False;
    Align.bAlignPercentageStyle := True;
    CheckEquals('1025.5\i %\i0\tab x 10\i \i0\tab = ', Problem.GetProblemTextRTF([toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));
    CheckEquals('1,025.5\i %\i0\tab x 10\i \i0\tab = ', Problem.GetProblemTextRTF([toThousandSeparator, toDisplaySymbol, toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS));

  finally
    FreeAndNil(Problem);
  end;

  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
end;

const
  EXPECTED_PROBLEMTEXT_TXT_LISTALLALIGNED_V420: array[TProblemScenario] of string = (
    {             psSimpleAdd}'        1               +         2               = ',
    {        psSimpleSubtract}'        2               -         1               = ',
    {        psSimpleMultiply}'        2               x         3               = ',
    {          psSimpleDivide}'        4               :         2               = ',
    {          psLargestValue}'  9999998               -         1               = ',
    {              psDecimals}'        1.2             +         3.4             = ',
    {      psDecimalsSmallest}'        1.000002        +         3.000004        = ',
    {         psDecimalAnswer}'        3               :      1000               = ',
    {            psPercentage}'       45             % x       100               = ',
    {                 psMoney}'$       1.20            + $       3.40            = ',
    {       psMoneyPercentage}'       25             % x $       5.00            = ',
    {   psEqualSimpleFraction}'        1       1|   5  +         2       1|   5  = ',
    {  psUnsimplifiedFraction}'        1       2|   8  +         2       2|   8  = ',
    { psUnequalSimpleFraction}'        1       1|   2  +         1       1|   3  = ',
    {      psFractionLargeDen}'        1       3| 500  +         2     999|1000  = ',
    {      psFractionLargeNum}'        1 9999998|1000  +         2 9999999|1000  = ',
    {      psFractionNoValues}'                1|   4  +                 1|   3  = ',
    {psDivisionFractionAnswer}'        1               :         3               = ',
    {   psFractionDecimalsMix}'        1.25            +         2       1|   2  = ',
    {      psFractionMoneyMix}'                1|   4  x $       4.00            = ',
    { psFractionPercentageMix}'       25             % x                 1|   2  = '
  );

const
  EXPECTED_PROBLEMTEXT_TXT_NOFRACTIONSALIGNED_V420: array[TProblemScenarioNoFractions] of string = (
    {             psSimpleAdd}'        1         +         2         = ',
    {        psSimpleSubtract}'        2         -         1         = ',
    {        psSimpleMultiply}'        2         x         3         = ',
    {          psSimpleDivide}'        4         :         2         = ',
    {          psLargestValue}'  9999998         -         1         = ',
    {              psDecimals}'        1.2       +         3.4       = ',
    {      psDecimalsSmallest}'        1.000002  +         3.000004  = ',
    {         psDecimalAnswer}'        3         :      1000         = ',
    {            psPercentage}'       45       % x       100         = ',
    {                 psMoney}'$       1.20      + $       3.40      = ',
    {       psMoneyPercentage}'       25       % x $       5.00      = '
  );

const
  EXPECTED_PROBLEMTEXT_RTF_LISTALL_ALIGNED_V420: array[TProblemScenario] of string = (
    {             psSimpleAdd}'        1\i \i0\tab +         2\i \i0\tab = ',
    {        psSimpleSubtract}'        2\i \i0\tab -         1\i \i0\tab = ',
    {        psSimpleMultiply}'        2\i \i0\tab x         3\i \i0\tab = ',
    {          psSimpleDivide}'        4\i \i0\tab :         2\i \i0\tab = ',
    {          psLargestValue}'  9999998\i \i0\tab -         1\i \i0\tab = ',
    {              psDecimals}'        1.2\i \i0\tab +         3.4\i \i0\tab = ',
    {      psDecimalsSmallest}'        1.000002\i \i0\tab +         3.000004\i \i0\tab = ',
    {         psDecimalAnswer}'        3\i \i0\tab :      1000\i \i0\tab = ',
    {            psPercentage}'       45\i        %\i0\tab x       100\i \i0\tab = ',
    {                 psMoney}'$       1.20\i \i0\tab + $       3.40\i \i0\tab = ',
    {       psMoneyPercentage}'       25\i        %\i0\tab x $       5.00\i \i0\tab = ',
    {   psEqualSimpleFraction}'        1\i \i0  \fs20\super 1\nosupersub /\i0 \sub 5\nosupersub\fs24\tab +         2\i \i0  \fs20\super 1\nosupersub /\i0 \sub 5\nosupersub\fs24\tab = ',
    {  psUnsimplifiedFraction}'        1\i \i0  \fs20\super 2\nosupersub /\i0 \sub 8\nosupersub\fs24\tab +         2\i \i0  \fs20\super 2\nosupersub /\i0 \sub 8\nosupersub\fs24\tab = ',
    { psUnequalSimpleFraction}'        1\i \i0  \fs20\super 1\nosupersub /\i0 \sub 2\nosupersub\fs24\tab +         1\i \i0  \fs20\super 1\nosupersub /\i0 \sub 3\nosupersub\fs24\tab = ',
    {      psFractionLargeDen}'        1\i \i0  \fs20\super 3\nosupersub /\i0 \sub 500\nosupersub\fs24\tab +         2\i \i0  \fs20\super 999\nosupersub /\i0 \sub 1000\nosupersub\fs24\tab = ',
    {      psFractionLargeNum}'        1\i \i0  \fs20\super 9999998\nosupersub /\i0 \sub 1000\nosupersub\fs24\tab +         2\i \i0  \fs20\super 9999999\nosupersub /\i0 \sub 1000\nosupersub\fs24\tab = ',
    {      psFractionNoValues}'         \i \i0  \fs20\super 1\nosupersub /\i0 \sub 4\nosupersub\fs24\tab +          \i \i0  \fs20\super 1\nosupersub /\i0 \sub 3\nosupersub\fs24\tab = ',
    {psDivisionFractionAnswer}'        1\i \i0\tab :         3\i \i0\tab = ',
    {   psFractionDecimalsMix}'        1.25\i \i0\tab +         2\i \i0  \fs20\super 1\nosupersub /\i0 \sub 2\nosupersub\fs24\tab = ',
    {      psFractionMoneyMix}'         \i \i0  \fs20\super 1\nosupersub /\i0 \sub 4\nosupersub\fs24\tab x $       4.00\i \i0\tab = ',
    { psFractionPercentageMix}'       25\i        %\i0\tab x          \i \i0  \fs20\super 1\nosupersub /\i0 \sub 2\nosupersub\fs24\tab = '
  );

const
  EXPECTED_PROBLEMTEXT_RTF_NOFRACTIONS_ALIGNED_V420: array[TProblemScenarioNoFractions] of string = (
    {             psSimpleAdd}'        1\i \i0\tab +         2\i \i0\tab = ',
    {        psSimpleSubtract}'        2\i \i0\tab -         1\i \i0\tab = ',
    {        psSimpleMultiply}'        2\i \i0\tab x         3\i \i0\tab = ',
    {          psSimpleDivide}'        4\i \i0\tab :         2\i \i0\tab = ',
    {          psLargestValue}'  9999998\i \i0\tab -         1\i \i0\tab = ',
    {              psDecimals}'        1.2\i \i0\tab +         3.4\i \i0\tab = ',
    {      psDecimalsSmallest}'        1.000002\i \i0\tab +         3.000004\i \i0\tab = ',
    {         psDecimalAnswer}'        3\i \i0\tab :      1000\i \i0\tab = ',
    {            psPercentage}'       45\i        %\i0\tab x       100\i \i0\tab = ',
    {                 psMoney}'$       1.20\i \i0\tab + $       3.40\i \i0\tab = ',
    {       psMoneyPercentage}'       25\i        %\i0\tab x $       5.00\i \i0\tab = '
  );

procedure TProblemClassesToTextTests.GetProblemText_DefaultOperators_ShouldBeEqualToV420;
var
  List: TProblemList;
  ps: TProblemScenario;
  Align: TProblemValueAlign;
begin
  List := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    Align := List.GetProblemMetrics(DEFAULT_PROBLEMTYPEOPERATORS);

    for ps := Low(TProblemScenario) to High(TProblemScenario) do
      CheckEquals(EXPECTED_PROBLEMTEXT_TXT_LISTALLALIGNED_V420[ps],
        List[Ord(ps)].GetProblemText([toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS),
        PROBLEM_SCENARIO_VALUES[ps]);

    FreeAndNil(List);
    List := TProblemScenarioUtils.CreateAndPopulateProblemListNoFractions;
    Align := List.GetProblemMetrics(DEFAULT_PROBLEMTYPEOPERATORS);

    for ps := Low(TProblemScenarioNoFractions) to High(TProblemScenarioNoFractions) do
      CheckEquals(EXPECTED_PROBLEMTEXT_TXT_NOFRACTIONSALIGNED_V420[ps],
        // assume Ord() returns correct index of List
        List[Ord(ps)].GetProblemText([toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS),
        PROBLEM_SCENARIO_VALUES[ps]);

  finally
    FreeAndNil(List);
  end;
end;

procedure TProblemClassesToTextTests.GetProblemTextRTF_DefaultOperators_ShouldBeEqualToV420;
var
  List: TProblemList;
  ps: TProblemScenario;
  Align: TProblemValueAlign;
begin
  List := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    Align := List.GetProblemMetrics(DEFAULT_PROBLEMTYPEOPERATORS);

    for ps := Low(TProblemScenario) to High(TProblemScenario) do
      CheckEquals(EXPECTED_PROBLEMTEXT_RTF_LISTALL_ALIGNED_V420[ps],
        List[Ord(ps)].GetProblemTextRTF([toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS),
        PROBLEM_SCENARIO_VALUES[ps]);

    FreeAndNil(List);
    List := TProblemScenarioUtils.CreateAndPopulateProblemListNoFractions;
    Align := List.GetProblemMetrics(DEFAULT_PROBLEMTYPEOPERATORS);

    for ps := Low(TProblemScenarioNoFractions) to High(TProblemScenarioNoFractions) do
      CheckEquals(EXPECTED_PROBLEMTEXT_RTF_NOFRACTIONS_ALIGNED_V420[ps],
        // assume Ord() returns correct index of List
        List[Ord(ps)].GetProblemTextRTF([toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS),
        PROBLEM_SCENARIO_VALUES[ps]);

  finally
    FreeAndNil(List);
  end;
end;

procedure TProblemClassesToTextTests.Debug_GenerateCodeFor_ProblemScenarios_CustomOperators;
var
  ps: TProblemScenario;
  Output: TStringList;
  ProblemList: TProblemList;
  Align: TProblemValueAlign;
  NewLine: string;
const
  FORMAT_ARGUMENT_STANDIN_OPERATORS: TProblemTypeOperators = (
    Add: '[percentagesymbol]0:s';
    Subtract: '[percentagesymbol]1:s';
    Multiply: '[percentagesymbol]2:s';
    MultiplyPercentage: '[percentagesymbol]4:s';
    Divide: '[percentagesymbol]3:s';
  );

  OPERATORS_FORALIGNONLY: TProblemTypeOperators = (
    Add: '%0:s';
    Subtract: '%1:s';
    Multiply: '%2:s';
    MultiplyPercentage: '%4:s';
    Divide: '%3:s';
  );

  procedure _PostProcessNewLine;
  begin
    NewLine := StringReplace(NewLine, '%', '%%', [rfReplaceAll]);
    NewLine := StringReplace(NewLine, '[percentagesymbol]', '%', [rfReplaceAll]);
  end;

begin
  Output := TStringList.Create;
  ProblemList := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    Align := ProblemList.GetProblemMetrics(OPERATORS_FORALIGNONLY);

    Output.Add('const');
    Output.Add('  EXPECTED_PROBLEMTEXT_TXT_LISTALLALIGNED_OPERATOR: array[TProblemScenario] of string = (');
    for ps := Low(TProblemScenario) to High(TProblemScenario) do
    begin
      NewLine := ProblemList[Ord(ps)].GetProblemText([toIncludeEqualSign], Align, FORMAT_ARGUMENT_STANDIN_OPERATORS);
      _PostProcessNewLine;

       Output.Add(Format('    {%24s}''%s'',',
          [GetEnumName(TypeInfo(TProblemScenario), Ord(ps)), NewLine]
          ));
    end;
    Output.Add('  );');
    Output.Add('');

    Output.Add('const');
    Output.Add('  EXPECTED_PROBLEMTEXT_RTF_LISTALL_ALIGNED_OPERATOR: array[TProblemScenario] of string = (');
    for ps := Low(TProblemScenario) to High(TProblemScenario) do
    begin
      NewLine := ProblemList[Ord(ps)].GetProblemTextRTF([toIncludeEqualSign], Align, FORMAT_ARGUMENT_STANDIN_OPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS);
      _PostProcessNewLine;

       Output.Add(Format('    {%24s}''%s'',',
          [GetEnumName(TypeInfo(TProblemScenario), Ord(ps)), NewLine]
          )
          );
    end;
    Output.Add('  );');
    Output.Add('');

    // supposed to fail
    CheckEquals('Code generated by TProblemClassesTests.Debug_GenerateCodeFor_ProblemScenarios_CustomOperators', Output.Text);
  finally
    FreeAndNil(Output);
    FreeAndNil(ProblemList);
  end;
end;

procedure TProblemClassesToTextTests.Debug_GenerateCodeFor_ProblemScenarios_V420Compatibility;
var
  ps: TProblemScenario;
  Output: TStringList;
  ProblemList: TProblemList;
  Align: TProblemValueAlign;
begin

  Output := TStringList.Create;
  ProblemList := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    Align := ProblemList.GetProblemMetrics(DEFAULT_PROBLEMTYPEOPERATORS);

    Output.Add('const');
    Output.Add('  EXPECTED_PROBLEMTEXT_TXT_LISTALLALIGNED_V420: array[TProblemScenario] of string = (');
    for ps := Low(TProblemScenario) to High(TProblemScenario) do
    begin
       Output.Add(Format('    {%24s}''%s'',',
          [GetEnumName(TypeInfo(TProblemScenario), Ord(ps)),
          ProblemList[Ord(ps)].GetProblemText([toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS)]
          )
          );
    end;
    Output.Add('  );');
    Output.Add('');

    FreeAndNil(ProblemList);
    ProblemList := TProblemScenarioUtils.CreateAndPopulateProblemListNoFractions;
    Align := ProblemList.GetProblemMetrics(DEFAULT_PROBLEMTYPEOPERATORS);

    Output.Add('const');
    Output.Add('  EXPECTED_PROBLEMTEXT_TXT_NOFRACTIONSALIGNED_V420: array[TProblemScenarioNoFractions] of string = (');
    for ps := Low(TProblemScenarioNoFractions) to High(TProblemScenarioNoFractions) do
    begin
       Output.Add(Format('    {%24s}''%s'',',
          [GetEnumName(TypeInfo(TProblemScenario), Ord(ps)),
          ProblemList[Ord(ps)].GetProblemText([toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS)]
          )
          );
    end;
    Output.Add('  );');
    Output.Add('');

    FreeAndNil(ProblemList);
    ProblemList := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
    Align := ProblemList.GetProblemMetrics(DEFAULT_PROBLEMTYPEOPERATORS);

    Output.Add('const');
    Output.Add('  EXPECTED_PROBLEMTEXT_RTF_LISTALL_ALIGNED_V420: array[TProblemScenario] of string = (');
    for ps := Low(TProblemScenario) to High(TProblemScenario) do
    begin
       Output.Add(Format('    {%24s}''%s'',',
          [GetEnumName(TypeInfo(TProblemScenario), Ord(ps)),
          ProblemList[Ord(ps)].GetProblemTextRTF([toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS)]
          )
          );
    end;
    Output.Add('  );');
    Output.Add('');


    FreeAndNil(ProblemList);
    ProblemList := TProblemScenarioUtils.CreateAndPopulateProblemListNoFractions;
    Align := ProblemList.GetProblemMetrics(DEFAULT_PROBLEMTYPEOPERATORS);

    Output.Add('const');
    Output.Add('  EXPECTED_PROBLEMTEXT_RTF_NOFRACTIONS_ALIGNED_V420: array[TProblemScenarioNoFractions] of string = (');
    for ps := Low(TProblemScenarioNoFractions) to High(TProblemScenarioNoFractions) do
    begin
       Output.Add(Format('    {%24s}''%s'',',
          [GetEnumName(TypeInfo(TProblemScenario), Ord(ps)),
          ProblemList[Ord(ps)].GetProblemTextRTF([toIncludeEqualSign], Align, DEFAULT_PROBLEMTYPEOPERATORS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS, STUB_PROBLEMVALUE_RTF_TAGS)]
          )
          );
    end;
    Output.Add('  );');
    Output.Add('');

    // supposed to fail
    CheckEquals('Code generated by TProblemClassesTests.Debug_GenerateCodeFor_ProblemScenarios_V420Compatibility', Output.Text);
  finally
    FreeAndNil(Output);
    FreeAndNil(ProblemList);
  end;
end;

procedure TProblemClassesToTextTests.GetAsSimpleText_ShouldReturn_NonAlignedText;
var
  List: TProblemList;
  ps: TProblemScenario;
const
  EXPECTED_PROBLEMTEXTINSESSION: array[TProblemScenario] of string = (
    {             psSimpleAdd}'1 + 2 = ',
    {        psSimpleSubtract}'2 - 1 = ',
    {        psSimpleMultiply}'2 x 3 = ',
    {          psSimpleDivide}'4 : 2 = ',
    {          psLargestValue}'9999998 - 1 = ',
    {              psDecimals}'1.2 + 3.4 = ',
    {      psDecimalsSmallest}'1.000002 + 3.000004 = ',
    {         psDecimalAnswer}'3 : 1000 = ',
    {            psPercentage}'45% x 100 = ',
    {                 psMoney}'$ 1.20 + $ 3.40 = ',
    {       psMoneyPercentage}'25% x $ 5.00 = ',
    {   psEqualSimpleFraction}'1 1|5 + 2 1|5 = ',
    {  psUnsimplifiedFraction}'1 2|8 + 2 2|8 = ',
    { psUnequalSimpleFraction}'1 1|2 + 1 1|3 = ',
    {      psFractionLargeDen}'1 3|500 + 2 999|1000 = ',
    {      psFractionLargeNum}'1 9999998|1000 + 2 9999999|1000 = ',
    {      psFractionNoValues}'1|4 + 1|3 = ',
    {psDivisionFractionAnswer}'1 : 3 = ',
    {   psFractionDecimalsMix}'1.25 + 2 1|2 = ',
    {      psFractionMoneyMix}'1|4 x $ 4.00 = ',
    { psFractionPercentageMix}'25% x 1|2 = '
  );
begin
  List := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    for ps := Low(TProblemScenario) to High(TProblemScenario) do
    begin
      CheckEquals(
        EXPECTED_PROBLEMTEXTINSESSION[ps],
        List[Ord(ps)].GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS)
        );
    end;
  finally
    FreeAndNil(List);
  end;
end;

procedure TProblemClassesToTextTests.GetAsSimpleText_ShouldReturn_NonAlignedText_EdgeCases;
var
  Problem: TProblem;
begin
  Problem := TProblem.Create;
  try
    Problem.ParseFromString('1|2 + 999|1000 = ', DEFAULT_PROBLEMTYPEOPERATORS);
    CheckNotEquals('  1|   2 + 999|1000 = ', Problem.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));
    CheckEquals('1|2 + 999|1000 = ', Problem.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

    Problem.ParseFromString('1 + 0.123456 = ', DEFAULT_PROBLEMTYPEOPERATORS);
    CheckNotEquals('1        + 0.123456 = ', Problem.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));
    CheckEquals('1 + 0.123456 = ', Problem.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

    Problem.ParseFromString('1000 + 0.123 = ', DEFAULT_PROBLEMTYPEOPERATORS);
    CheckNotEquals('1000     +   0.123 = ', Problem.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));
    CheckEquals('1000 + 0.123 = ', Problem.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

    Problem.ParseFromString('$1.05 + $10000.25 = ', DEFAULT_PROBLEMTYPEOPERATORS);
    CheckNotEquals('$     1.05 + $ 10000.25 = ', Problem.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));
    CheckEquals('$ 1.05 + $ 10000.25 = ', Problem.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

    Problem.ParseFromString('0.001% x 1234 = ', DEFAULT_PROBLEMTYPEOPERATORS);
    CheckNotEquals('   0.001% x 1234     = ', Problem.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));
    CheckEquals('0.001% x 1234 = ', Problem.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));
  finally
    FreeAndNil(Problem);
  end;
end;

{ TProblemListTests }

procedure TProblemListTests.SetUp;
begin
  inherited;

  FList := TProblemList.Create;
  FProblemValueA := TProblemValue.Create;
  FProblemValueB := TProblemValue.Create;
end;

procedure TProblemListTests.TearDown;
begin
  FreeAndNil(FList);
  FreeAndNil(FProblemValueA);
  FreeAndNil(FProblemValueB);

  inherited;
end;

procedure TProblemListTests.CreateAndAddNewItem_ValidValues_ItemShouldBeCreatedAndAdded;
begin
  Assert(FList.Count = 0);

  FProblemValueA.ParseFromString('3');
  FProblemValueB.ParseFromString('4');
  // add 3+4 -> valid
  FList.CreateAndAddNewItem(PT_ADD, FProblemValueA, FProblemValueB);

  CheckEquals(1, FList.Count, 'Valid problem should be added');
end;

procedure TProblemListTests.CreateAndAddNewItem_InvalidValues_ShouldBeIgnoredAndNotBeAdded;
var
  Problem: TProblem;
begin
  Problem := TProblem.Create;
  try
    Problem.iProblemType := PT_ADD;
    Problem.pvValueA.ParseFromString('9999998');
    Problem.pvValueB.ParseFromString('9999998');

    Assert(not Problem.IsValid);
  finally
    FreeAndNil(Problem);
  end;

  Assert(FList.Count = 0);

  FProblemValueA.ParseFromString('9999998');
  FProblemValueB.ParseFromString('9999998');
  // add 9999998+9999998 -> invalid
  FList.CreateAndAddNewItem(PT_ADD, FProblemValueA, FProblemValueB);

  // invalid problem should not be added
  CheckEquals(0, FList.Count);
end;

procedure TProblemListTests.PostProcessStrings_ShouldConvert_OperatorsCorrectly;
const
  CUSTOM_OPERATORS: TProblemTypeOperators = (
    Add: 'add';
    Subtract: 'subtract';
    Multiply: 'multiply';
    MultiplyPercentage: 'multiplyperc';
    Divide: 'divide';
  );
var
  ProblemsAsStrings: TStrings;
  i: Integer;
begin
  FreeAndNil(FList);
  FList := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  ProblemsAsStrings := TProblemScenarioUtils.CreateAndPopulateProblemListAllAsStrings(CUSTOM_OPERATORS);
  try
    FList.PostProcessStrings(ProblemsAsStrings, CUSTOM_OPERATORS);

    Assert(FList.Count = ProblemsAsStrings.Count);

    for i := 0 to FList.Count - 1 do
      CheckEquals(
        {expected}FList[i].GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS),
        {actual}ProblemsAsStrings[i]
        );
  finally
    FreeAndNil(ProblemsAsStrings);
    // FList is freed by TearDown
  end;
end;

procedure TProblemListTests.PostProcessStrings_ShouldIgnore_InvalidLines;
var
  ProblemsAsStrings: TStringList;
begin
  ProblemsAsStrings := TStringList.Create;
  try
    ProblemsAsStrings.Add('1 +');
    ProblemsAsStrings.Add('- 2');
    ProblemsAsStrings.Add('3abc');
    ProblemsAsStrings.Add('// 4def');
    ProblemsAsStrings.Add('9999995+9999996'); // invalid values
    ProblemsAsStrings.Add('7+8'); // valid
    ProblemsAsStrings.Add('//9+gh');

    FList.PostProcessStrings(ProblemsAsStrings, DEFAULT_PROBLEMTYPEOPERATORS);

    // class method, so FList was not changed
    CheckEquals(0, FList.Count);

    CheckEquals(7, ProblemsAsStrings.Count);

    CheckEquals('// 1 +', ProblemsAsStrings[0]);
    CheckEquals('// - 2', ProblemsAsStrings[1]);
    CheckEquals('// 3abc', ProblemsAsStrings[2]);
    CheckEquals('// 4def', ProblemsAsStrings[3]);
    CheckEquals('// 9999995+9999996', ProblemsAsStrings[4]);
    CheckEquals('7 + 8 = ', ProblemsAsStrings[5]);
    CheckEquals('//9+gh', ProblemsAsStrings[6]);
  finally
    FreeAndNil(ProblemsAsStrings);
  end;
end;

procedure TProblemListTests.PostProcessStrings_ShouldConvert_CurrencyStringToDefault;
var
  ProblemsAsStrings: TStringList;
begin
  SetCurrencyString('EUR');

  ProblemsAsStrings := TStringList.Create;
  try
    ProblemsAsStrings.Add('EUR1 + EUR2 = ');
    ProblemsAsStrings.Add('EUR4 - EUR3 = ');
    ProblemsAsStrings.Add('1|2 * EUR5 = ');

    FList.PostProcessStrings(ProblemsAsStrings, DEFAULT_PROBLEMTYPEOPERATORS);

    // class method, so FList was not changed
    CheckEquals(0, FList.Count);

    CheckEquals(3, ProblemsAsStrings.Count);

    CheckEquals('$ 1.00 + $ 2.00 = ', ProblemsAsStrings[0]);
    CheckEquals('$ 4.00 - $ 3.00 = ', ProblemsAsStrings[1]);
    CheckEquals('1|2 x $ 5.00 = ', ProblemsAsStrings[2]);
  finally
    FreeAndNil(ProblemsAsStrings);
  end;

  Assert(Self is TBaseProblemTestCase, 'CurrencyString must be restored by TestSuite');
end;

procedure TProblemListTests.PostProcessStrings_ShouldConvert_CurrencyDecimalsAndPositionToDefault;
var
  ProblemsAsStrings: TStringList;
begin
  SetCurrencyDecimals(1);
  SetCurrencyFormat(CURRENCYSYMBOL_BEHIND_NOSPACE);
  SetDecimalSeparator(',');

  ProblemsAsStrings := TStringList.Create;
  try
    ProblemsAsStrings.Add('1,0$ + 2,0$ = ');
    ProblemsAsStrings.Add('4,0$ - 3,0$ = ');
    ProblemsAsStrings.Add('1|2 * 5,0$ = ');
    ProblemsAsStrings.Add('7,8 - 1,234567 = ');

    FList.PostProcessStrings(ProblemsAsStrings, DEFAULT_PROBLEMTYPEOPERATORS);

    // class method, so FList was not changed
    CheckEquals(0, FList.Count);

    CheckEquals(4, ProblemsAsStrings.Count);

    // should be $ beforespace despite custom setting
    CheckEquals('$ 1.00 + $ 2.00 = ', ProblemsAsStrings[0]);
    CheckEquals('$ 4.00 - $ 3.00 = ', ProblemsAsStrings[1]);
    CheckEquals('1|2 x $ 5.00 = ', ProblemsAsStrings[2]);
    CheckEquals('7.8 - 1.234567 = ', ProblemsAsStrings[3]);
  finally
    FreeAndNil(ProblemsAsStrings);
  end;

  Assert(Self is TBaseProblemTestCase, 'CurrencyString must be restored by TestSuite');
end;

procedure TProblemListTests.PostProcessStrings_ShouldRemove_ThousandSeparators;
var
  ProblemsAsStrings: TStringList;
begin
  SetCurrencyString('EUR');
  SetCurrencyDecimals(1);
  SetCurrencyFormat(CURRENCYSYMBOL_BEHIND_NOSPACE);
  SetDecimalSeparator(DEFAULT_DECIMALSEPARATOR);
  SetThousandSeparator(',');

  ProblemsAsStrings := TStringList.Create;
  try
    Assert(DEFAULT_DECIMALSEPARATOR = '.');

    // make sure the method actually has something to do
    ProblemsAsStrings.Add('1,000,000 + 1,000,000 = ');
    ProblemsAsStrings.Add('1,000.123 + 1,000.123 = ');

    Assert(Pos(',', ProblemsAsStrings.Text) > 0);

    FList.PostProcessStrings(ProblemsAsStrings, DEFAULT_PROBLEMTYPEOPERATORS);

    // all thousand separators should be removed (important when saving problems as text in Problem Editor)
    if INCLUDE_THOUSAND_SEPARATORS then
      CheckEquals(0, Pos(',', ProblemsAsStrings.Text))
    else
    begin
      // no thousand separators, problems are invalid, skip test
      Assert(not pv.ParseFromString('1,000,000 + 1,000,000 = '));
      CheckTrue(True, 'skip this test');
    end;
  finally
    FreeAndNil(ProblemsAsStrings);
  end;

  Assert(Self is TBaseProblemTestCase, 'CurrencyString must be restored by TestSuite');
end;

procedure TProblemListTests.PostProcessStrings_ShouldRestore_FormatSettings;
var
  ProblemsAsStrings: TStringList;
begin
  SetCurrencyString('EUR');
  SetCurrencyDecimals(1);
  SetCurrencyFormat(CURRENCYSYMBOL_BEHIND_NOSPACE);
  SetDecimalSeparator(',');

  Assert(not SameText(ProblemValueTypes.CurrencyString, DEFAULT_CURRENCYSTRING));
  Assert(CurrencyDecimals <> DEFAULT_CURRENCYDECIMALS);
  Assert(CurrencyFormat <> DEFAULT_CURRENCYFORMAT);
  Assert(not SameText(DecimalSeparator, DEFAULT_DECIMALSEPARATOR));

  ProblemsAsStrings := TStringList.Create;
  try
    // make sure the method actually has something to do
    ProblemsAsStrings.Add('1 + 2 = ');

    FList.PostProcessStrings(ProblemsAsStrings, DEFAULT_PROBLEMTYPEOPERATORS);
  finally
    FreeAndNil(ProblemsAsStrings);
  end;

  // test to see if the original formatsettings are restored
  CheckEquals('EUR', CurrencyString);
  CheckEquals(1, CurrencyDecimals);
  CheckEquals(CURRENCYSYMBOL_BEHIND_NOSPACE, CurrencyFormat);
  CheckEquals(',', DecimalSeparator);

  Assert(Self is TBaseProblemTestCase, 'TearDown should restore formatsettings')
end;

procedure TProblemListTests.GetHighestOperatorLength_ShouldReturn_CorrectLength;
const
  DUMMY_OPERATOR = 'abcdef';
var
  Operators: TProblemTypeOperators;
  Problem: TProblem;

  procedure _Check;
  begin
    CheckEquals(1, TProblemList.GetHighestOperatorLength(Problem, {ACurrentOperatorLength=}1, DEFAULT_PROBLEMTYPEOPERATORS));
    CheckEquals(2, TProblemList.GetHighestOperatorLength(Problem, {ACurrentOperatorLength=}2, DEFAULT_PROBLEMTYPEOPERATORS));
    CheckEquals(5, TProblemList.GetHighestOperatorLength(Problem, {ACurrentOperatorLength=}5, DEFAULT_PROBLEMTYPEOPERATORS));

    CheckEquals(Length(DUMMY_OPERATOR), TProblemList.GetHighestOperatorLength(Problem, {ACurrentOperatorLength=}1, Operators));
    CheckEquals(Length(DUMMY_OPERATOR), TProblemList.GetHighestOperatorLength(Problem, {ACurrentOperatorLength=}2, Operators));
    CheckEquals(9, TProblemList.GetHighestOperatorLength(Problem, {ACurrentOperatorLength=}9, Operators));
  end;

begin
  Problem := TProblem.Create;
  try
    Problem.ParseFromString('1+2', DEFAULT_PROBLEMTYPEOPERATORS);
    Operators := DEFAULT_PROBLEMTYPEOPERATORS;
    Operators.Add := DUMMY_OPERATOR; // length=6
    _Check;

    Problem.ParseFromString('2-1', DEFAULT_PROBLEMTYPEOPERATORS);
    Operators := DEFAULT_PROBLEMTYPEOPERATORS;
    Operators.Subtract := DUMMY_OPERATOR; // length=6
    _Check;

    Problem.ParseFromString('2*2', DEFAULT_PROBLEMTYPEOPERATORS);
    Operators := DEFAULT_PROBLEMTYPEOPERATORS;
    Operators.Multiply := DUMMY_OPERATOR; // length=6
    _Check;

    Problem.ParseFromString('2%*2', DEFAULT_PROBLEMTYPEOPERATORS);
    Operators := DEFAULT_PROBLEMTYPEOPERATORS;
    Operators.MultiplyPercentage := DUMMY_OPERATOR; // length=6
    _Check;

    Problem.ParseFromString('4/2', DEFAULT_PROBLEMTYPEOPERATORS);
    Operators := DEFAULT_PROBLEMTYPEOPERATORS;
    Operators.Divide := DUMMY_OPERATOR; // length=6
    _Check;

  finally
    FreeAndNil(Problem);
  end;
end;

procedure TProblemListTests.ParseProblemsFromStrings_ShouldGetProblems_WithCustomOperators;
const
  VALID_TEXT_OPERATORS_STUB: TProblemTypeOperators = (
    Add: 'add';
    Subtract: 'subtract';
    Multiply: 'multiply';
    MultiplyPercentage: 'multiply';
    Divide: 'divide';
  );
  STUB_CUSTOM_PROBLEMS_TEXT = '1 add 2 =' + CRLF + '2 subtract 1 =' + CRLF + '2 multiply 2= ' + CRLF
    + '20% multiply 10 = ' + CRLF + '4 divide 2 =';
  STUB_CUSTOM_PROBLEMS_DEFAULTOPERATORS = '1 + 2 =' + CRLF + '2 - 1 =' + CRLF + '2 * 2= ' + CRLF
    + '20% * 10 = ' + CRLF + '4 : 2 =';
var
  CustomProblems: TStringList;
begin
  CustomProblems := TStringList.Create;
  try
    CustomProblems.Text := STUB_CUSTOM_PROBLEMS_DEFAULTOPERATORS;
    FList.ParseProblemsFromStrings(CustomProblems, DEFAULT_PROBLEMTYPEOPERATORS);
    CheckEquals(5, FList.Count);

    FList.Clear;
    CustomProblems.Text := STUB_CUSTOM_PROBLEMS_TEXT;
    FList.ParseProblemsFromStrings(CustomProblems, VALID_TEXT_OPERATORS_STUB);
    CheckEquals(5, FList.Count);

    // default operators should still work with text operators provided
    FList.Clear;
    CustomProblems.Text := STUB_CUSTOM_PROBLEMS_DEFAULTOPERATORS;
    FList.ParseProblemsFromStrings(CustomProblems, VALID_TEXT_OPERATORS_STUB);
    CheckEquals(5, FList.Count);

    // text operators dont work anymore with only default operators provided
    FList.Clear;
    CustomProblems.Text := STUB_CUSTOM_PROBLEMS_TEXT;
    FList.ParseProblemsFromStrings(CustomProblems, DEFAULT_PROBLEMTYPEOPERATORS);
    CheckEquals(0, FList.Count);

  finally
    FreeAndNil(CustomProblems);
  end;
end;

procedure TProblemListTests.FindMatch_SmokeTest;
var
  Problem: TProblem;
  List2: TProblemList;
  ps: TProblemScenario;
begin
  FreeAndNil(FList);
  FList := TProblemScenarioUtils.CreateAndPopulateProblemListAll;

  Problem := TProblem.Create;
  Problem.ParseFromString('36/4', DEFAULT_PROBLEMTYPEOPERATORS);
  FList.Add(Problem);

  Problem := TProblem.Create;
  Problem.ParseFromString('42-10', DEFAULT_PROBLEMTYPEOPERATORS);
  FList.Add(Problem);

  Problem := TProblem.Create;
  try
    // not in list
    Problem.ParseFromString('999+999', DEFAULT_PROBLEMTYPEOPERATORS);

    CheckEquals(-1, FList.FindMatch(Problem, msNone));
    CheckEquals(-1, FList.FindMatch(Problem, msExactOnly));
    CheckEquals(-1, FList.FindMatch(Problem, msNormal));

    // multiplication problem in the list
    Problem.ParseFromString('2*3', DEFAULT_PROBLEMTYPEOPERATORS);

    CheckEquals(-1, FList.FindMatch(Problem, msNone));
    CheckEquals(2, FList.FindMatch(Problem, msExactOnly));
    CheckEquals(2, FList.FindMatch(Problem, msNormal));

    // reversed
    Problem.ParseFromString('3*2', DEFAULT_PROBLEMTYPEOPERATORS);

    CheckEquals(-1, FList.FindMatch(Problem, msNone));
    CheckEquals(-1, FList.FindMatch(Problem, msExactOnly));
    CheckEquals(2, FList.FindMatch(Problem, msNormal));

    // custom division problem in the list
    Problem.ParseFromString('36/4', DEFAULT_PROBLEMTYPEOPERATORS);

    CheckEquals(-1, FList.FindMatch(Problem, msNone));
    CheckEquals(21, FList.FindMatch(Problem, msExactOnly));
    CheckEquals(21, FList.FindMatch(Problem, msNormal));

    // reversed
    Problem.ParseFromString('36/9', DEFAULT_PROBLEMTYPEOPERATORS);

    CheckEquals(-1, FList.FindMatch(Problem, msNone));
    CheckEquals(-1, FList.FindMatch(Problem, msExactOnly));
    CheckEquals(21, FList.FindMatch(Problem, msNormal));

    // custom subtract problem in the list: 42-10=32
    Problem.ParseFromString('42-10', DEFAULT_PROBLEMTYPEOPERATORS);

    CheckEquals(-1, FList.FindMatch(Problem, msNone));
    CheckEquals(22, FList.FindMatch(Problem, msExactOnly));
    CheckEquals(22, FList.FindMatch(Problem, msNormal));

    // reversed, 42-32=10
    Problem.ParseFromString('42-32', DEFAULT_PROBLEMTYPEOPERATORS);

    CheckEquals(-1, FList.FindMatch(Problem, msNone));
    CheckEquals(-1, FList.FindMatch(Problem, msExactOnly));
    CheckEquals(22, FList.FindMatch(Problem, msNormal));
 

    // 6th problem in the list
    Problem.ParseFromString('1.2+3.4=', DEFAULT_PROBLEMTYPEOPERATORS);

    CheckEquals(-1, FList.FindMatch(Problem, msNone));
    CheckEquals(5, FList.FindMatch(Problem, msExactOnly));
    CheckEquals(5, FList.FindMatch(Problem, msNormal));

    // idem, with trailing zeros: 1.20+3.40
    Problem.pvValueA.iValue := 120;
    Problem.pvValueA.iDecimals := 2;
    Problem.pvValueB.iValue := 340;
    Problem.pvValueB.iDecimals := 2;

    // same result with trailing zeros
    CheckEquals(-1, FList.FindMatch(Problem, msNone));
    CheckEquals(5, FList.FindMatch(Problem, msExactOnly));
    CheckEquals(5, FList.FindMatch(Problem, msNormal));

    // 6th problem in the list, swapped
    Problem.ParseFromString('3.4+1.2=', DEFAULT_PROBLEMTYPEOPERATORS);

    CheckEquals(-1, FList.FindMatch(Problem, msNone));
    CheckEquals(-1, FList.FindMatch(Problem, msExactOnly));
    CheckEquals(5, FList.FindMatch(Problem, msNormal));

    // swapped idem, with trailing zeros: 3.40+1.20
    Problem.pvValueA.iValue := 340;
    Problem.pvValueA.iDecimals := 2;
    Problem.pvValueB.iValue := 120;
    Problem.pvValueB.iDecimals := 2;

    // same result with trailing zeros
    CheckEquals(-1, FList.FindMatch(Problem, msNone));
    CheckEquals(-1, FList.FindMatch(Problem, msExactOnly));
    CheckEquals(5, FList.FindMatch(Problem, msNormal));

  finally
    FreeAndNil(Problem);
  end;

  List2 := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    for ps := Low(TProblemScenario) to High(TProblemScenario) do
    begin
      CheckEquals(Ord(ps), FList.FindMatch(List2[Ord(ps)], msExactOnly));
      CheckEquals(Ord(ps), FList.FindMatch(List2[Ord(ps)], msNormal));
    end;

  finally
    FreeAndNil(List2);
  end;

end;

initialization
  TestFrameWork.RegisterTest('Problems', TProblemValueClassesTests.Suite);

  if INCLUDE_UNITS then
    TestFrameWork.RegisterTest('Problems', TProblemValueClassesTestsForUnits.Suite);

  TestFrameWork.RegisterTest('Problems', TProblemValidateProblemsOperators.Suite);
  TestFrameWork.RegisterTest('Problems', TProblemClassesTests.Suite);
  if INCLUDE_THOUSAND_SEPARATORS then
  begin
    TestFrameWork.RegisterTest('Problems', TProblemValueClassesTestsForThousandSeparator.Suite);
    TestFrameWork.RegisterTest('Problems', TProblemClassesTestsForThousandSeparator.Suite);
  end;
  TestFrameWork.RegisterTest('Problems', TProblemClassesTests2.Suite);
  TestFrameWork.RegisterTest('Problems', TProblemClassesToTextTests.Suite);

  if INCLUDE_UNITS then
    TestFrameWork.RegisterTest('Problems', TProblemClassesTestsForUnits.Suite);

  TestFrameWork.RegisterTest('Problems', TProblemListTests.Suite);

  // Register this slow test manually/in dpr
  // TestFrameWork.RegisterTest('Problems', TProblemValueBulkClassesTests.Suite);

end.
