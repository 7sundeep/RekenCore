unit ProblemEngineClasses;

{------------------------------------------------------------------------------+
+-< Original filename: ProblemEngineClasses.pas                                |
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
  Math,
  ProblemValueClasses,
  ProblemValueTypes;

const
  ULTRALOW_PRIORITY = 250;
  VERYLOW_PRIORITY = 500;
  LOW_PRIORITY = 1000;
  NORMAL_PRIORITY = 1500;
  HIGH_PRIORITY = 2500;
  ABORTPROBLEM_PRIORITY = HIGH_PRIORITY + LOW_PRIORITY;

  MIN_PROBLEMVALUE_IGNORE_LOW = 20;
  MIN_PROBLEMVALUE_IGNORE = 50;

  DEFAULT_FRACTION_MAXVALUE_LIMIT = 10;
  DEFAULT_FRACTION_MAXVALUE_LIMIT_HARD = 20;

  DEFAULT_CARRYDIGITOPTION_PERC: TPercentageRange1_99 = 50;

type
  // 1 -> value 10^1
  // 2 -> value 10^2
  // etc.
  TCarryDigitPositionArray = array[1..MAX_CARRYDIGITS_COUNT] of TPercentageRange1_99;

  TOddEvenStyle = (
    oeAll,
    oeOnlyEven,
    oeAtLeastOneEven,
    oeAtLeastOneOdd,
    oeOnlyOdd
    );

  TPrimeNumberStyle = (
    pnAll,
    pnOnlyPrimes,
    pnOnlyNonPrimes
    );

  TMoneyStyle = (
    myNone,
    mySimpleValues,
    // 0: 10, 20, 25 etc.
    // 1: 1.0, 2.0, 2.5, etc...
    // 2: .10, .20, .25, .30, .40, .50, .60 ,.70, .75, .80 ,.90
    // 3: .100, .200, .250, etc.
    // 4: .1000, .2000, .2500, etc.
    mySimpleValuesAnd5s,
    // like mySimpleValues, and:
    // 0: 5, 15, 35 etc.
    // 1: .5, 1.5, 3.5, etc...
    // 2: .05, .15, .35, etc.
    // 3: .050, .150, .350, etc.
    // 4: .0500, .1500, .3500, etc.
    mySimpleValuesAnd5And9s,
    // like mySimpleValuesAnd5s, and:
    // 0: 9, 19, 29, 39 etc.
    // 1: .9, 1.9, 2.9, 3.9, etc...
    // 2: .09, .19, .29, .39, etc.
    // 3: .090, .190, .290, .390 etc.
    // 4: .0900, .1900, .2900, .3900 etc.
    myAllValues
    // accepts all values
    );

  TPercentageStyle = (
    pcNone,
    // 10, 20, 30, 40, 50, 60, 70, 80 ,90
    pcSimpleValues,
    // like pcSimpleValues and
    // 5, 15, 25, 35, 45, 55, 65, 75, 85, 95
    pcSimpleValuesAnd5s,
    // like pcSimpleValuesAnd5s and
    // 1, 2, 3, 4, 6, 7, 8, 9
    pcSimpleValuesAnd5AndLow,
    // 1..99
    pcAllValues
    );

  // v4.0.2
  TLargerValueStyle = (
    lvAllSignificantDigits,
    lv4SignificantDigits,
    lv3SignificantDigits,
    lv2SignificantDigits,
    lv1SignificantDigits
    );

const
  PE_FRACTIONVALUES_PER_BIT: array[1..30] of integer = (
    2, // bit 1
    3, // bit 2
    4, // bit 3
    5, // bit 4
    6, // bit 5
    7, // bit 6
    8, // bit 7
    9, // bit 8
    10, // bit 9
    12, // bit 10
    14, // bit 11
    15, // bit 12
    16, // bit 13
    18, // bit 14
    20, // bit 15
    21, // bit 16
    24, // bit 17
    25, // bit 18
    27, // bit 19
    28, // bit 20
    30, // bit 21
    32, // bit 22
    40, // bit 23
    50, // bit 24
    60, // bit 25
    70, // bit 26
    75, // bit 27
    80, // bit 28
    90, // bit 29
    100 // bit 30
    );

  BIT_PV_FRACTION_2 = $1;
  BIT_PV_FRACTION_3 = BIT_PV_FRACTION_2 shl 1;
  BIT_PV_FRACTION_4 = BIT_PV_FRACTION_2 shl 2;
  BIT_PV_FRACTION_5 = BIT_PV_FRACTION_2 shl 3;
  BIT_PV_FRACTION_6 = BIT_PV_FRACTION_2 shl 4;
  BIT_PV_FRACTION_7 = BIT_PV_FRACTION_2 shl 5;
  BIT_PV_FRACTION_8 = BIT_PV_FRACTION_2 shl 6;
  BIT_PV_FRACTION_9 = BIT_PV_FRACTION_2 shl 7;
  BIT_PV_FRACTION_10 = BIT_PV_FRACTION_2 shl 8;
  BIT_PV_FRACTION_12 = BIT_PV_FRACTION_2 shl 9;
  BIT_PV_FRACTION_14 = BIT_PV_FRACTION_2 shl 10;
  BIT_PV_FRACTION_15 = BIT_PV_FRACTION_2 shl 11;
  BIT_PV_FRACTION_16 = BIT_PV_FRACTION_2 shl 12;
  BIT_PV_FRACTION_18 = BIT_PV_FRACTION_2 shl 13;
  BIT_PV_FRACTION_20 = BIT_PV_FRACTION_2 shl 14;
  BIT_PV_FRACTION_21 = BIT_PV_FRACTION_2 shl 15;
  BIT_PV_FRACTION_24 = BIT_PV_FRACTION_2 shl 16;
  BIT_PV_FRACTION_25 = BIT_PV_FRACTION_2 shl 17;
  BIT_PV_FRACTION_27 = BIT_PV_FRACTION_2 shl 18;
  BIT_PV_FRACTION_28 = BIT_PV_FRACTION_2 shl 19;
  BIT_PV_FRACTION_30 = BIT_PV_FRACTION_2 shl 20;
  BIT_PV_FRACTION_32 = BIT_PV_FRACTION_2 shl 21;
  BIT_PV_FRACTION_40 = BIT_PV_FRACTION_2 shl 22;
  BIT_PV_FRACTION_50 = BIT_PV_FRACTION_2 shl 23;
  BIT_PV_FRACTION_60 = BIT_PV_FRACTION_2 shl 24;
  BIT_PV_FRACTION_70 = BIT_PV_FRACTION_2 shl 25;
  BIT_PV_FRACTION_75 = BIT_PV_FRACTION_2 shl 26;
  BIT_PV_FRACTION_80 = BIT_PV_FRACTION_2 shl 27;
  BIT_PV_FRACTION_90 = BIT_PV_FRACTION_2 shl 28;
  BIT_PV_FRACTION_100 = BIT_PV_FRACTION_2 shl 29;

type
  TFractionDenominatorGenerateStyle = (
    fgsMaxDenominator,
    fgsDenominatorBySegment,
    fgsCustomDenominators
    );

  TFractionDenominatorCountStyle = (
    fcsAlways1Fraction,
    fcsMore1Than2Fractions,
    fcsDontCare,
    fcsMore2Than1Fractions,
    fcsAlways2Fractions
    );

  TFractionDenominatorValueStyle = (
    fdsAlwaysEqual,
    fdsMoreEqualThanUnequal,
    fdsDontCare,
    fdsMoreUnequalThanEqual,
    fdsAlwaysUnequal
    );

  TFractionStartupSegmentStyle = (
    fsssLowestSegment,
    fsssMiddleSegment,
    fsssHighestSegment
    );

  TFractionAdvSettingsTemplateStyle = (
    fastCustom,
    fastEasiest,
    fastEasier,
    fastNormal,
    fastHard,
    fastHardest
    );

  TUnitValueStyle = (
    uvsDontCare,
    uvsEqual,
    uvsUnequal,
    uvsSmallestNonDecimal
    );

  TUnitAnswerStyle = (
    uasSmallestValueUnit,
    uasLargestValueUnit,
    uasSmallestNonDecimal
    );

  TDecimalDisplayStyle = (
    ddsNonDecimals,
    ddsDecimals,
    ddsMoney,
    ddsFractions,
    ddsUnitLength,
    ddsUnitWeight,
    ddsUnitVolume
    );

  TDecimalDisplayStyleArray = array[TDecimalDisplayStyle] of byte;
  TDecimalDisplayStyleSet = set of TDecimalDisplayStyle;

  TCustomProblemEngineOptions = class(TObject)
  protected
    //
    // basic problem value options

    // pitching between problem value A and B
    FOptionPitching: TPercentageRange0_100;

    // minimum value% of max value
    FOptionMinimumValuePerc: TPercentageRange0_100;

    // carridigits percentages
    FOptionCarryDigitPerc: TCarryDigitPositionArray;

    // odd/even
    FOptionOddEvenStyle: TOddEvenStyle;

    // prime numbers
    FOptionPrimeNumberStyle: TPrimeNumberStyle;

    // zero practice
    FOptionZeroPractice: Boolean;

    FOptionApplyTables: Boolean;

    FOptionMaxNumberOfDecimals: TDecimalDigits;
    FOptionDecimalsVary: Boolean;

    FOptionLargerValues: TLargerValueStyle;

    FOptionFractionsAllowSegmentedDenValues: Boolean;
    FOptionFractionsHigherDenValues: Boolean;
    FOptionFractionsNoValueOnlyFraction: Boolean;
    FOptionFractionGenerateStyle: TFractionDenominatorGenerateStyle;
    FOptionFractionValuesInBits: Integer;
    FOptionFractionMaxDenValue: Integer;
    FOptionFractionDenMaxSegmentValue: TDenominatorValueSegment;
    FOptionFractionStartupSegmentStyle: TFractionStartupSegmentStyle;

    FOptionFractionAdvSettingsTemplateStyleUI: TFractionAdvSettingsTemplateStyle;

    FOptionFractionDenCountSubtract: TFractionDenominatorCountStyle;
    FOptionFractionDenCountMultiplyDivide: TFractionDenominatorCountStyle;
    FOptionFractionDenValueStyleAddSubtract: TFractionDenominatorValueStyle;

    FOptionFractionEnforceValueLimit: Boolean;
    FOptionFractionValueLimit: TProblemInteger;

    FOptionEnableUnitsLength: TPvUnitRangeArray;
    FOptionEnableUnitsWeight: TPvUnitRangeArray;
    FOptionEnableUnitsVolume: TPvUnitRangeArray;
    FOptionUnitsMaxVisibleDecimals: TDecimalDigits;
    FoptionUnitValueStyle: TUnitValueStyle;
    FOptionUnitAnswerStyle: TUnitAnswerStyle;

    FOptionMoneyStyle: TMoneyStyle;
    FOptionPercentageStyle: TPercentageStyle;

    // v3.0.4
    FOptionPercentageAllocPerc: TPercentageRange0_100;

    FOptionDecimalOccPerc: TDecimalDisplayStyleArray;

    FOptionAllowMinValueMod: Boolean;

    FOptionHistory: TMatchStyle;

    FOptionAvoidEasyValues: Boolean;
    FOptionAvoidValuesTooClose: Boolean;

    function GetEnforceMinimumProblemValue(const AProblemType: TProblemTypeRange;
      const AAnswerProblemValue: TProblemInteger; const AIsFractionProblem: Boolean): Boolean;
  public
    procedure AfterConstruction; override;

    procedure ResetOptions;

    procedure CorrectDecimalOccPercTo100(const AMakeAllValuesEqual: Boolean);
    function OptionApply(const AStyle: TDecimalDisplayStyle): Boolean;
    procedure SetOptionDecimalOccPerc(
      const AKind: TDecimalDisplayStyle; const AEnable: Boolean);
    procedure SetOptionDecimalOccPercArray(Value: TDecimalDisplayStyleArray);
    class function GetNonDecimalsOnlyArray: TDecimalDisplayStyleArray;

    function RecommendedMinimumAnswerValue(const AProblemType: TProblemTypeRange): TProblemInteger;
  private
    function GetUnitStyleAndSizeAreEnabled(const AUnitStyle: TPvUnitStyle; const AUnitSize: TPvUnitRange): Boolean;
  public  
    function GetAnswerUnitSizeForProblem(const ASource: TProblem): TPvUnitRange;
    function GetIsFractionDenominatorEnabled(const ADenominator: TFractionInteger): Boolean;
    function FractionMaxPossibleDenValue: TFractionInteger;
    function FractionMaxPossibleDenSegment: TDenominatorValueSegment;

    procedure AssignNumberOptions(
      const APitching,
      AMinimumValuePerc: TPercentageRange0_100;
      const ACarryDigitPerc: TCarryDigitPositionArray;
      const AOddEvenStyle: TOddEvenStyle;
      const APrimeNumberStyle: TPrimeNumberStyle;
      const AZeroPractive,
      AApplyTables: Boolean;
      const ALargerValueStyle: TLargerValueStyle
      );
    procedure AssignDecimalOptions(
      const AMaxNumberOfDecimals: TDecimalDigits;
      const ADecimalsVary: Boolean;
      const ADecimalsOccurencePerc: TDecimalDisplayStyleArray;
      const AMoneyStyle: TMoneyStyle;
      const APercentageStyle: TPercentageStyle;
      const APercentageAllocPerc: TPercentageRange0_100;
      const AAllowMinValueMod: boolean
      );

    procedure AssignFractionOptionsUsingTemplate(
      const AGenerateStyle: TFractionDenominatorGenerateStyle;
      const AMaxDenValue,
      AFractionValuesInBits: Integer;
      const ADenMaxSegmentValue: TDenominatorValueSegment;
      const AStartupSegmentStyle: TFractionStartupSegmentStyle;
      const ATemplate: TFractionAdvSettingsTemplateStyle
      );

    procedure AssignFractionOptions(
      const AGenerateStyle: TFractionDenominatorGenerateStyle;
      const AMaxDenValue,
      AFractionValuesInBits: Integer;
      const ADenMaxSegmentValue: TDenominatorValueSegment;
      const ACountStyleSubtract,
      ACountStyleMultiplyDivide: TFractionDenominatorCountStyle;
      const AValueStyleAddSubtract: TFractionDenominatorValueStyle;
      const AAllowSegmentedDenValues,
      AHigherDenValues,
      ANoValueOnlyFraction: Boolean;
      const AStartupSegmentStyle: TFractionStartupSegmentStyle;
      const AEnforceValueLimit: Boolean;
      const AFractionValueLimit: TProblemInteger;
      const AAdvSettingsTemplateStyleUI: TFractionAdvSettingsTemplateStyle
      );

    procedure AssignUnitOptions(
      const AEnableUnitsLength,
      AEnableUnitsWeight,
      AEnableUnitsVolume: TPvUnitRangeArray;
      const AMaxVisibleDecimals: TDecimalDigits;
      const AUnitValueStyle: TUnitValueStyle;
      const AUnitAnswerStyle: TUnitAnswerStyle
      );

    procedure AssignOtherOptions(
      const AHistory: TMatchStyle;
      const AAvoidEasyValues,
      AAvoidValuesTooClose: boolean
      );

    procedure WizardAssignPercAllCarryDigits(const AAllValuesPerc: Integer);
    procedure WizardAssignOptions(const APitching, AMinimumValuePerc: TPercentageRange0_100);
    procedure WizardAssignMoneyStyle(const AMoneyStyle: TMoneyStyle);
    procedure WizardAssignPercentageStyle(const APercentageStyle: TPercentageStyle);
    procedure WizardAssignDecimalOptionsAndModifyOtherPars(const AMaxNumberOfDecimals: TDecimalDigits);

    procedure CopyFrom(const ASource: TCustomProblemEngineOptions);

    property iOptionPitching: TPercentageRange0_100 read FOptionPitching;
    property iOptionMinimumValuePerc: TPercentageRange0_100 read FOptionMinimumValuePerc;
    property aOptionCarryDigitPerc: TCarryDigitPositionArray read FOptionCarryDigitPerc;

    property eOptionOddEvenStyle: TOddEvenStyle read FOptionOddEvenStyle;

    property eOptionPrimeNumberStyle: TPrimeNumberStyle read FOptionPrimeNumberStyle;
    property bOptionZeroPractice: boolean read FOptionZeroPractice;
    property bOptionApplyTables: boolean read FOptionApplyTables;
    property eOptionLargerValues: TLargerValueStyle read FOptionLargerValues;

    property iOptionMaxNumberOfDecimals: TDecimalDigits read FOptionMaxNumberOfDecimals;
    property bOptionDecimalsVary: boolean read FOptionDecimalsVary;

    property bOptionFractionsAllowSegmentedDenValues: boolean read FOptionFractionsAllowSegmentedDenValues;
    property bOptionFractionsHigherDenValues: boolean read FOptionFractionsHigherDenValues;
    property bOptionFractionsNoValueOnlyFraction: boolean read FOptionFractionsNoValueOnlyFraction;

    property eOptionFractionGenerateStyle: TFractionDenominatorGenerateStyle read FOptionFractionGenerateStyle;
    property iOptionFractionValuesInBits: integer read FOptionFractionValuesInBits;
    property eOptionFractionDenCountSubtract: TFractionDenominatorCountStyle read FOptionFractionDenCountSubtract;
    property eOptionFractionDenCountMultiplyDivide: TFractionDenominatorCountStyle
      read FOptionFractionDenCountMultiplyDivide;
    property eOptionDenValueStyleAddSubtract: TFractionDenominatorValueStyle
      read FOptionFractionDenValueStyleAddSubtract;
    property eOptionFractionStartupSegmentStyle: TFractionStartupSegmentStyle read FOptionFractionStartupSegmentStyle;
    property eOptionFractionAdvSettingsTemplateStyle: TFractionAdvSettingsTemplateStyle
      read FOptionFractionAdvSettingsTemplateStyleUI;

    property iOptionFractionMaxDenValue: integer read FOptionFractionMaxDenValue;
    property iOptionFractionDenMaxSegmentValue: TDenominatorValueSegment read FOptionFractionDenMaxSegmentValue;
    property bOptionFractionEnforceValueLimit: boolean read FOptionFractionEnforceValueLimit;
    property iOptionFractionValueLimit: TProblemInteger read FOptionFractionValueLimit;

    property aOptionEnableUnitsLength: TPvUnitRangeArray read FOptionEnableUnitsLength;
    property aOptionEnableUnitsWeight: TPvUnitRangeArray read FOptionEnableUnitsWeight;
    property aOptionEnableUnitsVolume: TPvUnitRangeArray read FOptionEnableUnitsVolume;
    property iOptionUnitsMaxVisibleDecimals: TDecimalDigits read FOptionUnitsMaxVisibleDecimals;
    property eOptionUnitValueStyle: TUnitValueStyle read FOptionUnitValueStyle;
    property eOptionUnitAnswerStyle: TUnitAnswerStyle read FOptionUnitAnswerStyle;

    property eOptionMoneyStyle: TMoneyStyle read FOptionMoneyStyle;
    property eOptionPercentageStyle: TPercentageStyle read FOptionPercentageStyle;
    // v3.0.4
    property iOptionPercentageAllocPerc: TPercentageRange0_100 read FOptionPercentageAllocPerc;

    // v3.0.4
    property aOptionDecimalOccPerc: TDecimalDisplayStyleArray
      read FOptionDecimalOccPerc write SetOptionDecimalOccPercArray;

    property bOptionAllowMinValueMod: boolean read FOptionAllowMinValueMod;

    property eOptionHistory: TMatchStyle read FOptionHistory;

    property bOptionAvoidEasyValues: boolean read FOptionAvoidEasyValues;
    property bOptionAvoidValuesTooClose: boolean read FOptionAvoidValuesTooClose;
  end;

  TCustomProblemEngineOptionsEx = class(TCustomProblemEngineOptions)
  protected
    FOnCouldNotRuleOutDuplicates: TNotifyEvent;

    class function ConvertProblemValueToEndValue(const AProblemValue: TProblemInteger;
      const AEndValue: TProblemInteger): TProblemInteger;

    function FractionsComplyWithOptions(
      const AProblemType: TProblemTypeRange;
      const AMaxDenValueSegment: TDenominatorValueSegment;
      const AValueA, AValueB, AAnswer: TProblemValue;
      const ALowPriority: Boolean): Boolean;
  public
    function ProblemCompliesWithOptions(
      const AProblemType: TProblemTypeRange;
      const AMaximumAnswer: TProblemInteger;
      const AForceMaxDenValueSegment: TDenominatorValueSegment;
      const APriorityCtr: Integer;
      const AHistoryList: TProblemList;
      const AProblemValueA, AProblemValueB: TProblemValue
      ): Boolean;
    procedure RemoveFractionsNonCompliantWithOptions(const ASource: TProblemList);

    property OnCouldNotRuleOutDuplicates: TNotifyEvent
      read FOnCouldNotRuleOutDuplicates
      write FOnCouldNotRuleOutDuplicates;
  end;

  // TProblemEngine
  //
  // This class encapsulates all the functionality to create problems
  // based on a range of options
  //
  // Usage:
  // - Set all the options (once)
  // - Set iProblemType and iMaximumAnswer (each problem)
  // - run the proc CreateProblem
  // - properties rEngineProblemA and rEngineProblemB contain the generated
  //   values

  TProblemEngine = class(TCustomProblemEngineOptionsEx)
  protected
    function GetAcceptGeneratedProblem(const AStyle: TDecimalDisplayStyle;
      const AGeneratedProblem: TProblem; const AGeneratedPercentages: Boolean): Boolean;
  public
    procedure AfterConstruction; override;

    function CreateProblem(
      const AProblemType: TProblemTypeRange;
      const AMaximumAnswer: TProblemInteger;
      const AForceMaxDenominatorValueSegment: TDenominatorValueSegment;
      const AHistoryList: TProblemList;
      const AProblemOutA, AProblemOutB: TProblemValue
      ): Integer;
  end;

const
  MINVALUE_GENERATE_PERC = 2; // in %

implementation

{ TCustomProblemEngineOptions }

procedure TCustomProblemEngineOptions.AfterConstruction;
begin
  inherited;

  ResetOptions;
end;

procedure TCustomProblemEngineOptions.ResetOptions;
var
  i: Integer;
  j: TDecimalDisplayStyle;
const
  INIT_DISTANCE_UNITS: TPvUnitRangeArray = (
    True,
    True,
    False,
    True,
    False,
    False,
    True
    );

  INIT_WEIGHT_UNITS: TPvUnitRangeArray = (
    True,
    False,
    False,
    True,
    False,
    False,
    True
    );

  INIT_VOLUME_UNITS: TPvUnitRangeArray = (
    True,
    True,
    False,
    True,
    False,
    False,
    False
    );
begin
  // initialize options
  for i := Low(FOptionCarryDigitPerc) to High(FOptionCarryDigitPerc) do
    FOptionCarryDigitPerc[i] := DEFAULT_CARRYDIGITOPTION_PERC;

  FOptionMinimumValuePerc := 60;
  FOptionPitching := 30;

  FOptionOddEvenStyle := oeAll;

  FOptionApplyTables := False;
  FOptionZeroPractice := False;

  FOptionPrimeNumberStyle := pnAll;
  FOptionLargerValues := lvAllSignificantDigits;

  FOptionMaxNumberOfDecimals := 0;
  FOptionDecimalsVary := True;

  FOptionFractionGenerateStyle := fgsDenominatorBySegment;
  FOptionFractionMaxDenValue := 10;
  FOptionFractionDenMaxSegmentValue := 1;
  FOptionFractionValuesInBits := BIT_PV_FRACTION_2 or BIT_PV_FRACTION_4;
  FOptionFractionStartupSegmentStyle := fsssLowestSegment;

  AssignFractionOptionsUsingTemplate(
    FOptionFractionGenerateStyle,
    FOptionFractionMaxDenValue,
    FOptionFractionValuesInBits,
    FOptionFractionDenMaxSegmentValue,
    FOptionFractionStartupSegmentStyle,
    fastNormal
    );
  // should be changed into these values
  Assert(FOptionFractionAdvSettingsTemplateStyleUI = fastNormal);
  Assert(FOptionFractionsAllowSegmentedDenValues = True);
  Assert(FOptionFractionsHigherDenValues = False);
  Assert(FOptionFractionsNoValueOnlyFraction = False);
  Assert(FOptionFractionDenCountSubtract = fcsDontCare);
  Assert(FOptionFractionDenCountMultiplyDivide = fcsMore1Than2Fractions);
  Assert(FOptionFractionDenValueStyleAddSubtract = fdsDontCare);
  Assert(FOptionFractionEnforceValueLimit = True);
  Assert(FOptionFractionValueLimit = DEFAULT_FRACTION_MAXVALUE_LIMIT);

  // should *not* be changed
  Assert(FOptionFractionGenerateStyle = fgsDenominatorBySegment);
  Assert(FOptionFractionMaxDenValue = 10);
  Assert(FOptionFractionDenMaxSegmentValue = 1);
  Assert(FOptionFractionValuesInBits = BIT_PV_FRACTION_2 or BIT_PV_FRACTION_4);
  Assert(FOptionFractionStartupSegmentStyle = fsssLowestSegment);

  FOptionMoneyStyle := myNone;
  FOptionPercentageStyle := pcNone;
  FOptionPercentageAllocPerc := 100;

  for j := Low(TDecimalDisplayStyle) to High(TDecimalDisplayStyle) do
    FOptionDecimalOccPerc[j] := 0;

  FOptionDecimalOccPerc[ddsNonDecimals] := 100;

  FOptionEnableUnitsLength := INIT_DISTANCE_UNITS;
  FOptionEnableUnitsWeight := INIT_WEIGHT_UNITS;
  FOptionEnableUnitsVolume := INIT_VOLUME_UNITS;
  FOptionUnitsMaxVisibleDecimals := 0;
  FoptionUnitValueStyle := uvsDontCare;
  FOptionUnitAnswerStyle := uasSmallestValueUnit;

  FOptionAllowMinValueMod := True;

  FOptionHistory := msNormal;

  FOptionAvoidEasyValues := True;
  FOptionAvoidValuesTooClose := False;
end;

procedure TCustomProblemEngineOptions.CorrectDecimalOccPercTo100(const AMakeAllValuesEqual: Boolean);
var
  iCount, iTotal: Integer;
  j: TDecimalDisplayStyle;
begin
  iTotal := 0;
  iCount := 0;
  for j := Low(TDecimalDisplayStyle) to High(TDecimalDisplayStyle) do
    if FOptionDecimalOccPerc[j] > 0 then
      Inc(iCount);

  // correction for small percentages
  for j := Low(TDecimalDisplayStyle) to High(TDecimalDisplayStyle) do
    // must be nonzero, zero means disabled (except for ddsDecimals)
    if FOptionDecimalOccPerc[j] > 0 then
      // but small nonetheless
      if (FOptionDecimalOccPerc[j] < MINVALUE_GENERATE_PERC) then
        FOptionDecimalOccPerc[j] := MINVALUE_GENERATE_PERC;

  // get total perc points
  for j := Low(TDecimalDisplayStyle) to High(TDecimalDisplayStyle) do
    iTotal := iTotal + FOptionDecimalOccPerc[j];

  if iTotal = 0 then
    Exit;

  Assert(iCount > 0);

  for j := Low(TDecimalDisplayStyle) to High(TDecimalDisplayStyle) do
    if FOptionDecimalOccPerc[j] > 0 then
    begin
      if AMakeAllValuesEqual then
        FOptionDecimalOccPerc[j] := 100 div iCount
      else
      begin
        // normal
        FOptionDecimalOccPerc[j] := (FOptionDecimalOccPerc[j] * 100) div iTotal;

        if j <> ddsNonDecimals then
          if FOptionDecimalOccPerc[j] < MINVALUE_GENERATE_PERC then
            FOptionDecimalOccPerc[j] := MINVALUE_GENERATE_PERC;
      end;
    end;
end;

function TCustomProblemEngineOptions.OptionApply(const AStyle: TDecimalDisplayStyle): Boolean;
begin
  Result := FOptionDecimalOccPerc[AStyle] > 0;

  if Result and (AStyle = ddsMoney) then
    Assert(FOptionMoneyStyle > myNone);
end;

procedure TCustomProblemEngineOptions.SetOptionDecimalOccPerc(
  const AKind: TDecimalDisplayStyle; const AEnable: Boolean);
var
  bNonDecimals: Boolean;
  e: TDecimalDisplayStyle;
begin
  bNonDecimals := AKind = ddsNonDecimals;

  if AEnable then
    FOptionDecimalOccPerc[AKind] := 100
  else
    FOptionDecimalOccPerc[AKind] := 0;

  for e := Low(TDecimalDisplayStyle) to High(TDecimalDisplayStyle) do
    if (e <> AKind) and (e <> ddsNonDecimals) then
      if FOptionDecimalOccPerc[e] > 0 then
        // keep non-decimals if other types are present
        bNonDecimals := FOptionDecimalOccPerc[ddsNonDecimals] > 0;

  if not bNonDecimals then
    // remove non-decimals only when a second type applies (for user interface)
    // user selects fractions -> disables non-decimals, fractions 100%
    FOptionDecimalOccPerc[ddsNonDecimals] := 0;

  CorrectDecimalOccPercTo100({AMakeAllValuesEqual=}True);
end;

procedure TCustomProblemEngineOptions.SetOptionDecimalOccPercArray(Value: TDecimalDisplayStyleArray);
begin
  FOptionDecimalOccPerc := Value;

  CorrectDecimalOccPercTo100({AMakeAllValuesEqual=}False);
end;

class function TCustomProblemEngineOptions.GetNonDecimalsOnlyArray: TDecimalDisplayStyleArray;
var
  j: TDecimalDisplayStyle;
begin
  for j := Low(TDecimalDisplayStyle) to High(TDecimalDisplayStyle) do
    Result[j] := 0;

  Result[ddsNonDecimals] := 100;
end;

function TCustomProblemEngineOptions.GetIsFractionDenominatorEnabled(const ADenominator: TFractionInteger): Boolean;
var
  iIndex: Integer;
begin
  Result := False;

  if not OptionApply(ddsFractions) then
    Exit;

  case FOptionFractionGenerateStyle of
    fgsMaxDenominator:
      Result := (ADenominator > 1) and (ADenominator <= FOptionFractionMaxDenValue);

    fgsDenominatorBySegment:
      Result := TProblemValue.CalculateDenominatorValueSegment(ADenominator) <= FOptionFractionDenMaxSegmentValue;

    fgsCustomDenominators:
      for iIndex := Low(PE_FRACTIONVALUES_PER_BIT) to High(PE_FRACTIONVALUES_PER_BIT) do
        if PE_FRACTIONVALUES_PER_BIT[iIndex] = ADenominator then
          Result := ((FOptionFractionValuesInBits and (1 shl (iIndex - 1))) = (1 shl (iIndex - 1)));
  else
    Assert(False);
  end;
end;

function TCustomProblemEngineOptions.FractionMaxPossibleDenValue: TFractionInteger;
var
  i: Integer;
begin
  Result := 0;
  for i := MAX_DEN_IN_SEGMENT downto MIN_FRACTION_DENOMINATORVALUE do
  begin
    if GetIsFractionDenominatorEnabled(i) then
    begin
      Result := i;
      Break;
    end;
  end;
end;

function TCustomProblemEngineOptions.FractionMaxPossibleDenSegment: TDenominatorValueSegment;
var
  i: Integer;
begin
  Result := Low(TDenominatorValueSegment);
  for i := MAX_DEN_IN_SEGMENT downto MIN_FRACTION_DENOMINATORVALUE do
  begin
    if GetIsFractionDenominatorEnabled(i) then
      if Result < TProblemValue.CalculateDenominatorValueSegment(i) then
        Result := TProblemValue.CalculateDenominatorValueSegment(i);
  end;
end;

function TCustomProblemEngineOptions.RecommendedMinimumAnswerValue(
  const AProblemType: TProblemTypeRange): TProblemInteger;
var
  iMinDecimalsValue, iMinMoneyValue, iMinPercValue, iMinFractionValue, iMinUnitValue: Integer;
  i, iIndex, iDenValue: Integer;
begin
  Result := MIN_ANSWERVALUE_PROBLEMENGINE; // v4.4.0 changed 1 -> 10

  // disallow higher minimal values
  if not FOptionAllowMinValueMod then
    Exit;

  iMinDecimalsValue := -1;
  iMinMoneyValue := -1;
  iMinPercValue := -1;
  iMinFractionValue := -1;
  iMinUnitValue := -1;

  if FOptionMaxNumberOfDecimals > 0 then
  begin
    if FOptionDecimalsVary then
      // changed in v3.0.4
      iMinDecimalsValue := Power10(FOptionMaxNumberOfDecimals div 2) * 5
    else
      iMinDecimalsValue := Power10(FOptionMaxNumberOfDecimals) * 5;
  end;

  if OptionApply(ddsMoney) then
  begin
    // for money problems, each value must be higher than 10^CurrencyDecimals
    // so force the values to be at least that high
    if CurrencyDecimals = 0 then
      // v4.4.0 fix: minimum value for money
      // this value works in combination with minvalueperc=60% (default)
      // TODO -cRefactoring: Make money minanswervalue dependent on minvalueperc
      // a higher minanswervalue-perc means less possible value-combinations and makes it harder to generate money problems
      iMinMoneyValue := 500
    else
      if CurrencyDecimals < MAX_DECIMALS_LENGTH then
        iMinMoneyValue := Max(500, 5 * Power10(CurrencyDecimals))
      else
      // v4.4.0 fix: avoid range check error
        iMinMoneyValue := MAX_PROBLEMVALUE_VALUE;
  end;

  if (FOptionPercentageStyle <> pcNone) and (AProblemType = PT_MULTIPLY) then
    // for percentage problems, each value must be higher than 100 (%)
    // so force the values to be at least that high
    iMinPercValue := 100 * 10;

  // introduced v3.0.4, changed v4.4.0
  if OptionApply(ddsFractions) then
  begin
    case FOptionFractionGenerateStyle of
      fgsMaxDenominator:
        iMinFractionValue := 100 * FOptionFractionMaxDenValue;

      fgsDenominatorBySegment:
        begin
          iDenValue := -1;
          for i := Low(TFractionInteger) + 2 to High(TFractionInteger) do // den value is min 2
            if TProblemValue.CalculateDenominatorValueSegment(i) <= FOptionFractionDenMaxSegmentValue then
              iDenValue := i;

          if iDenValue > 0 then
            iMinFractionValue := 100 * iDenValue;
        end;

      fgsCustomDenominators:
        begin
          iIndex := -1;
          for i := Low(PE_FRACTIONVALUES_PER_BIT) to High(PE_FRACTIONVALUES_PER_BIT) do
            if ((FOptionFractionValuesInBits and (1 shl (i - 1))) = (1 shl (i - 1))) then
              iIndex := i;

          if iIndex > 0 then
            iMinFractionValue := 100 * PE_FRACTIONVALUES_PER_BIT[iIndex];
        end;
    else
      Assert(False);
    end;

    // v4.4.0: minimum is 400
    iMinFractionValue := Max(MIN_ANSWERVALUE_FRACTION, iMinFractionValue);
  end;

  // v3.0.4 units
  if OptionApply(ddsUnitLength) or
    OptionApply(ddsUnitWeight) or
    OptionApply(ddsUnitVolume) then
  begin
    iMinUnitValue := Power10(High(TPvUnitRange)); // =1000
  end;

  // return the highest value found (if any)
  if iMinDecimalsValue > Result then
    Result := iMinDecimalsValue;
  if iMinMoneyValue > Result then
    Result := iMinMoneyValue;
  if iMinPercValue > Result then
    Result := iMinPercValue;
  if iMinFractionValue > Result then
    Result := iMinFractionValue;
  if iMinUnitValue > Result then
    Result := iMinUnitValue;
end;

function TCustomProblemEngineOptions.GetUnitStyleAndSizeAreEnabled(
  const AUnitStyle: TPvUnitStyle; const AUnitSize: TPvUnitRange): Boolean;
begin
  Result := False;

  case AUnitStyle of
    usNone: Result := False;
    usLength: Result := FOptionEnableUnitsLength[AUnitSize];
    usWeight: Result := FOptionEnableUnitsWeight[AUnitSize];
    usVolume: Result := FOptionEnableUnitsVolume[AUnitSize];
  else
    Assert(False);
  end;

  if Result and (AUnitStyle <> usNone) then
    Assert(TProblemValue.UnitStyleSizeValid(AUnitStyle, AUnitSize));
end;

function TCustomProblemEngineOptions.GetAnswerUnitSizeForProblem(const ASource: TProblem): TPvUnitRange;
var
  pvTemp: TProblemValue;
  iUnitSize: TPvUnitRange;
begin
  Assert(Assigned(ASource));

  Result := 0;

  if (ASource.pvValueA.eStyle <> vsUnit) and (ASource.pvValueB.eStyle <> vsUnit) then
    Exit;

  pvTemp := TProblemValue.Create;
  try
    pvTemp.CopyValues(ASource.pvCorrectAnswer);
    Assert(pvTemp.IsValid);
    Assert(pvTemp.eStyle = vsUnit);

    Assert(PROBLEMVALUE_DEBUGGING, 'aanpassen voor 1 van de twee is unit, bij x en :');

    case FOptionUnitAnswerStyle of
      uasSmallestValueUnit:
        begin
          if ASource.pvValueA.iUnitSize > ASource.pvValueB.iUnitSize then
            Result := ASource.pvValueB.iUnitSize
          else
            Result := ASource.pvValueA.iUnitSize;
        end;

      uasLargestValueUnit:
        begin
          if ASource.pvValueA.iUnitSize < ASource.pvValueB.iUnitSize then
            Result := ASource.pvValueB.iUnitSize
          else
            Result := ASource.pvValueA.iUnitSize;
        end;

      uasSmallestNonDecimal:
        begin
          Result := Low(TPvUnitRange);

          if pvTemp.OptimizeUnitSizeToNonDecimalDisplayValue(
            FOptionEnableUnitsLength, FOptionEnableUnitsWeight, FOptionEnableUnitsVolume) then
            Result := pvTemp.iUnitSize;

          if (not GetUnitStyleAndSizeAreEnabled(pvTemp.eUnitStyle, Result)) or (not pvTemp.UnitIsValid) then
            for iUnitSize := Low(TPvUnitRange) to High(TPvUnitRange) do
              if GetUnitStyleAndSizeAreEnabled(pvTemp.eUnitStyle, iUnitSize) then
              begin
                pvTemp.iUnitSize := iUnitSize;
                if pvTemp.UnitIsValid then
                begin
                  Result := iUnitSize;
                  Break;
                end;
              end;
        end;
    else
      Assert(False);
    end;

    Assert(TProblemValue.UnitStyleSizeValid(pvTemp.eUnitStyle, Result));
    pvTemp.iUnitSize := Result;

    Assert(pvTemp.UnitisValid);
  finally
    pvTemp.Free;
  end;
end;

// v4.4.0
function TCustomProblemEngineOptions.GetEnforceMinimumProblemValue(const AProblemType: TProblemTypeRange;
  const AAnswerProblemValue: TProblemInteger; const AIsFractionProblem: Boolean): Boolean;
begin
  Result := True;

  if FOptionApplyTables then
    if (AAnswerProblemValue <= MAX_MULTIPLICATIONTABLE_TOTAL) then
      if (AProblemType = PT_MULTIPLY) or (AProblemType = PT_DIVIDE) then
        Result := False;

  if FOptionFractionEnforceValueLimit and AIsFractionProblem then
    Result := False;
end;

procedure TCustomProblemEngineOptions.AssignNumberOptions(
  const APitching,
  AMinimumValuePerc: TPercentageRange0_100;
  const ACarryDigitPerc: TCarryDigitPositionArray;
  const AOddEvenStyle: TOddEvenStyle;
  const APrimeNumberStyle: TPrimeNumberStyle;
  const AZeroPractive,
  AApplyTables: Boolean;
  const ALargerValueStyle: TLargerValueStyle
  );
begin
  FOptionPitching := APitching;
  FOptionMinimumValuePerc := AMinimumValuePerc;
  FOptionCarryDigitPerc := ACarryDigitPerc;
  FOptionOddEvenStyle := AOddEvenStyle;
  FOptionPrimeNumberStyle := APrimeNumberStyle;
  FOptionZeroPractice := AZeroPractive;
  FOptionApplyTables := AApplyTables;
  FOptionLargerValues := ALargerValueStyle;
end;

procedure TCustomProblemEngineOptions.AssignDecimalOptions(
  const AMaxNumberOfDecimals: TDecimalDigits;
  const ADecimalsVary: Boolean;
  const ADecimalsOccurencePerc: TDecimalDisplayStyleArray;
  const AMoneyStyle: TMoneyStyle;
  const APercentageStyle: TPercentageStyle;
  const APercentageAllocPerc: TPercentageRange0_100;
  const AAllowMinValueMod: boolean
  );
var
  iCheck: Integer;
  eCheck: TDecimalDisplayStyle;
begin
  FOptionMaxNumberOfDecimals := AMaxNumberOfDecimals;
  FOptionDecimalsVary := ADecimalsVary;

  iCheck := 0;
  for eCheck := Low(TDecimalDisplayStyle) to High(TDecimalDisplayStyle) do
    iCheck := iCheck + ADecimalsOccurencePerc[eCheck];

  Assert(iCheck > 0);

  FOptionDecimalOccPerc := ADecimalsOccurencePerc;
  CorrectDecimalOccPercTo100({AMakeAllValuesEqual=}False);

  FOptionMoneyStyle := AMoneyStyle;
  FOptionPercentageStyle := APercentageStyle;
  FOptionPercentageAllocPerc := APercentageAllocPerc;
  FOptionAllowMinValueMod := AAllowMinValueMod;
end;

procedure TCustomProblemEngineOptions.AssignFractionOptionsUsingTemplate(
  const AGenerateStyle: TFractionDenominatorGenerateStyle;
  const AMaxDenValue,
  AFractionValuesInBits: Integer;
  const ADenMaxSegmentValue: TDenominatorValueSegment;
  const AStartupSegmentStyle: TFractionStartupSegmentStyle;
  const ATemplate: TFractionAdvSettingsTemplateStyle
  );

  procedure _AssignTemplateSettings(
    _CountStyleSubtract, _CountStyleMultiplyDivide: TFractionDenominatorCountStyle;
    _ValueStyleAddSubtract: TFractionDenominatorValueStyle;
    _HigherDenValues: Boolean;
    _FractionValueLimit: TProblemInteger);
  begin
    AssignFractionOptions(
      AGenerateStyle, // not in Template
      AMaxDenValue, // not in Template
      AFractionValuesInBits, // not in Template
      ADenMaxSegmentValue, // not in Template
      _CountStyleSubtract,
      _CountStyleMultiplyDivide,
      _ValueStyleAddSubtract,
      True, // FOptionFractionsAllowSegmentedDenValues
      _HigherDenValues,
      False, // FOptionFractionsNoValueOnlyFraction,
      AStartupSegmentStyle, // not in Template
      True, // FOptionFractionEnforceValueLimit
      _FractionValueLimit, // FOptionFractionValueLimit
      ATemplate
      );
  end;

begin
  Assert(ATemplate <> fastCustom, 'call AssignFractionOptions instead');

{NO_FORMATTING>}
  case ATemplate of
    fastEasiest:
      _AssignTemplateSettings(fcsAlways1Fraction,     fcsAlways1Fraction,     fdsAlwaysEqual,          {_HigherDenValues=}False, DEFAULT_FRACTION_MAXVALUE_LIMIT);

    fastEasier:
      _AssignTemplateSettings(fcsMore1Than2Fractions, fcsAlways1Fraction,     fdsMoreEqualThanUnequal, {_HigherDenValues=}False, DEFAULT_FRACTION_MAXVALUE_LIMIT);

    fastNormal:
      _AssignTemplateSettings(fcsDontCare,            fcsMore1Than2Fractions, fdsDontCare,             {_HigherDenValues=}False, DEFAULT_FRACTION_MAXVALUE_LIMIT);

    fastHard:
      _AssignTemplateSettings(fcsMore2Than1Fractions, fcsDontCare,            fdsMoreUnequalThanEqual, {_HigherDenValues=}False, DEFAULT_FRACTION_MAXVALUE_LIMIT_HARD);

    fastHardest:
      _AssignTemplateSettings(fcsAlways2Fractions,    fcsMore2Than1Fractions, fdsAlwaysUnequal,        {_HigherDenValues=}True, DEFAULT_FRACTION_MAXVALUE_LIMIT_HARD);
  else
    Assert(False);
  end;
{<NO_FORMATTING}
end;

procedure TCustomProblemEngineOptions.AssignFractionOptions(
  const AGenerateStyle: TFractionDenominatorGenerateStyle;
  const AMaxDenValue,
  AFractionValuesInBits: Integer;
  const ADenMaxSegmentValue: TDenominatorValueSegment;
  const ACountStyleSubtract,
  ACountStyleMultiplyDivide: TFractionDenominatorCountStyle;
  const AValueStyleAddSubtract: TFractionDenominatorValueStyle;
  const AAllowSegmentedDenValues,
  AHigherDenValues,
  ANoValueOnlyFraction: Boolean;
  const AStartupSegmentStyle: TFractionStartupSegmentStyle;
  const AEnforceValueLimit: Boolean;
  const AFractionValueLimit: TProblemInteger;
  const AAdvSettingsTemplateStyleUI: TFractionAdvSettingsTemplateStyle
  );
begin
  FOptionFractionGenerateStyle := AGenerateStyle;
  Assert(AMaxDenValue > 1);
  Assert(AMaxDenValue <= MAX_FRACTION_VALUE);
  FOptionFractionMaxDenValue := AMaxDenValue;
  FOptionFractionValuesInBits := AFractionValuesInBits;
  Assert(ADenMaxSegmentValue > 0);
  FOptionFractionDenMaxSegmentValue := ADenMaxSegmentValue;

  FOptionFractionDenCountSubtract := ACountStyleSubtract;
  FOptionFractionDenCountMultiplyDivide := ACountStyleMultiplyDivide;

  FOptionFractionDenValueStyleAddSubtract := AValueStyleAddSubtract;

  FOptionFractionsAllowSegmentedDenValues := AAllowSegmentedDenValues;
  FOptionFractionsHigherDenValues := AHigherDenValues;
  FOptionFractionsNoValueOnlyFraction := ANoValueOnlyFraction;

  FOptionFractionStartupSegmentStyle := AStartupSegmentStyle;

  FOptionFractionEnforceValueLimit := AEnforceValueLimit;
  FOptionFractionValueLimit := AFractionValueLimit;

  FOptionFractionAdvSettingsTemplateStyleUI := AAdvSettingsTemplateStyleUI;
end;

procedure TCustomProblemEngineOptions.AssignUnitOptions(
  const AEnableUnitsLength,
  AEnableUnitsWeight,
  AEnableUnitsVolume: TPvUnitRangeArray;
  const AMaxVisibleDecimals: TDecimalDigits;
  const AUnitValueStyle: TUnitValueStyle;
  const AUnitAnswerStyle: TUnitAnswerStyle
  );
var
  i: TPvUnitRange;
  bFound: Boolean;
begin
  // validity
  for i := Low(TPvUnitRange) to High(TPvUnitRange) do
  begin
    if AEnableUnitsLength[i] then
      Assert(VALID_DISTANCE_UNITS[i]);
    if AEnableUnitsWeight[i] then
      Assert(VALID_WEIGHT_UNITS[i]);
    if AEnableUnitsVolume[i] then
      Assert(VALID_VOLUME_UNITS[i]);
  end;

  // at least 1 needs to be enabled
  bFound := False;
  for i := Low(TPvUnitRange) to High(TPvUnitRange) do
    if AEnableUnitsLength[i] then
      bFound := True;

  Assert(bFound);

  bFound := False;
  for i := Low(TPvUnitRange) to High(TPvUnitRange) do
    if AEnableUnitsWeight[i] then
      bFound := True;

  Assert(bFound);

  bFound := False;
  for i := Low(TPvUnitRange) to High(TPvUnitRange) do
    if AEnableUnitsVolume[i] then
      bFound := True;

  Assert(bFound);

  FOptionEnableUnitsLength := AEnableUnitsLength;
  FOptionEnableUnitsWeight := AEnableUnitsWeight;
  FOptionEnableUnitsVolume := AEnableUnitsVolume;

  Assert(AMaxVisibleDecimals <= High(TPvUnitRange));
  FOptionUnitsMaxVisibleDecimals := AMaxVisibleDecimals;

  FoptionUnitValueStyle := AUnitValueStyle;
  FOptionUnitAnswerStyle := AUnitAnswerStyle;
end;

procedure TCustomProblemEngineOptions.AssignOtherOptions(
  const AHistory: TMatchStyle;
  const AAvoidEasyValues,
  AAvoidValuesTooClose: boolean
  );
begin
  FOptionHistory := AHistory;

  FOptionAvoidEasyValues := AAvoidEasyValues;
  FOptionAvoidValuesTooClose := AAvoidValuesTooClose;
end;

procedure TCustomProblemEngineOptions.WizardAssignPercAllCarryDigits(const AAllValuesPerc: Integer);
var
  i: Integer;
begin
  for i := Low(FOptionCarryDigitPerc) to High(FOptionCarryDigitPerc) do
    FOptionCarryDigitPerc[i] := AAllValuesPerc;
end;

procedure TCustomProblemEngineOptions.WizardAssignOptions(const APitching, AMinimumValuePerc: TPercentageRange0_100);
begin
  FOptionPitching := APitching;
  FOptionMinimumValuePerc := AMinimumValuePerc;
end;

procedure TCustomProblemEngineOptions.WizardAssignMoneyStyle(const AMoneyStyle: TMoneyStyle);
begin
  Assert(FOptionDecimalOccPerc[ddsMoney] > 0);

  FOptionMoneyStyle := AMoneyStyle;
  // this call will enable money if it isn't
  WizardAssignDecimalOptionsAndModifyOtherPars(0);
end;

procedure TCustomProblemEngineOptions.WizardAssignPercentageStyle(const APercentageStyle: TPercentageStyle);
begin
  FOptionPercentageStyle := APercentageStyle;
end;

procedure TCustomProblemEngineOptions.WizardAssignDecimalOptionsAndModifyOtherPars(
  const AMaxNumberOfDecimals: TDecimalDigits);
var
  a: TDecimalDisplayStyleArray;
  j: TDecimalDisplayStyle;
begin
  for j := Low(TDecimalDisplayStyle) to High(TDecimalDisplayStyle) do
    a[j] := 0;

  if (FOptionMoneyStyle = myNone) and (FOptionPercentageStyle = pcNone) then
  begin
    if AMaxNumberOfDecimals = 0 then
      a[ddsNonDecimals] := 100;
    if AMaxNumberOfDecimals > 0 then
      a[ddsDecimals] := 100;
  end
  else
  begin
    // money or percentage style
    if FOptionMoneyStyle > myNone then
      a[ddsMoney] := 100;
  end;

  // can't be enabled at the same time with wizard
  if AMaxNumberOfDecimals > 0 then
  begin
    Assert(FOptionMoneyStyle = myNone);
    Assert(FOptionPercentageStyle = pcNone);
  end;

  AssignDecimalOptions(AMaxNumberOfDecimals, True, a, FOptionMoneyStyle, FOptionPercentageStyle, 100, True);
end;

procedure TCustomProblemEngineOptions.CopyFrom(const ASource: TCustomProblemEngineOptions);
begin
  Assert(Assigned(ASource));

  AssignNumberOptions(
    ASource.iOptionPitching,
    ASource.iOptionMinimumValuePerc,
    ASource.aOptionCarryDigitPerc,
    ASource.eOptionOddEvenStyle,
    ASource.eOptionPrimeNumberStyle,
    ASource.bOptionZeroPractice,
    ASource.bOptionApplyTables,
    ASource.eOptionLargerValues
    );

  AssignDecimalOptions(
    ASource.iOptionMaxNumberOfDecimals,
    ASource.bOptionDecimalsVary,
    ASource.aOptionDecimalOccPerc,
    ASource.eOptionMoneyStyle,
    ASource.eOptionPercentageStyle,
    ASource.iOptionPercentageAllocPerc,
    ASource.bOptionAllowMinValueMod
    );

  AssignFractionOptions(
    ASource.eOptionFractionGenerateStyle,
    ASource.iOptionFractionMaxDenValue,
    ASource.iOptionFractionValuesInBits,
    ASource.iOptionFractionDenMaxSegmentValue,
    ASource.eOptionFractionDenCountSubtract,
    ASource.eOptionFractionDenCountMultiplyDivide,
    ASource.eOptionDenValueStyleAddSubtract,
    ASource.bOptionFractionsAllowSegmentedDenValues,
    ASource.bOptionFractionsHigherDenValues,
    ASource.bOptionFractionsNoValueOnlyFraction,
    ASource.eOptionFractionStartupSegmentStyle,
    ASource.bOptionFractionEnforceValueLimit,
    ASource.iOptionFractionValueLimit,
    ASource.eOptionFractionAdvSettingsTemplateStyle
    );

  AssignUnitOptions(
    ASource.aOptionEnableUnitsLength,
    ASource.aOptionEnableUnitsWeight,
    ASource.aOptionEnableUnitsVolume,
    ASource.iOptionUnitsMaxVisibleDecimals,
    ASource.eOptionUnitValueStyle,
    ASource.eOptionUnitAnswerStyle
    );

  AssignOtherOptions(
    ASource.eOptionHistory,
    ASource.bOptionAvoidEasyValues,
    ASource.bOptionAvoidValuesTooClose
    );
end;

class function TCustomProblemEngineOptionsEx.ConvertProblemValueToEndValue(const AProblemValue: TProblemInteger;
  const AEndValue: TProblemInteger): TProblemInteger;
var
  sValue, sEndValue: string;
  i: Integer;
begin
  Assert(AEndValue < 100);
  if AEndValue > AProblemValue then
  begin
    Result := AProblemValue;
    Exit;
  end;

  sValue := IntToStr(AProblemValue);
  // v4.4.0 fix: values ending with .05 and .09 were never generated
  sEndValue := Format('%.*d', [{Length}2, AEndValue]);

  if Length(sEndValue) = 1 then
    sEndValue := '0' + sEndvalue;

  i := Length(sValue) - Length(sEndValue);

  if i < 0 then
  begin
    Result := AProblemValue;
    Exit;
  end;

  sValue := Copy(sValue, 1, i) + sEndValue;

  Result := StrToInt(sValue);
end;

function TCustomProblemEngineOptionsEx.FractionsComplyWithOptions(
  const AProblemType: TProblemTypeRange;
  const AMaxDenValueSegment: TDenominatorValueSegment;
  const AValueA, AValueB, AAnswer: TProblemValue;
  const ALowPriority: Boolean): Boolean;
begin
  Result := True;

  if (AValueA.eStyle = vsFraction) or (AValueB.eStyle = vsFraction) or (AAnswer.eStyle = vsFraction) then
  begin
    // equal/unequal denominator values
    if ALowPriority then
      if (AProblemType = PT_ADD) or (AProblemType = PT_SUBTRACT) then
        case FOptionFractionDenValueStyleAddSubtract of
          fdsAlwaysEqual:
            if (AValueA.eStyle = vsFraction) and (AValueB.eStyle = vsFraction) then
              if (AValueA.iDenominator)<>(AValueB.iDenominator) then
                Result := False;

          fdsAlwaysUnequal:
            if (AValueA.eStyle = vsFraction) and (AValueB.eStyle = vsFraction) then
              if (AValueA.iDenominator) = (AValueB.iDenominator) then
                Result := False;
        else
        // ignore other values
        end;

    // enforce option only 1 value: 1 1/2 + 3/4
    if FOptionFractionsNoValueOnlyFraction and ALowPriority then
      if (AValueA.eStyle = vsFraction) and (AValueB.eStyle = vsFraction) then
        if (AValueA.iValue > 0) and (AValueB.iValue > 0) then
          Result := False;

    // find invalid denominators
    if AValueA.eStyle = vsFraction then
    begin
      if not GetIsFractionDenominatorEnabled(AValueA.iDenominator) then
        Result := False;
      if AValueA.iDenominatorValueSegment > AMaxDenValueSegment then
        Result := False;
    end;

    if AValueB.eStyle = vsFraction then
    begin
      if not GetIsFractionDenominatorEnabled(AValueB.iDenominator) then
        Result := False;
      if AValueB.iDenominatorValueSegment > AMaxDenValueSegment then
        Result := False;

      if AProblemType = PT_DIVIDE then
      begin
        if AValueB.iValue * AValueB.iNumerator > High(TFractionInteger) then
          Result := False;

        // example
        // 2 1/2 : 3 7/10 -> 2 1/2 * 10/(3*7) = 2 1/2 * 10/21
        // so see if denvalue of 21 is allowed
        if Result then // check Result here to avoid range check errors/ensure valid denomitor
          if AValueB.iValue * AValueB.iNumerator > 1 then // valid denominator
            if TProblemValue.CalculateDenominatorValueSegment(
              {ADenominator=}AValueB.iValue * AValueB.iNumerator) > AMaxDenValueSegment then
              Result := False;
      end;
    end;

    if AAnswer.eStyle = vsFraction then
    begin
      if not GetIsFractionDenominatorEnabled(AAnswer.iDenominator) then
        Result := False;
      if AAnswer.iDenominatorValueSegment > AMaxDenValueSegment then
        Result := False;
    end;
  end;
end;

// TODO -cRefactoring: Use parameter with type TProblem, instead of individual problemtype/probemvalue parameters  
function TCustomProblemEngineOptionsEx.ProblemCompliesWithOptions(
  const AProblemType: TProblemTypeRange;
  const AMaximumAnswer: TProblemInteger;
  const AForceMaxDenValueSegment: TDenominatorValueSegment;
  const APriorityCtr: Integer;
  const AHistoryList: TProblemList;
  const AProblemValueA, AProblemValueB: TProblemValue): Boolean;
var
  pvAnswer: TProblemValue;
  prCheckingProblem: TProblem;
  pvTempProblemA, pvTempProblemB: TProblemValue;

  // this function checks for invalid values like 0 etc.
  function _GetHasNoInvalidValues: Boolean;
  begin
    Result := True;

    // TODO -cRefactoring: Call IsValid() and IsFractionValid() functions here, instead of duplicating conditions

    // v3.0.4
    // this also covers FOptionFractionsNoValueOnlyFraction
    if ((pvTempProblemA.iValue = 0) and (pvTempProblemA.eStyle <> vsFraction))
      or ((pvTempProblemB.iValue = 0) and (pvTempProblemB.eStyle <> vsFraction)) then
    begin
      pvTempProblemA.iValue := 1;
      pvTempProblemB.iValue := 1;
      Result := False;
    end;

    if ((pvTempProblemA.iNumerator = 0) and (pvTempProblemA.eStyle = vsFraction))
      or ((pvTempProblemB.iNumerator = 0) and (pvTempProblemB.eStyle = vsFraction)) then
    begin
      pvTempProblemA.iValue := 1;
      pvTempProblemB.iValue := 1;
      Result := False;
    end;

    // v3.0.4
    // remove values like 1 x 10; 13 x 1; 45 / 1
    if APriorityCtr < LOW_PRIORITY then
    begin
      if (AProblemType = PT_MULTIPLY) then
      begin
        if bOptionApplyTables then
        begin
          // v4.0.0 only when using tables, remove 1 if valueB is not a normal value
          if ((pvTempProblemB.eStyle <> vsNormal) or (pvTempProblemB.iDecimals > 0))
            and (pvTempProblemA.eStyle = vsNormal) then
            if (pvTempProblemA.iValue = 1) and (pvTempProblemA.iDecimals = 0) then
              Result := False;
          // ...and remove 1 if valueA is not a normal value
          if ((pvTempProblemA.eStyle <> vsNormal) or (pvTempProblemA.iDecimals > 0))
            and (pvTempProblemB.eStyle = vsNormal) then
            if (pvTempProblemB.iValue = 1) and (pvTempProblemB.iDecimals = 0) then
              Result := False;
        end
        else
        begin
          // no tables, always remove 1
          if (pvTempProblemA.eStyle = vsNormal) then
            if (pvTempProblemA.iValue = 1) and (pvTempProblemA.iDecimals = 0) then
              Result := False;

          if (pvTempProblemB.eStyle = vsNormal) then
            if (pvTempProblemB.iValue = 1) and (pvTempProblemB.iDecimals = 0) then
              Result := False;
        end;
      end;

      if (AProblemType = PT_DIVIDE) then
      begin
        if bOptionApplyTables then
        begin
          // v4.0.0 only when using tables, remove 1 if valueA is not a normal value
          if ((pvTempProblemA.eStyle <> vsNormal) or (pvTempProblemA.iDecimals > 0))
            and (pvTempProblemB.eStyle = vsNormal) then
            if (pvTempProblemB.iValue = 1) and (pvTempProblemB.iDecimals = 0) then
              Result := False;
        end
        else
        begin
          // no tables, always remove 1
          if (pvTempProblemB.eStyle = vsNormal) then
            if (pvTempProblemB.iValue = 1) and (pvTempProblemB.iDecimals = 0) then
              Result := False;
        end;

        if (pvAnswer.eStyle = vsNormal) then
          if (pvAnswer.iValue = 1) and (pvAnswer.iDecimals = 0) then
            Result := False;
      end;

      // v4.4.0 fix: accept "No value fraction" here, like 1|2 or 3|4
      if (pvAnswer.iValue = 0) and (pvAnswer.eStyle <> vsFraction) then
        Result := False;
    end;
  end; // _GetHasNoInvalidValues

  function _GetCarryDigitsValid: Boolean;
  var
    i: Integer;
    eRequiredCarryDigit: TProblemCarryDigit;
    eCarryDigitForPosition: TProblemCarryDigit;
  begin
    Result := True;

    for i := Low(FOptionCarryDigitPerc) to High(FOptionCarryDigitPerc) do
    begin
      // carry digits
      // 'tientalpassering'

      case FOptionCarryDigitPerc[i] of
        1: // =minimum %
          eRequiredCarryDigit := pcdNoCarryDigit;

        2..98: // %
          begin
            // do this first to avoid a warning, even though it's not always useds
            if (FOptionCarryDigitPerc[i] > 50) then
              eRequiredCarryDigit := pcdCarryDigit
            else
              eRequiredCarryDigit := pcdNoCarryDigit;

            // v4.4.0: improved/fixed carry digit calculation
            // Example: 98% -> Abs(98-50)=48
            // Example: 50% -> Abs(50-50)=0
            // Example:  2% -> Abs( 2-50)=48
            if (Random(97) + 2) div 2 > Abs(FOptionCarryDigitPerc[i] - 50) then
              Continue;
          end;

      else
        // >= 99 // %
        eRequiredCarryDigit := pcdCarryDigit;
      end;

      // v4.4.0 fix: Use truncated value instead of FValue (fix for decimals)
      case AProblemType of
        PT_ADD:
          begin
            eCarryDigitForPosition :=
              GetCarryDigitWhenAdding(pvTempProblemA.GetTruncatedValue, pvTempProblemB.GetTruncatedValue, i);

            if eRequiredCarryDigit = pcdNoCarryDigit then
              if eCarryDigitForPosition = pcdCarryDigit then
                Result := False;

            if eRequiredCarryDigit = pcdCarryDigit then
              if eCarryDigitForPosition = pcdNoCarryDigit then
                Result := False;
          end;

        PT_SUBTRACT:
          begin
            eCarryDigitForPosition :=
              GetCarryDigitWhenSubtracting(pvTempProblemA.GetTruncatedValue, pvTempProblemB.GetTruncatedValue, i);

            if eRequiredCarryDigit = pcdNoCarryDigit then
              if eCarryDigitForPosition = pcdCarryDigit then
                Result := False;

            if eRequiredCarryDigit = pcdCarryDigit then
              if eCarryDigitForPosition = pcdNoCarryDigit then
                Result := False;
          end;
      end;
    end;
  end; // _GetCarryDigitsValid

  function _GetValuesNotTooEasy: Boolean;
  var
    bProblemIsEasy: Boolean;
  begin
    // v3.0.4
    if (pvTempProblemA.eStyle = vsFraction) or (pvTempProblemA.eStyle = vsFraction) then
      if FOptionFractionsNoValueOnlyFraction then
      begin
        Result := True;
        Exit;
      end;

    bProblemIsEasy := False;

    case AProblemType of
      PT_ADD, PT_SUBTRACT:
        begin
          if (pvTempProblemB.iValue mod 10) = 0 then
            bProblemIsEasy := True;
          if (pvTempProblemA.iValue mod 100 = 0) or (pvTempProblemB.iValue mod 100 = 0) then
            bProblemIsEasy := True;
        end;

      PT_MULTIPLY:
        begin
          if (pvTempProblemA.iValue mod 10) = 0 then
            bProblemIsEasy := True;
          if (pvTempProblemB.iValue mod 10) = 0 then
            bProblemIsEasy := True;
          if ((pvTempProblemA.iValue > 97) and (pvTempProblemA.iValue < 103))
            or ((pvTempProblemB.iValue > 97) and (pvTempProblemB.iValue < 103)) then
            bProblemIsEasy := True;
          if ((pvTempProblemA.iValue > 198) and (pvTempProblemA.iValue < 202))
            or ((pvTempProblemB.iValue > 198) and (pvTempProblemB.iValue < 202)) then
            bProblemIsEasy := True;
        end;

      PT_DIVIDE:
        begin
          if ((pvTempProblemB.iValue mod 10) = 0) or ((pvTempProblemB.iValue mod 25) = 0) then
            bProblemIsEasy := True;
        end;
    else
      Assert(False);
    end;

    Result := not bProblemIsEasy;

    // ignore result in 25% of the cases
    if (Random(100) >= 75) then
      Result := True;
  end; // _GetValuesNotTooEasy

  function _ValuesNotTooClose: Boolean;
  var
    iFluctuation: Integer;
  begin
    Result := True;

    // avoid division by zero
    if pvTempProblemB.iValue = 0 then
      Exit;

    // do not perform this check with low values
    if AMaximumAnswer <= MAX_MULTIPLICATIONTABLE_TOTAL then
      Exit;

    iFluctuation := Random(10);
    if iFluctuation > 1 then
    begin
      if (AProblemType = PT_ADD) or (AProblemType = PT_SUBTRACT) then
      begin
        if (Round(pvTempProblemA.iValue * 100 / pvTempProblemB.iValue) >= 95)
          and (Round(pvTempProblemA.iValue * 100 / pvTempProblemB.iValue) <= 105) then
          Result := False;
      end;

      if (AProblemType = PT_MULTIPLY) then
      begin
        if (Round(pvTempProblemA.iValue * 100 / pvTempProblemB.iValue) >= 90)
          and (Round(pvTempProblemA.iValue * 100 / pvTempProblemB.iValue) <= 110) then
          Result := False;
      end;

      if (AProblemType = PT_DIVIDE) then
      begin
        if (Round(pvTempProblemA.iValue * 100 / pvTempProblemB.iValue) >= 95)
          and (Round(pvTempProblemA.iValue * 100 / pvTempProblemB.iValue) <= 105) then
          Result := False;
      end;

      if (pvTempProblemA.iValue = pvTempProblemB.iValue) then
        Result := False;
    end;

    if iFluctuation > 7 then
    begin
      if (AProblemType = PT_ADD) or (AProblemType = PT_SUBTRACT) then
      begin
        if (Round(pvTempProblemA.iValue * 100 / pvTempProblemB.iValue) >= 90)
          and (Round(pvTempProblemA.iValue * 100 / pvTempProblemB.iValue) <= 110) then
          Result := False;
      end;

      if (AProblemType = PT_MULTIPLY) then
      begin
        if (Round(pvTempProblemA.iValue * 100 / pvTempProblemB.iValue) >= 90)
          and (Round(pvTempProblemA.iValue * 100 / pvTempProblemB.iValue) <= 110) then
          Result := False;
      end;

      if (AProblemType = PT_DIVIDE) then
      begin
        if (Round(pvTempProblemA.iValue * 100 / pvTempProblemB.iValue) >= 90)
          and (Round(pvTempProblemA.iValue * 100 / pvTempProblemB.iValue) <= 110) then
          Result := False;
      end;
    end;
  end; // _ValuesNotTooClose

  // this subfunction evaluates the generated problemA and problemB values
  // against the prime number options
  function _GetPrimeNumbersValid: Boolean;

    // This subfunction returns True if iNumber is a prime number
    // otherwise it returns False
    function __GetIsPrimeNumber(const AValue: Integer): Boolean;
    var
      i, iMax: Integer;
    begin
      Result := True;
      iMax := Round(Sqrt(AValue) + 1);
      for i := 2 to iMax do
      begin
        if AValue mod i = 0 then
        begin
          Result := False;
          Break;
        end;
      end;
    end;

  begin
    Result := True;

    if FOptionPrimeNumberStyle <> pnAll then
    begin
      if FOptionPrimeNumberStyle = pnOnlyPrimes then
      begin
        if (not __GetIsPrimeNumber(pvTempProblemA.iValue)) then
          Result := False;
        if (not __GetIsPrimeNumber(pvTempProblemB.iValue)) then
          Result := False;
      end
      else
      begin
        if (__GetIsPrimeNumber(pvTempProblemA.iValue)) then
          Result := False;
        if (__GetIsPrimeNumber(pvTempProblemB.iValue)) then
          Result := False;
      end;
    end;
  end; // _GetPrimeNumbersValid

  function _GetOddEvenValid: Boolean;
  begin
    Result := True;

    case FOptionOddEvenStyle of
      oeAll:
        ; // do nothing
      oeOnlyEven:
        begin
          if pvTempProblemA.iValue mod 2 <> 0 then
            Result := False;
          if pvTempProblemB.iValue mod 2 <> 0 then
            Result := False;
        end;

      oeAtLeastOneEven:
        if (pvTempProblemA.iValue mod 2 <> 0) and (pvTempProblemB.iValue mod 2 <> 0) then
          Result := False;

      oeAtLeastOneOdd:
        if (pvTempProblemA.iValue mod 2 = 0) and (pvTempProblemB.iValue mod 2 = 0) then
          Result := False;

      oeOnlyOdd:
        begin
          if pvTempProblemA.iValue mod 2 = 0 then
            Result := False;
          if pvTempProblemB.iValue mod 2 = 0 then
            Result := False;
        end;
    else
      Assert(False);
    end;
  end; // _GetOddEvenValid

  function _GetCompliesToSignificantValue(const ACheckValue: TProblemInteger): Boolean;
  begin
    Result := True;

    case FOptionLargerValues of
      // valid:   1234000
      // invalid: 1234500
      lv4SignificantDigits:
        begin
          if ACheckValue >= Power10(4) then
            Result := ACheckValue mod Power10(1) = 0;
          if ACheckValue >= Power10(5) then
            Result := ACheckValue mod Power10(2) = 0;
          if ACheckValue >= Power10(6) then
            Result := ACheckValue mod Power10(3) = 0;
        end;

      // valid:   1230000
      // invalid: 1234000
      lv3SignificantDigits:
        begin
          if ACheckValue >= Power10(3) then
            Result := ACheckValue mod Power10(1) = 0;
          if ACheckValue >= Power10(4) then
            Result := ACheckValue mod Power10(2) = 0;
          if ACheckValue >= Power10(5) then
            Result := ACheckValue mod Power10(3) = 0;
          if ACheckValue >= Power10(6) then
            Result := ACheckValue mod Power10(4) = 0;
        end;

      // valid:   1200000
      // invalid: 1230000
      lv2SignificantDigits:
        begin
          if ACheckValue >= Power10(2) then
            Result := ACheckValue mod Power10(1) = 0;
          if ACheckValue >= Power10(3) then
            Result := ACheckValue mod Power10(2) = 0;
          if ACheckValue >= Power10(4) then
            Result := ACheckValue mod Power10(3) = 0;
          if ACheckValue >= Power10(5) then
            Result := ACheckValue mod Power10(4) = 0;
          if ACheckValue >= Power10(6) then
            Result := ACheckValue mod Power10(5) = 0;
        end;

      // valid:   1000000
      // invalid: 1200000
      lv1SignificantDigits:
        begin
          if ACheckValue >= Power10(1) then
            Result := ACheckValue mod Power10(1) = 0;
          if ACheckValue >= Power10(2) then
            Result := ACheckValue mod Power10(2) = 0;
          if ACheckValue >= Power10(3) then
            Result := ACheckValue mod Power10(3) = 0;
          if ACheckValue >= Power10(4) then
            Result := ACheckValue mod Power10(4) = 0;
          if ACheckValue >= Power10(5) then
            Result := ACheckValue mod Power10(5) = 0;
          if ACheckValue >= Power10(6) then
            Result := ACheckValue mod Power10(6) = 0;
        end;
    else
      Assert(False);
    end;
  end;

  function _GetMoneyStyleValid: Boolean;

    function __CheckEndValues(const AProblemValue: TProblemInteger): Boolean;
    begin
      Result := False;

      // accept all values
      if FOptionMoneyStyle = myAllValues then
      begin
        Result := True;
        Exit;
      end;

      // Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 0))
      Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 0));
      Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 10));
      Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 20));
      Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 25));
      Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 30));
      Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 40));
      Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 50));
      Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 60));
      Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 70));
      Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 75));
      Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 80));
      Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 90));

      if Ord(FOptionMoneyStyle) >= Ord(mySimpleValuesAnd5s) then
      begin
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 5));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 15));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 35));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 45));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 55));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 65));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 85));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 95));
      end;

      if Ord(FOptionMoneyStyle) >= Ord(mySimpleValuesAnd5And9s) then
      begin
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 9));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 19));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 29));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 39));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 49));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 59));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 69));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 79));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 89));
        Result := Result or (AProblemValue = ConvertProblemValueToEndValue(AProblemValue, 99));
      end;
    end;

  begin
    Result := False;

    Assert(FOptionMoneyStyle <> myNone);

    if (pvTempProblemA.eStyle = vsMoney) then
      // no valid result found
      if not __CheckEndValues(pvTempProblemA.iValue) then
        Exit;

    if (pvTempProblemB.eStyle = vsMoney) then
      if not __CheckEndValues(pvTempProblemB.iValue) then
        Exit;

    if (pvAnswer.eStyle = vsMoney) then
      if not __CheckEndValues(pvAnswer.iValue) then
        Exit;

    Result := True;
  end; // _GetMoneyStyleValid

  function _ValidateUnits: Boolean;

    function __UnitProblemValueIsValid(const AValue: TProblemValue): Boolean;
    begin
      Result := True;

      if AValue.eStyle <> vsUnit then
        Exit;

      if not GetUnitStyleAndSizeAreEnabled(AValue.eUnitStyle, AValue.iUnitSize) then
        Result := False;
      if AValue.iDisplayUnitDecimals > FOptionUnitsMaxVisibleDecimals then
        Result := False;
    end;

  var
    pvDebug: TProblemValue;
    iOldUnitSize: TPvUnitRange;
  begin
    Result := True;

    if (pvTempProblemA.eStyle <> vsUnit) and (pvTempProblemB.eStyle <> vsUnit) and (pvAnswer.eStyle <> vsUnit) then
      Exit;

    if not __UnitProblemValueIsValid(pvTempProblemA) then
      Result := False;

    if not __UnitProblemValueIsValid(pvTempProblemB) then
      Result := False;

    if PROBLEMVALUE_DEBUGGING then
    begin
      Assert(Assigned(prCheckingProblem));
      Assert(pvAnswer.iUnitSize = GetAnswerUnitSizeForProblem(prCheckingProblem));
    end;

    if not __UnitProblemValueIsValid(pvAnswer) then
      Result := False;

    if APriorityCtr < LOW_PRIORITY then
    begin
      if (pvTempProblemA.eStyle = vsUnit) and (pvTempProblemB.eStyle = vsUnit) then
      begin
        case FOptionUnitValueStyle of // value style
          uvsDontCare:
            ; // do nothing
          uvsEqual:
            if pvTempProblemA.iUnitSize <> pvTempProblemB.iUnitSize then
              Result := False;
          uvsUnequal:
            if pvTempProblemA.iUnitSize = pvTempProblemB.iUnitSize then
              Result := False;
          uvsSmallestNonDecimal:
            ; // do nothing
        else
          Assert(False);
        end;
      end;

      if (pvTempProblemA.eStyle = vsUnit) or (pvTempProblemB.eStyle = vsUnit) then
      begin
        case FOptionUnitValueStyle of // value style
          uvsDontCare,
            uvsEqual,
            uvsUnequal: ; // do nothing
          uvsSmallestNonDecimal:
            begin
              if (pvTempProblemA.eStyle = vsUnit) and (pvTempProblemA.iDisplayUnitDecimals > 0) then
                Result := False;
              if (pvTempProblemB.eStyle = vsUnit) and (pvTempProblemB.iDisplayUnitDecimals > 0) then
                Result := False;
            end;
        else
          Assert(False);
        end;
      end;

      if PROBLEMVALUE_DEBUGGING then
      begin
        pvDebug := TProblemValue.Create;
        pvDebug.CopyValues(pvAnswer);
      end
      else
        pvDebug := nil;

      if (pvAnswer.eStyle = vsUnit) then
      begin
        iOldUnitSize := pvAnswer.iUnitSize;
        case FOptionUnitAnswerStyle of // answer style
          uasSmallestValueUnit, uasLargestValueUnit:
            ; // do nothing
          uasSmallestNonDecimal:
            begin
              if (pvAnswer.eStyle = vsUnit) and (pvAnswer.iDisplayUnitDecimals > 0) then
                // answer must be displayed without decimals, so check for values like  2.5mm
                pvAnswer.OptimizeUnitSizeToNonDecimalDisplayValue(
                  FOptionEnableUnitsLength, FOptionEnableUnitsWeight, FOptionEnableUnitsVolume);

              // still has unit decimals...
              if (pvAnswer.eStyle = vsUnit) and (pvAnswer.iDisplayUnitDecimals > 0) then
                Result := False;

              pvAnswer.iUnitSize := iOldUnitSize;
            end;
        else
          Assert(False);
        end;
      end;

      if PROBLEMVALUE_DEBUGGING then
      begin
        Assert(pvDebug.ValuesAreEqualBitwise(pvAnswer));
        pvDebug.Free;
      end;
    end;
  end; // _ValidateUnits

var
  pvTemp: TProblemValue;
  iMaxSegment: TDenominatorValueSegment;
begin
  Assert(Assigned(AProblemValueA));
  Assert(Assigned(AProblemValueB));

  prCheckingProblem := TProblem.Create;
  pvAnswer := TProblemValue.Create;
  pvTempProblemA := TProblemValue.Create;
  pvTempProblemB := TProblemValue.Create;
  try
    pvAnswer.Clear;

    // use a copy, keep the original values intact
    pvTempProblemA.CopyValues(AProblemValueA);
    pvTempProblemB.CopyValues(AProblemValueB);

    // v3.0.4
    pvTempProblemA.RemoveTrailingZeros;
    pvTempProblemB.RemoveTrailingZeros;

    // v4.4.0
    prCheckingProblem.iProblemType := AProblemType;
    prCheckingProblem.pvValueA := pvTempProblemA;
    prCheckingProblem.pvValueB := pvTempProblemB;

    // v4.4.0 readonly improves performance by caching correctanswer
    prCheckingProblem.SetReadOnly;

    Result := prCheckingProblem.IsValid;

    pvAnswer.CopyValues(prCheckingProblem.pvCorrectAnswer);

    pvAnswer.RemoveTrailingZeros;

    if pvAnswer.eStyle = vsUnit then
    begin
      try
        pvAnswer.iUnitSize := GetAnswerUnitSizeForProblem(prCheckingProblem);
      except
        Result := False;
      end;
    end;

    if Result then
      Result := pvAnswer.IsValid;

    if Result then
      Result := _GetHasNoInvalidValues;

    if Result and (APriorityCtr < HIGH_PRIORITY) then
      Result := _GetCarryDigitsValid;

    if Result and FOptionAvoidValuesTooClose and (FOptionMoneyStyle = myNone) then
      Result := _GetValuesNotTooEasy;

    if Result and FOptionAvoidEasyValues then
      // v3.0.4 don't check for this with fractions
      if (pvTempProblemA.eStyle <> vsFraction)
        and (pvTempProblemB.eStyle <> vsFraction)
        and (pvAnswer.eStyle <> vsFraction) then
        Result := _ValuesNotTooClose;

    if Result
      and ((AProblemType = PT_MULTIPLY) or (AProblemType = PT_DIVIDE))
      and bOptionApplyTables then
    begin
      if AProblemType = PT_MULTIPLY then
      begin
        if (pvTempProblemA.iValue > MAX_MULTIPLICATIONTABLE) and (pvTempProblemB.iValue > MAX_MULTIPLICATIONTABLE) then
        begin
          pvTempProblemA.iValue := MAX_MULTIPLICATIONTABLE;
          Result := False;
        end;

        if (pvTempProblemA.iValue * pvTempProblemB.iValue <= MAX_MULTIPLICATIONTABLE * MAX_MULTIPLICATIONTABLE) then
        begin
          if pvTempProblemA.iValue > MAX_MULTIPLICATIONTABLE then
          begin
            pvTempProblemA.iValue := MAX_MULTIPLICATIONTABLE;
            Result := False;
          end;

          if pvTempProblemB.iValue > MAX_MULTIPLICATIONTABLE then
          begin
            pvTempProblemB.iValue := MAX_MULTIPLICATIONTABLE;
            Result := False;
          end;
        end;
      end;

      if AProblemType = PT_DIVIDE then
      begin
        if (pvTempProblemA.iValue > MAX_MULTIPLICATIONTABLE * MAX_MULTIPLICATIONTABLE)
          and (pvTempProblemB.iValue > MAX_MULTIPLICATIONTABLE) then
        begin
          pvTempProblemB.iValue := MAX_MULTIPLICATIONTABLE * MAX_MULTIPLICATIONTABLE;
          pvTempProblemA.iValue := MAX_MULTIPLICATIONTABLE;

          Result := False;
        end;

        if (pvTempProblemA.iValue <= MAX_MULTIPLICATIONTABLE * MAX_MULTIPLICATIONTABLE) and
          ((pvTempProblemB.iValue > MAX_MULTIPLICATIONTABLE) or (pvAnswer.iValue > MAX_MULTIPLICATIONTABLE)) then
        begin
          if pvAnswer.iValue > MAX_MULTIPLICATIONTABLE * MAX_MULTIPLICATIONTABLE then
            pvTempProblemA.iValue := MAX_MULTIPLICATIONTABLE * MAX_MULTIPLICATIONTABLE;
          if pvTempProblemB.iValue > MAX_MULTIPLICATIONTABLE then
            pvTempProblemB.iValue := MAX_MULTIPLICATIONTABLE;

          Result := False;
        end;
      end;
    end;

    if Result and (APriorityCtr < NORMAL_PRIORITY) then
      Result := _GetOddEvenValid;
    if Result and (FOptionPrimeNumberStyle <> pnAll) and
      (APriorityCtr < NORMAL_PRIORITY) then
      Result := _GetPrimeNumbersValid;

    // v4.1.0 larger values
    if Result and (FOptionLargerValues > lvAllSignificantDigits) and (APriorityCtr < NORMAL_PRIORITY) then
    begin
      Result := _GetCompliesToSignificantValue(pvTempProblemA.iValue) and
        _GetCompliesToSignificantValue(pvTempProblemB.iValue) and
        _GetCompliesToSignificantValue(pvAnswer.iValue);
    end;

    // check decimals with options
    if (pvTempProblemA.eStyle <> vsUnit) and (pvTempProblemB.eStyle <> vsUnit) then
    begin
      // -normal values + decimals

      if Result then
      begin
        // normal decimals
        if (pvTempProblemA.eStyle = vsNormal) and (pvTempProblemA.iDecimals > FOptionMaxNumberOfDecimals) then
          Result := False;
        if (pvTempProblemB.eStyle = vsNormal) and (pvTempProblemB.iDecimals > FOptionMaxNumberOfDecimals) then
          Result := False;
        if (pvAnswer.eStyle = vsNormal) and (pvAnswer.iDecimals > FOptionMaxNumberOfDecimals) then
          Result := False;
      end;

      if Result and (APriorityCtr < HIGH_PRIORITY) then
      begin
        // not decimalsvary: either 0 or max decimals
        if (not FOptionDecimalsVary) and (APriorityCtr < NORMAL_PRIORITY) then
        begin
          if prCheckingProblem.GetNumberOfDecimals <> FOptionMaxNumberOfDecimals then
          begin
            if (pvTempProblemA.eStyle = vsNormal) and (pvTempProblemB.eStyle = vsNormal) then
              Result := False;

            // v4.4.0: go easy on percentages with values like 10% 20% 30% etc.
            // example: 20% * 1.26 = 0.2 * 1.26 = 0.252 counts as 3 decimals, but accept this as 4 decimals
            if pvTempProblemA.eStyle = vsPercentage then
            begin
              if pvTempProblemA.HasTrailingZeros then
                // example: accept 10% * 63.2 = 6.32 for 3 decimals
                if prCheckingProblem.GetNumberOfDecimals + 1 <> FOptionMaxNumberOfDecimals then
                  Result := False;

              if not pvTempProblemA.HasTrailingZeros then
                Result := False;
            end;

            if pvTempProblemB.eStyle = vsPercentage then
            begin
              if pvTempProblemB.HasTrailingZeros then
                // example: accept 63.2 * 10% = 6.32 for 3 decimals
                if prCheckingProblem.GetNumberOfDecimals + 1 <> FOptionMaxNumberOfDecimals then
                  Result := False;

              if not pvTempProblemB.HasTrailingZeros then
                Result := False;
            end;
          end;
        end;

        // tables and decimals
        if FOptionApplyTables and (APriorityCtr < NORMAL_PRIORITY) then
        begin
          if AProblemType = PT_MULTIPLY then
          begin
            if (pvTempProblemA.iDecimals <> 0) and (pvTempProblemA.iValue <= MAX_MULTIPLICATIONTABLE) then
              Result := False;
            if (pvTempProblemB.iDecimals <> 0) and (pvTempProblemB.iValue <= MAX_MULTIPLICATIONTABLE) then
              Result := False;
          end;

          if AProblemType = PT_DIVIDE then
          begin
            if (pvTempProblemB.iDecimals <> 0) and (pvTempProblemB.iValue <= MAX_MULTIPLICATIONTABLE) then
              Result := False;
            if (pvAnswer.iDecimals <> 0) and (pvAnswer.iValue <= MAX_MULTIPLICATIONTABLE) then
              Result := False;
          end;
        end;
      end;
    end;

    if OptionApply(ddsFractions) then
    begin
      if FOptionFractionsAllowSegmentedDenValues then
        iMaxSegment := AForceMaxDenValueSegment
      else
        iMaxSegment := High(TDenominatorValueSegment);

      if Result then
        Result := FractionsComplyWithOptions(AProblemType, iMaxSegment,
          pvTempProblemA, pvTempProblemB, pvAnswer, {ALowPriority=} APriorityCtr < NORMAL_PRIORITY);
    end
    else
      // no fractions
      if (pvTempProblemA.eStyle = vsFraction)
        or (pvTempProblemB.eStyle = vsFraction)
        or (pvAnswer.eStyle = vsFraction) then
        Result := False;

    if Result then
      Result := _ValidateUnits;

    if OptionApply(ddsMoney) then
    begin
      if ((pvTempProblemA.eStyle = vsMoney) or (pvTempProblemB.eStyle = vsMoney))
        and (APriorityCtr < HIGH_PRIORITY) then
        if Result then
          Result := _GetMoneyStyleValid;
    end
    else
      // v3.0.4 fix
      if (pvTempProblemA.eStyle = vsMoney) or (pvTempProblemB.eStyle = vsMoney) or (pvAnswer.eStyle = vsMoney) then
        Result := False;

    // percentages check added v3.0.4
    if FOptionPercentageStyle <> pcNone then
    begin
      pvTemp := nil;

      if pvTempProblemA.eStyle = vsPercentage then
        pvTemp := pvTempProblemA;
      if pvTempProblemB.eStyle = vsPercentage then
        pvTemp := pvTempProblemB;

      if Result and Assigned(pvTemp) then
      begin
        case FOptionPercentageStyle of
          pcSimpleValues:
            // 10, 20, 30, 40, 50, 60, 70, 80 ,90
            Result := pvTemp.iValue mod 10 = 0;

          pcSimpleValuesAnd5s:
            // like pcSimpleValues and
            // 5, 15, 25, 35, 45, 55, 65, 75, 85, 95
            Result := pvTemp.iValue mod 5 = 0;

          pcSimpleValuesAnd5AndLow:
            // like pcSimpleValuesAnd5s and
            // 1, 2, 3, 4, 6, 7, 8, 9
            Result := (pvTemp.iValue mod 5 = 0) or (pvTemp.iValue < 10);

          pcAllValues:
            // 1..99
            Result := pvTemp.iValue < 100; // do nothing
        else
          Assert(False);
        end;
      end;
    end
    else
      if (pvTempProblemA.eStyle = vsPercentage) or (pvTempProblemB.eStyle = vsPercentage) then
        Result := False;

    // find problem in history
    if Result and Assigned(AHistoryList) then
      if (APriorityCtr < NORMAL_PRIORITY)
      // v3.0.5 v4.0.0 faster this way
      and (not FOptionApplyTables) then
      begin
        if AHistoryList.FindMatch(prCheckingProblem, FOptionHistory) <> -1 then
          Result := False;
      end
      else
        // after a while...
        // Note: ABORTPROBLEM_PRIORITY is the abort condition in ProblemCompliesWithOptions
        // this abort leads to the event FOnCouldNotRuleOutDuplicates fired below
        if (APriorityCtr <= ABORTPROBLEM_PRIORITY) then
        begin
          // ..try to find only exact matches
          if AHistoryList.FindMatch(prCheckingProblem, msExactOnly) <> -1 then
            Result := False;
        end
        else
        begin
          // and a after a little while more: don't check at all
          // but let know there went something wrong
          try
            Assert(Assigned(FOnCouldNotRuleOutDuplicates));
          except
          end;

          if Assigned(FOnCouldNotRuleOutDuplicates) then
          begin
            FOnCouldNotRuleOutDuplicates(Self);
            // v3.0.5 v4.0.0 don't accept this problem
            Result := False;
          end;
        end;

    // v4.4.0 fix/changed maximum values
    if Result then
      // checks valueA, valueB, answer etc.
      Result := prCheckingProblem.GetHighestValueAsIntConvention <= AMaximumAnswer;

    // v4.4.0: enforce minimum values changed
    if Result and GetEnforceMinimumProblemValue(AProblemType, AMaximumAnswer,
      {AIsFraction=}(pvTempProblemA.eStyle = vsFraction) or (pvTempProblemB.eStyle = vsFraction)
      or (pvAnswer.eStyle = vsFraction)) then
      if (APriorityCtr < NORMAL_PRIORITY) then
      begin
        Result := prCheckingProblem.GetHighestValueAsIntConvention >
          Trunc(AMaximumAnswer * FOptionMinimumValuePerc / 100);
      end;

  finally
    FreeAndNil(pvAnswer);
    FreeAndNil(prCheckingProblem);
    FreeAndNil(pvTempProblemA);
    FreeAndNil(pvTempProblemB);
  end;
end;

procedure TCustomProblemEngineOptionsEx.RemoveFractionsNonCompliantWithOptions(const ASource: TProblemList);
var
  i: Integer;
begin
  i := ASource.Count - 1;
  while i >= 0 do
  begin
    if not FractionsComplyWithOptions(
      ASource[i].iProblemType,
      High(TDenominatorValueSegment),
      ASource[i].pvValueA,
      ASource[i].pvValueB,
      ASource[i].pvCorrectAnswer,
      {ALowPriority=}False) then
      ASource.Delete(i);
    Dec(i);
  end;
end;

{ TProblemEngine }

procedure TProblemEngine.AfterConstruction;
begin
  inherited;

  Randomize;
end;

// v4.4.0
function TProblemEngine.GetAcceptGeneratedProblem(const AStyle: TDecimalDisplayStyle;
  const AGeneratedProblem: TProblem; const AGeneratedPercentages: Boolean): Boolean;

  function _AllValueStylesNotEqualTo(const AValueStyle: TValueStyle): Boolean;
  begin
    Result := (AGeneratedProblem.pvValueA.eStyle <> AValueStyle)
      and (AGeneratedProblem.pvValueB.eStyle <> AValueStyle)
      and (AGeneratedProblem.pvCorrectAnswer.eStyle <> AValueStyle);

  end;

begin
  Result := True;

  case AStyle of
    ddsNonDecimals:
      if AGeneratedPercentages and (AGeneratedProblem.iProblemType = PT_MULTIPLY) then
      begin
        // v4.4.0 fix: percentages are ok here
        if (AGeneratedProblem.pvValueA.eStyle <> vsNormal) and (AGeneratedProblem.pvValueB.eStyle <> vsNormal) then
          Result := False;
        if (AGeneratedProblem.pvValueA.eStyle = vsPercentage) and (AGeneratedProblem.pvValueA.iDecimals <> 2) then
          Result := False;
        if (AGeneratedProblem.pvValueB.eStyle = vsPercentage) and (AGeneratedProblem.pvValueB.iDecimals <> 2) then
          Result := False;
        if (AGeneratedProblem.pvValueA.eStyle = vsNormal) and (AGeneratedProblem.pvValueA.iDecimals > 0) then
          Result := False;
        if (AGeneratedProblem.pvValueB.eStyle = vsNormal) and (AGeneratedProblem.pvValueB.iDecimals > 0) then
          Result := False;
        if (AGeneratedProblem.pvCorrectAnswer.eStyle <> vsNormal) then
          Result := False;
        if (AGeneratedProblem.pvCorrectAnswer.iDecimals > 0) then
          Result := False;
      end
      else
      begin
        if (AGeneratedProblem.pvValueA.eStyle <> vsNormal) and (AGeneratedProblem.pvValueB.eStyle <> vsNormal) then
          Result := False;
        if (AGeneratedProblem.pvCorrectAnswer.eStyle <> vsNormal) then
          Result := False;
        if (AGeneratedProblem.pvValueA.iDecimals > 0) or (AGeneratedProblem.pvValueB.iDecimals > 0) then
          Result := False;
        if (AGeneratedProblem.pvCorrectAnswer.iDecimals > 0) then
          Result := False;
      end;

    ddsDecimals:
      begin
        if _AllValueStylesNotEqualTo(vsNormal) then
          Result := False;

        if AGeneratedPercentages then
        begin
          if ((AGeneratedProblem.pvValueA.eStyle = vsPercentage) and (AGeneratedProblem.pvValueA.iDecimals = 2))
            and (AGeneratedProblem.pvValueB.iDecimals = 0)
            and (AGeneratedProblem.pvCorrectAnswer.iDecimals = 0) then
            Result := False;

          if ((AGeneratedProblem.pvValueB.eStyle = vsPercentage) and (AGeneratedProblem.pvValueB.iDecimals = 2))
            and (AGeneratedProblem.pvValueA.iDecimals = 0)
            and (AGeneratedProblem.pvCorrectAnswer.iDecimals = 0) then
            Result := False;
        end
        else
        begin
          if (AGeneratedProblem.pvValueA.iDecimals = 0) and (AGeneratedProblem.pvValueB.iDecimals = 0)
            and ((AGeneratedProblem.pvCorrectAnswer.iDecimals = 0)) then
            Result := False;
        end;
      end;

    ddsMoney:
      if (AGeneratedProblem.pvValueA.eStyle <> vsMoney) and (AGeneratedProblem.pvValueB.eStyle <> vsMoney) then
        Result := False;

    ddsFractions:
      if _AllValueStylesNotEqualTo(vsFraction) then
        Result := False;

    ddsUnitLength:
      begin
        if (AGeneratedProblem.pvValueA.eStyle <> vsUnit) and (AGeneratedProblem.pvValueB.eStyle <> vsUnit) then
          Result := False;
        if (AGeneratedProblem.pvValueA.eUnitStyle <> usLength)
          and (AGeneratedProblem.pvValueB.eUnitStyle <> usLength) then
          Result := False;
      end;
    ddsUnitWeight:
      begin
        if (AGeneratedProblem.pvValueA.eStyle <> vsUnit) and (AGeneratedProblem.pvValueB.eStyle <> vsUnit) then
          Result := False;
        if (AGeneratedProblem.pvValueA.eUnitStyle <> usWeight)
          and (AGeneratedProblem.pvValueB.eUnitStyle <> usWeight) then
          Result := False;
      end;
    ddsUnitVolume:
      begin
        if (AGeneratedProblem.pvValueA.eStyle <> vsUnit) and (AGeneratedProblem.pvValueB.eStyle <> vsUnit) then
          Result := False;
        if (AGeneratedProblem.pvValueA.eUnitStyle <> usVolume)
          and (AGeneratedProblem.pvValueB.eUnitStyle <> usVolume) then
          Result := False;
      end;
  else
    Assert(False);
  end;

end;

// TODO -cRefactoring: Convert to function with result type TProblem, instead of individual probemvalue parameters
function TProblemEngine.CreateProblem(
  const AProblemType: TProblemTypeRange;
  const AMaximumAnswer: TProblemInteger;
  const AForceMaxDenominatorValueSegment: TDenominatorValueSegment;
  const AHistoryList: TProblemList;
  const AProblemOutA, AProblemOutB: TProblemValue
  ): Integer;
var
  iGenerateCtr: Integer;

  // TODO -cRefactoring: Move this to a separate class method + add unittest
  procedure _GenerateRawValues;
  var
    iMaxValueDiv2: Integer;
    iFluctuation: TPercentageRange0_100;
    iProblemAPerc, iProblemBPerc: Integer;
  begin
    iMaxValueDiv2 := AMaximumAnswer div 2;

    AProblemOutA.Clear;
    AProblemOutB.Clear;

    if AMaximumAnswer > MIN_PROBLEMVALUE_IGNORE then
    begin
      // calculate raw problem values
      AProblemOutA.iValue := (FOptionMinimumValuePerc * iMaxValueDiv2) div 100;
      AProblemOutA.iValue := AProblemOutA.iValue + Random(iMaxValueDiv2 - AProblemOutA.iValue);

      AProblemOutB.iValue := (FOptionMinimumValuePerc * iMaxValueDiv2) div 100;
      AProblemOutB.iValue := AProblemOutB.iValue + Random(iMaxValueDiv2 - AProblemOutB.iValue);
    end
    else
    begin
      // calculate raw problem values  - low problemvalues
      AProblemOutA.iValue := Random(iMaxValueDiv2) + 1;
      AProblemOutB.iValue := Random(iMaxValueDiv2) + 1;
    end;

    // edit values for subtract problems
    if AProblemtype = PT_SUBTRACT then
      AProblemOutA.iValue := AProblemOutA.iValue + AProblemOutB.iValue;

    // calculate pitching percentages
    iFluctuation := Random(100);

    if iFluctuation < 50 then
    begin
      iProblemAPerc := 50 + Random(FOptionPitching);
      iProblemBPerc := 100 - iProblemAPerc;
    end
    else
    begin
      iProblemBPerc := 50 + Random(FOptionPitching);
      iProblemAPerc := 100 - iProblemBPerc;
    end;

    // apply pitching percentages
    if AProblemType <> PT_SUBTRACT then
      AProblemOutA.iValue := (AProblemOutA.iValue * iProblemAPerc) div 50;

    AProblemOutB.iValue := (AProblemOutB.iValue * iProblemBPerc) div 50;
  end; // _GenerateRawValues

  // TODO -cRefactoring: Move this to a separate class method + add unittest
  procedure _ConvertAdditionValues2MultiplyValues(var AValueA, AValueB: TProblemInteger);
  var
    LocalAnswerValue: Integer;
    A, B, C: Extended;
  begin
    // this proc converts an add problem into a multiply problem
    // keeping about the same answer value
    // e.g. 50 + 50 = 100
    // is converted into
    //      10 x 10 = 100

    // a little math:
    // x1  +  x2 = answer
    // but we're looking for a problem
    // y1 . y2 = answer
    // the relation is:
    // x1:x2=y1:y2=a:b
    // the relation a:b is simplified to
    // a+b=1 (this means that a=x1/(x1+x2)=y1/(y1+y2) and b=x2/(x1+x2)=y2/(y1+y2)
    // we're able to solve the problem with
    // y1=a.sqrt(1/(a.b)).sqrt(answer)
    // y2=b.sqrt(1/(a.b)).sqrt(answer)
    // this gives
    // y1.y2=answer
    // as requested
    // (my brother told me how to do it, don't ask me!)

    LocalAnswerValue := AValueA + AValueB;

    if AValueA > 0 then
    begin
      Assert(LocalAnswerValue > 0);
      A := AValueA / LocalAnswerValue;
    end
    else
      A := 1;

    if AValueB > 0 then
    begin
      Assert(LocalAnswerValue > 0);
      B := AValueB / LocalAnswerValue;
    end
    else
      B := 1;

    C := Sqrt((1 / A) * (1 / B));

    if AValueA > 0 then
      {var}AValueA := Trunc((A * C) * Sqrt(LocalAnswerValue));
    if AValueB > 0 then
      {var}AValueB := Trunc((B * C) * Sqrt(LocalAnswerValue));
  end; // subproc _ConvertAdditionValues2MultiplyValues

  // TODO -cRefactoring: Move this to a separate class method + add unittest
  procedure _GenerateTableValues;
  begin
    if not ((AProblemType = PT_MULTIPLY) or (AProblemType = PT_DIVIDE)) then
      Exit;

    if not FOptionApplyTables then
      Exit;

    // v3.0.5 hack to force appearance of 10 x 10
    if AMaximumAnswer <= MAX_MULTIPLICATIONTABLE_TOTAL then
    begin
      if (iGenerateCtr > 2) and (iGenerateCtr < 100) then
        if Random(100) < 5 then
        begin
          AProblemOutA.iValue := MAX_MULTIPLICATIONTABLE;
          AProblemOutB.iValue := MAX_MULTIPLICATIONTABLE;
        end;

      // v4.4.0 hack to help with higher values, like 9x10, 8x10 (a unit-test proves this works)
      if (iGenerateCtr > 100) then
      begin
        if Random(100) < 10 then
          AProblemOutA.iValue := 1; // force 1
        if Random(100) < 10 then
          AProblemOutB.iValue := 1; // force 1
        if Random(100) < 5 then
          AProblemOutA.iValue := 2; // force 2
        if Random(100) < 5 then
          AProblemOutB.iValue := 2; // force 2
        if Random(100) < 5 then
          AProblemOutA.iValue := MAX_MULTIPLICATIONTABLE - 2; // force 8
        if Random(100) < 5 then
          AProblemOutB.iValue := MAX_MULTIPLICATIONTABLE - 2; // force 8
        if Random(100) < 15 then
          AProblemOutA.iValue := MAX_MULTIPLICATIONTABLE - 1; // force 9
        if Random(100) < 15 then
          AProblemOutB.iValue := MAX_MULTIPLICATIONTABLE - 1; // force 9
        if Random(100) < 30 then
          AProblemOutA.iValue := MAX_MULTIPLICATIONTABLE; // force 10
        if Random(100) < 30 then
          AProblemOutB.iValue := MAX_MULTIPLICATIONTABLE; // force 10
      end;
    end;

    // v4.4.0 do a simple retry for invalid table values
    while (AProblemOutA.iValue > MAX_MULTIPLICATIONTABLE) do
      AProblemOutA.iValue := Random(MAX_MULTIPLICATIONTABLE) + 1;
    while (AProblemOutB.iValue > MAX_MULTIPLICATIONTABLE) do
      AProblemOutB.iValue := Random(MAX_MULTIPLICATIONTABLE) + 1;
  end; // _GenerateTableValues

  // this proc strips problems values to create zero practice values
  // like 10400 + 60080 etc.
  // TODO -cRefactoring: Move this to a separate class method + add unittest
  procedure _GenerateZeroPracticeValues;
  var
    N: Integer;
    f1, f2: Double;
  begin
    if (AProblemOutA.iValue < 10) or (AProblemOutB.iValue < 10) then
      Exit;

    // strip all trailing numbers
    // e.g. 12345 -> 10000
    if AProblemOutA.iValue >= 10 then
      AProblemOutA.iValue := Trunc(AProblemOutA.iValue / 10) * 10;
    if AProblemOutA.iValue >= 100 then
      AProblemOutA.iValue := Trunc(AProblemOutA.iValue / 100) * 100;
    if AProblemOutA.iValue >= 1000 then
      AProblemOutA.iValue := Trunc(AProblemOutA.iValue / 1000) * 1000;
    if AProblemOutA.iValue >= 10000 then
      AProblemOutA.iValue := Trunc(AProblemOutA.iValue / 10000) * 10000;
    if AProblemOutA.iValue >= 100000 then
      AProblemOutA.iValue := Trunc(AProblemOutA.iValue / 100000) * 100000;
    if AProblemOutA.iValue >= 1000000 then
      AProblemOutA.iValue := Trunc(AProblemOutA.iValue / 1000000) * 1000000;

    // get a random value for the second number
    // like 3 which means (in this case) 10^2
    Assert(AProblemOutA.iValue > 0);
    f1 := Ln(AProblemOutA.iValue);
    f2 := Ln(10);

//    Assert( f1 <> 0 );
    Assert(f2 <> 0);

    N := Trunc((f1 / f2) - 1);

    if (AProblemType = PT_MULTIPLY) or (AProblemType = PT_DIVIDE) then
      N := N + 1;

    if N < 0 then
      N := 0;

    N := N - Random(N);

    // apply the second number
    // e.g. 10000 -> 10100
    case N of
      1: AProblemOutA.iValue := AProblemOutA.iValue + (Random(10));
      2: AProblemOutA.iValue := AProblemOutA.iValue + (Random(10) * (10));
      3: AProblemOutA.iValue := AProblemOutA.iValue + (Random(10) * (100));
      4: AProblemOutA.iValue := AProblemOutA.iValue + (Random(10) * (1000));
      5: AProblemOutA.iValue := AProblemOutA.iValue + (Random(10) * (10000));
    end;

    // now do the same thing for problem value B

    // strip all trailing numbers
    if AProblemOutB.iValue >= 10 then
      AProblemOutB.iValue := Trunc(AProblemOutB.iValue / 10) * 10;
    if AProblemOutB.iValue >= 100 then
      AProblemOutB.iValue := Trunc(AProblemOutB.iValue / 100) * 100;
    if AProblemOutB.iValue >= 1000 then
      AProblemOutB.iValue := Trunc(AProblemOutB.iValue / 1000) * 1000;
    if AProblemOutB.iValue >= 10000 then
      AProblemOutB.iValue := Trunc(AProblemOutB.iValue / 10000) * 10000;
    if AProblemOutB.iValue >= 100000 then
      AProblemOutB.iValue := Trunc(AProblemOutB.iValue / 100000) * 100000;
    if AProblemOutB.iValue >= 1000000 then
      AProblemOutB.iValue := Trunc(AProblemOutB.iValue / 1000000) * 1000000;

    // get a random value for the second number
    Assert(AProblemOutB.iValue > 0);
    f1 := Ln(AProblemOutB.iValue);
    f2 := Ln(10);

    Assert(f2 <> 0);

    N := Trunc((f1 / f2) - 1);

    if N < 0 then
      N := 0;

    N := N - Random(N);

    // apply the second number
    // x and : get only one number extra
    if (AProblemType = PT_ADD) or (AProblemType = PT_SUBTRACT) then
    begin
      case N of
        1: AProblemOutB.iValue := AProblemOutB.iValue + (Random(10));
        2: AProblemOutB.iValue := AProblemOutB.iValue + (Random(10) * (10));
        3: AProblemOutB.iValue := AProblemOutB.iValue + (Random(10) * (100));
        4: AProblemOutB.iValue := AProblemOutB.iValue + (Random(10) * (1000));
        5: AProblemOutB.iValue := AProblemOutB.iValue + (Random(10) * (10000));
      end;
    end;
  end; // _GenerateZeroPracticeValues

  // v4.0.2
  procedure _GenerateLargerValues;

    function __RoundToSignificantDigits(const AOldValue: TProblemInteger): TProblemInteger;
    begin
      Result := AOldValue;

      // TODO -cRefactoring: Use Math RoundTo() function here
      case FOptionLargerValues of
        lv4SignificantDigits:
          begin
            if Result >= Power10(6) then
              Result := (Result div Power10(3)) * Power10(3);
            if Result >= Power10(5) then
              Result := (Result div Power10(2)) * Power10(2);
            if Result >= Power10(4) then
              Result := (Result div Power10(1)) * Power10(1);
          end;

        lv3SignificantDigits:
          begin
            if Result >= Power10(6) then
              Result := (Result div Power10(4)) * Power10(4);
            if Result >= Power10(5) then
              Result := (Result div Power10(3)) * Power10(3);
            if Result >= Power10(4) then
              Result := (Result div Power10(2)) * Power10(2);
            if Result >= Power10(3) then
              Result := (Result div Power10(1)) * Power10(1);
          end;
        lv2SignificantDigits:
          begin
            if Result >= Power10(6) then
              Result := (Result div Power10(5)) * Power10(5);
            if Result >= Power10(5) then
              Result := (Result div Power10(4)) * Power10(4);
            if Result >= Power10(4) then
              Result := (Result div Power10(3)) * Power10(3);
            if Result >= Power10(3) then
              Result := (Result div Power10(2)) * Power10(2);
            if Result >= Power10(2) then
              Result := (Result div Power10(1)) * Power10(1);
          end;

        lv1SignificantDigits:
          begin
            if Result >= Power10(6) then
              Result := (Result div Power10(6)) * Power10(6);
            if Result >= Power10(5) then
              Result := (Result div Power10(5)) * Power10(5);
            if Result >= Power10(4) then
              Result := (Result div Power10(4)) * Power10(4);
            if Result >= Power10(3) then
              Result := (Result div Power10(3)) * Power10(3);
            if Result >= Power10(2) then
              Result := (Result div Power10(2)) * Power10(2);
            if Result >= Power10(1) then
              Result := (Result div Power10(1)) * Power10(1);
          end;
      else
        Assert(False);
      end;
    end;

  begin
    if FOptionLargerValues = lvAllSignificantDigits then
      Exit;

    if ((AProblemOutA.iDecimals = 0) and (AProblemOutA.eStyle = vsNormal)
      or (AProblemOutA.eStyle = vsUnit)) then
      AProblemOutA.iValue := __RoundToSignificantDigits(AProblemOutA.iValue);
    if ((AProblemOutB.iDecimals = 0) and (AProblemOutB.eStyle = vsNormal)
      or (AProblemOutB.eStyle = vsUnit)) then
      AProblemOutB.iValue := __RoundToSignificantDigits(AProblemOutB.iValue);
  end;

  function GenerateFractionDenominators(const Priority: Integer;
    var DenominatorA, DenominatorB: TFractionInteger): Boolean;
  var
    iCtr1: Integer;
    bMakeProblemBFraction, bMakeDiffBDen, bItsHard: Boolean;
  const
    LOOPMAX = 200;

    function GenerateDenominator(var Value: TFractionInteger): Boolean;
    var
      iIndex, iCtr2: Integer;
    begin
      Result := True;

      case FOptionFractionGenerateStyle of
        fgsMaxDenominator:
          // Value must be 2 as a minimum
          Value := Random(FOptionFractionMaxDenValue - 1) + 2;

        fgsDenominatorBySegment:
          begin
            iCtr2 := 0;
            Value := 0;
            repeat
              Value := Random(99) + 2; // up to 100
              Inc(iCtr2);
            until (iCtr2 > LOOPMAX) or GetIsFractionDenominatorEnabled(Value);

            if iCtr2 > LOOPMAX then
              // fail
              Result := False;
          end;

        fgsCustomDenominators:
          begin
            iCtr2 := 0;
            Value := 0;

            repeat
              iIndex := Random(High(PE_FRACTIONVALUES_PER_BIT)) + 1;
              Assert(iIndex <= High(PE_FRACTIONVALUES_PER_BIT));
              Assert(iIndex >= Low(PE_FRACTIONVALUES_PER_BIT));

              Inc(iCtr2);

            until (iCtr2 > LOOPMAX) or GetIsFractionDenominatorEnabled(PE_FRACTIONVALUES_PER_BIT[iIndex]);

            if iCtr2 > LOOPMAX then
              // fail
              Result := False
            else
              // ok
              Value := PE_FRACTIONVALUES_PER_BIT[iIndex];
          end;
      else
        Assert(False);
      end;
    end;

  var
    DenCountStyle: TFractionDenominatorCountStyle;
  begin
    Result := False;
    DenominatorA := 0;
    DenominatorB := 0;
    bMakeProblemBFraction := False;

    bItsHard := False;
    // if it's hard to generate a value, let it slip through
    if Priority > VERYLOW_PRIORITY then
    begin
      if Random(100) < 20 then // 20%
        bItsHard := True;
    end
    else
      if Priority > LOW_PRIORITY then
        if Random(100) < 50 then // 50%
          bItsHard := True;

    DenCountStyle := fcsDontCare; //avoid warning
    case AProblemType of
      // addition always needs two fractions
      PT_ADD:
        DenCountStyle := fcsAlways2Fractions;
      PT_SUBTRACT:
        DenCountStyle := FOptionFractionDenCountSubtract;
      PT_MULTIPLY, PT_DIVIDE:
        DenCountStyle := FOptionFractionDenCountMultiplyDivide
    else
      Assert(False);
    end;

    case DenCountStyle of
      fcsAlways1Fraction:
        bMakeProblemBFraction := False;
      fcsMore1Than2Fractions:
        if Random(100) < 33 then
          bMakeProblemBFraction := True;
      fcsDontCare:
        if Random(100) < 60 then
          bMakeProblemBFraction := True;
      fcsMore2Than1Fractions:
        if Random(100) < 75 then
          bMakeProblemBFraction := True;
      fcsAlways2Fractions:
        begin
          bMakeProblemBFraction := True;
        end;
    else
      Assert(False);
    end;

    if bItsHard and (AProblemType <> PT_ADD) then
      bMakeProblemBFraction := False;

    iCtr1 := 0;
    try
      repeat
        if not GenerateDenominator(DenominatorA) then
          Exit;

        if GetIsFractionDenominatorEnabled(DenominatorA) then
        begin
          Assert(DenominatorA > 1);

          if bMakeProblemBFraction then
          begin
            // different denominator value
            bMakeDiffBDen := False;

            if ((AProblemType = PT_ADD) or (AProblemType = PT_SUBTRACT)) then
              case FOptionFractionDenValueStyleAddSubtract of
                fdsAlwaysEqual:
                  bMakeDiffBDen := False;
                fdsMoreEqualThanUnequal:
                  if Random(100) < 33 then
                    bMakeDiffBDen := True;
                fdsDontCare:
                  if Random(100) < 60 then
                    bMakeDiffBDen := True;
                fdsMoreUnequalThanEqual:
                  if Random(100) < 75 then
                    bMakeDiffBDen := True;
                fdsAlwaysUnequal:
                  bMakeDiffBDen := True;
              else
                Assert(False);
              end
            else
              // multiply divide
              bMakeDiffBDen := Random(100) < 60;

            if bItsHard then
              bMakeDiffBDen := False;

            // there's still a chance that the new random value is the same as the old one,
            // the above chances of 33/60/75% compensate this
            if bMakeDiffBDen then
            begin
              if not GenerateDenominator(DenominatorB) then
                Exit;
            end
            else
              // otherwise iFractionValue stays the same
              DenominatorB := DenominatorA;

            Assert(DenominatorB > 0);
          end
          else
            // no B fraction
            DenominatorB := 0;

          // product DenA*DenB must be enabled:
          // 1/2 + 1/3 = 5/6
          // 3/8 - 1/6 = 18/48 - 8/48 = 10/48
          Result := True;
          if DenominatorA > 0 then
            Result := GetIsFractionDenominatorEnabled(DenominatorA);

          if Result then
            if DenominatorB > 0 then
              Result := GetIsFractionDenominatorEnabled(DenominatorB);

          // swap denominator values for subtraction 15 1/2-13 -> 15-13 1/2
          if Result and (AProblemType = PT_SUBTRACT) and (DenominatorB = 0) then
          begin
            DenominatorB := DenominatorA;
            DenominatorA := 0;
          end;
        end;

        Inc(iCtr1);
      until Result or (iCtr1 > LOOPMAX);

    finally
      if not Result then
      // fallback
      begin
        // fail, clear to be sure
        DenominatorA := 0;
        DenominatorB := 0;
      end;
    end;
  end;

  function RandomNumeratorValue(const Denominator: Integer): Integer;
  var
    i: Integer;
    bOk: Boolean;
  begin
    Assert(Denominator > 1);

    repeat
      Result := Random(Denominator - 1) + 1;

      bOk := True;

      for i := 2 to Denominator - 1 do
        if (Denominator mod i = 0) and (Result mod i = 0) then
          bOk := False;
    until bOk;
  end;

  function ConvertEndValueMoneyRandom(iProblemValue: TProblemInteger; const AMoneyStyle: TMoneyStyle): TProblemInteger;
  const
    OFFSET = 0;
  var
    i: Integer;
  begin
    Result := iProblemValue;

    // no need to do this when all values are accepted
    if AMoneyStyle = myAllValues then
      Exit;

    i := Random(12 + OFFSET);

    if Ord(AMoneyStyle) >= Ord(mySimpleValuesAnd5s) then
      i := Random(20 + OFFSET);

    if Ord(AMoneyStyle) >= Ord(mySimpleValuesAnd5And9s) then
      i := Random(30 + OFFSET);

    // pick one on a random basis
    case i of
      0 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 0);
      1 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 10);
      2 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 20);
      3 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 25);
      4 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 30);
      5 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 40);
      6 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 50);
      7 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 60);
      8 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 70);
      9 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 75);
      10 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 80);
      11 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 90);

      // + mySimpleValuesAnd5s
      12 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 5);
      13 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 15);
      14 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 35);
      15 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 45);
      16 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 55);
      17 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 65);
      18 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 85);
      19 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 95);

      // + mySimpleValuesAnd5s
      20 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 9);
      21 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 19);
      22 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 29);
      23 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 39);
      24 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 49);
      25 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 59);
      26 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 69);
      27 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 79);
      28 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 89);
      29 + OFFSET: Result := ConvertProblemValueToEndValue(iProblemValue, 99);
    end;
  end;

  procedure _ApplyDecimals(const AMaxDecimals: TDecimalDigits; const AAllowDecimalsVary: Boolean;
    const APercentageProblem: Boolean);
  var
    iDecimalsA, iDecimalsB: Integer;
  begin
    // no decimals
    if AMaxDecimals = 0 then
      Exit;

    AProblemOutA.iDecimals := 0;
    AProblemOutB.iDecimals := 0;

    if not AAllowDecimalsVary then
      iDecimalsA := AMaxDecimals
    else
      iDecimalsA := Random(AMaxDecimals) + 1;

    // v4.4.0 fix: Combination percentages & decimals
    if APercentageProblem then
      if iDecimalsA - PERC_DECIMALS_LENGTH < 0 then
        // do not create decimals here, all decimals are created in percentage problemvalue, later
        Exit;

    // this is a revese use of this option
    // match the number of decimals downwards to the maximum answer
    if FOptionAllowMinValueMod then
      while (iDecimalsA > 0) and (Power10(iDecimalsA) > AMaximumAnswer) do
        Dec(iDecimalsA);

    iDecimalsB := iDecimalsA;

    if AProblemType = PT_MULTIPLY then
    begin
      iDecimalsA := iDecimalsA div 2;
      iDecimalsB := iDecimalsB - iDecimalsA;
    end;

    // the problem is presented as (a*b) : b = a
    // and equal to a * b = answer
    // so MULTIPLY and DIVIDE are essentially the same here
    if AProblemType = PT_DIVIDE then
    begin
      iDecimalsA := iDecimalsA div 2;
      iDecimalsB := iDecimalsB - iDecimalsA;
    end;

    AProblemOutA.iDecimals := iDecimalsA;
    AProblemOutB.iDecimals := iDecimalsB;
  end; // _ApplyDecimals

  // TODO -cRefactoring: Convert this method to a class function + add unittest
  function _ConvertValueToPercentage(const AValue: TProblemInteger): TProblemInteger;
  var
    i: Integer;
  begin
    Assert(AValue < 100);

    // init to avoid warning
    Result := AValue;

    case FOptionPercentageStyle of
      pcSimpleValues:
        // 10, 20, 30, 40, 50, 60, 70, 80 ,90
        Result := (AValue div 10) * 10;

      pcSimpleValuesAnd5s:
        // like pcSimpleValues and
        // 5, 15, 25, 35, 45, 55, 65, 75, 85, 95
        Result := (AValue div 5) * 5;

      pcSimpleValuesAnd5AndLow:
        // like pcSimpleValuesAnd5s and
        // 1, 2, 3, 4, 6, 7, 8, 9
        begin
          // as pcSimpleValuesAnd5s
          Result := (AValue div 5) * 5;

          // but sometimes 1..9
          i := Random(30) + 1;
          if i < 10 then
            Result := i;
        end;

      pcAllValues:
        // 1..99
        Result := AValue; // do nothing
    else
      Assert(False);
    end;

    if Result = 0 then
      Result := 50;
  end;

  // TODO -cRefactoring: Merge methods _ApplyDecimals and _Percentages, they are mutually dependent
  procedure _GeneratePercentages;
  var
    iOldValue: Integer;
    pvConvert, pvOther: TProblemValue;
  begin
    if AProblemType <> PT_MULTIPLY then
      Exit;

    if (AProblemOutA.eStyle <> vsNormal) and (AProblemOutB.eStyle <> vsNormal) then
      Exit;

    if AProblemOutA.eStyle = vsNormal then
    begin
      pvConvert := AProblemOutA;
      pvOther := AProblemOutB;
    end
    else
    begin
      Assert(AProblemOutB.eStyle = vsNormal);

      pvConvert := AProblemOutB;
      pvOther := AProblemOutA;
    end;

    if (iGenerateCtr < NORMAL_PRIORITY) then
    begin
      iOldValue := pvConvert.iValue;

      pvConvert.iValue := Random(99) + 1; // 1..99
      Assert(pvConvert.iValue > 0);
      pvConvert.iValue := _ConvertValueToPercentage(pvConvert.iValue);
      Assert(pvConvert.iValue <> 0);

      pvOther.iValue := Round(pvOther.iValue * (iOldValue / pvConvert.iValue));

      // v4.4.0 fix: optimize decimals for percentages, pvOther should get remaining decimals
      while (pvConvert.iDecimals > PERC_DECIMALS_LENGTH) and (pvOther.iDecimals < MAX_DECIMALS_LENGTH) do
      begin
        pvConvert.iDecimals := pvConvert.iDecimals - 1;
        pvOther.iDecimals := pvOther.iDecimals + 1;
      end;

      pvConvert.iDecimals := PERC_DECIMALS_LENGTH;
      pvConvert.eStyle := vsPercentage;
    end
    else
    begin
      // leave it normal
      pvConvert.eStyle := vsNormal;
    end;
  end;

  procedure _GenerateUnits(const AGenerateUnitSyle: TPvUnitStyle);

    function __GetNewRandomUnitSizeForProblemValue(const AValue: TProblemValue): Boolean;
    var
      iRandomUnitSize, iCtrSize: Integer;
      NewUnitSize: TPvUnitRange;
    begin
      Result := False;

      iCtrSize := 0;
      repeat
        Inc(iCtrSize);

        iRandomUnitSize := Random(7) - 3;

        Assert(iRandomUnitSize >= -3);
        Assert(iRandomUnitSize <= 3);
      until (iCtrSize > 20) or GetUnitStyleAndSizeAreEnabled(AValue.eUnitStyle, iRandomUnitSize);

      if not AValue.ChangeValueForUnitSize(iRandomUnitSize) then
        Exit;

      if AValue.iDisplayUnitDecimals > FOptionUnitsMaxVisibleDecimals then
      begin
        NewUnitSize := AProblemOutA.iUnitSize;
        repeat
          if NewUnitSize > Low(TPvUnitRange) then
            Dec(NewUnitSize);

          if GetUnitStyleAndSizeAreEnabled(AProblemOutA.eUnitStyle, NewUnitSize) then
            AValue.iUnitSize := NewUnitSize;
        until (AValue.iDisplayUnitDecimals <= FOptionUnitsMaxVisibleDecimals)
          or (NewUnitSize = Low(TPvUnitRange))
      end;

      Result := GetUnitStyleAndSizeAreEnabled(AValue.eUnitStyle, iRandomUnitSize)
        and (AValue.iDisplayUnitDecimals <= FOptionUnitsMaxVisibleDecimals);
    end;

  var
    iCtrLoop: Integer;
  begin
    case AProblemType of
      PT_ADD, PT_SUBTRACT:
        begin
          AProblemOutA.eStyle := vsUnit;
          AProblemOutA.eUnitStyle := AGenerateUnitSyle;
          AProblemOutB.eStyle := vsUnit;
          AProblemOutB.eUnitStyle := AGenerateUnitSyle;
        end;

      PT_MULTIPLY:
        begin
          AProblemOutB.eStyle := vsUnit;
          AProblemOutB.eUnitStyle := AGenerateUnitSyle;
        end;

      PT_DIVIDE:
        begin
          AProblemOutA.eStyle := vsUnit;
          AProblemOutA.eUnitStyle := AGenerateUnitSyle;
        end;
    else
      Assert(False);
    end;

    if iGenerateCtr < LOW_PRIORITY then
    begin
      iCtrLoop := 0;
      repeat
        Inc(iCtrLoop);

        if AProblemOutA.eStyle = vsUnit then
        begin
          if not __GetNewRandomUnitSizeForProblemValue(AProblemOutA) then
          begin
            AProblemOutA.ChangeValueForUnitSize(0);
            Continue;
          end;
        end;

        if (AProblemOutA.eStyle = vsUnit) and (AProblemOutB.eStyle = vsUnit) then
          case FOptionUnitValueStyle of
            uvsDontCare:
              begin
                // generate a new unitsize but don't check
                if not __GetNewRandomUnitSizeForProblemValue(AProblemOutB) then
                begin
                  AProblemOutB.ChangeValueForUnitSize(0);
                  Continue;
                end;
              end;

            uvsEqual:
              begin
                AProblemOutB.iUnitSize := AProblemOutA.iUnitSize;

                try
                  Assert(AProblemOutA.iDisplayUnitDecimals <= FOptionUnitsMaxVisibleDecimals);
                except
                end;

                if AProblemOutB.iDisplayUnitDecimals > FOptionUnitsMaxVisibleDecimals then
                begin
                  if AProblemOutB.DecUnitSizeToDecimalsDisplayValue(FOptionUnitsMaxVisibleDecimals,
                    FOptionEnableUnitsLength, FOptionEnableUnitsWeight, FOptionEnableUnitsVolume) then
                  begin
                    AProblemOutA.iUnitSize := AProblemOutB.iUnitSize;
                    if AProblemOutA.iDisplayUnitDecimals > FOptionUnitsMaxVisibleDecimals then
                      Continue;
                  end
                  else
                    Continue;
                end;
              end;

            uvsUnequal:
              begin
                if not __GetNewRandomUnitSizeForProblemValue(AProblemOutB) then
                begin
                  AProblemOutB.ChangeValueForUnitSize(0);
                  Continue;
                end;

                // must be unequal
                if AProblemOutB.iUnitSize = AProblemOutA.iUnitSize then
                begin
                  AProblemOutB.ChangeValueForUnitSize(0);
                  Continue;
                end;
              end;

            uvsSmallestNonDecimal: // check for A and B later
          else
            Assert(False);
          end;

          // optimize values
        if FOptionUnitValueStyle = uvsSmallestNonDecimal then
        begin
          if AProblemOutA.eStyle = vsUnit then
            AProblemOutA.OptimizeUnitSizeToNonDecimalDisplayValue(
              FOptionEnableUnitsLength, FOptionEnableUnitsWeight, FOptionEnableUnitsVolume);

          if AProblemOutB.eStyle = vsUnit then
            AProblemOutB.OptimizeUnitSizeToNonDecimalDisplayValue(
              FOptionEnableUnitsLength, FOptionEnableUnitsWeight, FOptionEnableUnitsVolume);
        end;

      until (AProblemOutA.UnitIsValid and AProblemOutB.UnitIsValid) or (iCtrLoop > 20);
    end;
  end;

  function _GetDenSegmentRefusePerc: TDenominatorValueSegmentArrayOfInteger;
  var
    iDen: TFractionInteger;
    _iMaxSegment: TDenominatorValueSegment;
    k: TDenominatorValueSegment;
    i: Integer;
  begin
    _iMaxSegment := Low(TDenominatorValueSegment);
    case FOptionFractionGenerateStyle of
      fgsMaxDenominator:
        for iDen := 2 to FOptionFractionMaxDenValue do
          if TProblemValue.CalculateDenominatorValueSegment(iDen) > _iMaxSegment then
            _iMaxSegment := TProblemValue.CalculateDenominatorValueSegment(iDen);

      fgsDenominatorBySegment:
        _iMaxSegment := FOptionFractionDenMaxSegmentValue;

      fgsCustomDenominators:
        for i := Low(PE_FRACTIONVALUES_PER_BIT) to High(PE_FRACTIONVALUES_PER_BIT) do
          if GetIsFractionDenominatorEnabled(PE_FRACTIONVALUES_PER_BIT[i]) then
            if TProblemValue.CalculateDenominatorValueSegment(PE_FRACTIONVALUES_PER_BIT[i]) > _iMaxSegment then
              _iMaxSegment := TProblemValue.CalculateDenominatorValueSegment(PE_FRACTIONVALUES_PER_BIT[i]);
    else
      Assert(False);
    end;

    // init refuseperc for fractions
    for k := Low(TDenominatorValueSegment) to High(TDenominatorValueSegment) do
      Result[k] := 0;

    if FOptionFractionsHigherDenValues then
    begin
      if _iMaxSegment > 1 then
        for k := 1 to _iMaxSegment do // m is used to avoid warning (?)
          Result[k] := Round((_iMaxSegment - k - 1) * 100 / _iMaxSegment);
    end;
  end;

  function _GetGenerateStyle: TDecimalDisplayStyle;
  var
    j: TDecimalDisplayStyle;
    iRandom: Integer;
    aCalcDecimalStyle: TDecimalDisplayStyleArray;
    iTotalStylePerc, iLastLow: Integer;
  begin
    for j := Low(TDecimalDisplayStyleArray) to High(TDecimalDisplayStyleArray) do
      aCalcDecimalStyle[j] := 0;

    iTotalStylePerc := 0;
    for j := Low(TDecimalDisplayStyleArray) to High(TDecimalDisplayStyleArray) do
    begin
      iTotalStylePerc := iTotalStylePerc + FOptionDecimalOccPerc[j];
      if FOptionDecimalOccPerc[j] > 0 then
        aCalcDecimalStyle[j] := iTotalStylePerc
      else
        aCalcDecimalStyle[j] := 0;
    end;

    Assert(iTotalStylePerc > 0);

    iRandom := Random(iTotalStylePerc) + 1; // usually 100 but catches values like 98 caused by the user interface
    if PROBLEMVALUE_DEBUGGING then
      Assert(iRandom <= 100);

    Result := ddsNonDecimals;
    iLastLow := 0;

    for j := Low(TDecimalDisplayStyleArray) to High(TDecimalDisplayStyleArray) do
    begin
      // find the style based on the random number
      if (iLastLow < iRandom) and (aCalcDecimalStyle[j] >= iRandom) and
        (aCalcDecimalStyle[j] >= MINVALUE_GENERATE_PERC) then
      begin
        iLastLow := aCalcDecimalStyle[j];
        Result := j;

        Assert(iLastLow > 0, 'would not work otherwise');
      end;
    end;
  end;

var
  iOldValue, iValueA, iValueB: TProblemInteger;
  pvTemp, pvTemp2: TProblemValue;
  prTemp: TProblem;
  iDenA, iDenB, iMaxPossibleDen: TFractionInteger;
  eDoGenerate: TDecimalDisplayStyle;
  k: TDenominatorValueSegment;
  iMaxSegment: TDenominatorValueSegment;
  aSegmentRefusePerc: TDenominatorValueSegmentArrayOfInteger;
  bProblemValuesOk: Boolean;
  bDoPercentages: Boolean;
begin
  Assert(Assigned(AProblemOutA));
  Assert(Assigned(AProblemOutB));

  // check maximum answer boundaries
  Assert(AMaximumAnswer >= MIN_ANSWERVALUE_PROBLEMENGINE, 'TProblemEngine: iMaximumAnswer < 10');

  eDoGenerate := _GetGenerateStyle;

  aSegmentRefusePerc := _GetDenSegmentRefusePerc;

  // calculate here for performance
  iMaxPossibleDen := FractionMaxPossibleDenValue;

  bDoPercentages := False;

  if (AProblemType = PT_MULTIPLY) and (FOptionPercentageStyle <> pcNone) then
    if eDoGenerate <> ddsFractions then
    begin
      if Random(100) - 1 < FOptionPercentageAllocPerc then
        bDoPercentages := True;
    end;

  pvTemp := TProblemValue.Create;
  prTemp := TProblem.Create;
  try
    iGenerateCtr := 0;

    repeat
      Inc(iGenerateCtr);
      bProblemValuesOk := False;

      if iGenerateCtr > HIGH_PRIORITY then
        case eDoGenerate of
          ddsNonDecimals:
            ; // do nothing
          ddsDecimals, ddsMoney, ddsFractions, ddsUnitLength, ddsUnitWeight, ddsUnitVolume:
            eDoGenerate := ddsNonDecimals;
        else
          Assert(False);
        end;

      _GenerateRawValues;

      // v3.0.4
      if eDoGenerate = ddsFractions then
        if (iGenerateCtr < NORMAL_PRIORITY) then
          if AMaximumAnswer >= MIN_ANSWERVALUE_FRACTION then
            if (AProblemOutA.iDecimals = 0) and (AProblemOutB.iDecimals = 0) then
            begin
              begin
                if not GenerateFractionDenominators(iGenerateCtr, {var} iDenA, {var} iDenB) then
                  Continue;

                Assert((iDenA > 0) or (iDenB > 0));

                if iDenA > 0 then
                begin
                  AProblemOutA.eStyle := vsFraction;
                  AProblemOutA.iDenominator := iDenA;
                  AProblemOutA.iNumerator := RandomNumeratorValue(iDenA);
                end;

                if iDenB > 0 then
                begin
                  AProblemOutB.eStyle := vsFraction;
                  AProblemOutB.iDenominator := iDenB;
                  AProblemOutB.iNumerator := RandomNumeratorValue(iDenB);
                end;

                if iDenA > iDenB then
                begin
                  Assert(iDenA > 0);
                  AProblemOutA.iValue := AProblemOutA.iValue div iDenA;
                  AProblemOutB.iValue := AProblemOutB.iValue div iDenA;
                end
                else
                begin
                  Assert(iDenB > 0);
                  AProblemOutA.iValue := AProblemOutA.iValue div iDenB;
                  AProblemOutB.iValue := AProblemOutB.iValue div iDenB;
                end;

                if AProblemOutB.eStyle = vsFraction then
                begin
                  // example
                  // 2 1/2 : 3 7/10 -> 2 1/2 * 10/(3*7) = 2 1/2 * 10/21
                  // so see if denvalue of 21 is allowed
                  if AProblemType = PT_DIVIDE then
                  try
                    while (AProblemOutB.iValue * AProblemOutB.iNumerator > iMaxPossibleDen) do
                    begin
                      AProblemOutA.iValue := AProblemOutA.iValue * 2;
                      AProblemOutB.iValue := AProblemOutB.iValue div 2;
                    end;
                  except
                    // range check error, this only happens with very large values
                    // value is not allowed, continue
                    Continue;
                  end;
                end;
                // v4.4.0 fix: removed else: fixed values for fraction without value limit, avoid div by 1

                //// value checks //
                // subtraction only: second value as fraction is more interesting
                if AProblemType = PT_SUBTRACT then
                  if (AProblemOutA.eStyle = vsFraction) and (AProblemOutB.eStyle <> vsFraction) then
                  begin
                    // don't swap the values, only swap the fractions
                    AProblemOutB.eStyle := vsFraction;
                    AProblemOutB.iDenominator := AProblemOutA.iDenominator;
                    AProblemOutB.iNumerator := AProblemOutB.iNumerator;

                    // clear fraction
                    AProblemOutA.eStyle := vsNormal;
                  end;

                if iGenerateCtr < LOW_PRIORITY then
                begin
                  if AProblemType = PT_ADD then
                    // just one of the values is a fraction, not that interesting for addition
                    if ((AProblemOutA.eStyle = vsFraction) and (AProblemOutB.eStyle <> vsFraction))
                      or ((AProblemOutA.eStyle <> vsFraction) and (AProblemOutB.eStyle = vsFraction)) then
                      Continue;

                  if AProblemType = PT_SUBTRACT then
                    if ((AProblemOutA.eStyle = vsFraction) and (AProblemOutB.eStyle = vsFraction)) then
                      // remove equal fractions: 2 1/4 - 1 1/4
                      if (AProblemOutA.iNumerator = AProblemOutB.iNumerator)
                        and (AProblemOutA.iDenominator = AProblemOutB.iDenominator) then
                        Continue;
                end;
              end;
            end;

      // now we have values for add values
      // if we need to make multiply or divide problem we have have to convert
      // them, like 50 + 50 = 100 -> 10 x 10 = 100
      if (AProblemType = PT_MULTIPLY) or (AProblemType = PT_DIVIDE) then
      begin
        iValueA := AProblemOutA.iValue;
        iValueB := AProblemOutB.iValue;

        _ConvertAdditionValues2MultiplyValues(iValueA, iValueB);

        AProblemOutA.iValue := iValueA;
        AProblemOutB.iValue := iValueB;
      end;

      // v4.4.0: do this after multiplication/division conversion
      if FOptionFractionEnforceValueLimit then
      begin
        if (AProblemOutA.eStyle = vsFraction) or (AProblemOutB.eStyle = vsFraction) then
        begin
          if AProblemOutA.iValue > FOptionFractionValueLimit then
            AProblemOutA.iValue := Random(FOptionFractionValueLimit) + 1;

          if AProblemOutB.iValue > FOptionFractionValueLimit then
            AProblemOutB.iValue := Random(FOptionFractionValueLimit) + 1;
        end;
      end;

      // fraction answer checks
      if eDoGenerate = ddsFractions then
      begin
        //// answer checks //
        if AProblemType <> PT_DIVIDE then
        begin
          if not pvTemp.SetAnswerForValues(AProblemType, AProblemOutA, AProblemOutB) then
            Continue;
        end
        else
        begin
          // division problems are created based on multiply later on
          if not pvTemp.SetAnswerForValues(PT_MULTIPLY, AProblemOutA, AProblemOutB) then
            Continue;
        end;

        if pvTemp.eStyle = vsFraction then
        begin
          if not GetIsFractionDenominatorEnabled(pvTemp.iDenominator) then
            Continue;
        end;

        // change values
        // 2 1/4 * 15 -> _ 1/4 * 15
        if FOptionFractionsNoValueOnlyFraction and (iGenerateCtr < VERYLOW_PRIORITY) then
        begin
          case AProblemType of
            PT_ADD:
              if AProblemOutA.eStyle = vsFraction then
              begin
                AProblemOutB.iValue := AProblemOutB.iValue + AProblemOutA.iValue;
                AProblemOutA.iValue := 0;
              end;

            PT_SUBTRACT:
              if AProblemOutB.eStyle = vsFraction then
              begin
                // subtract
                AProblemOutA.iValue := AProblemOutA.iValue + AProblemOutB.iValue;
                AProblemOutB.iValue := 0;
              end;

            PT_MULTIPLY, PT_DIVIDE:
              if AProblemOutA.eStyle = vsFraction then
              begin
                AProblemOutB.iValue := AProblemOutB.iValue * AProblemOutA.iValue;
                AProblemOutA.iValue := 0;
              end
              else
                if AProblemOutB.eStyle = vsFraction then
                begin
                  AProblemOutA.iValue := AProblemOutB.iValue * AProblemOutA.iValue;
                  AProblemOutB.iValue := 0;
                end;
          else
            Assert(False);
          end;
        end;

        // TODO -cRefactoring: Move calculation of "k" to separate method + apply sensible name
        // init
        k := High(TDenominatorValueSegment);
        // get highest segment for this problem
        if AProblemOutA.iDenominator > 1 then
          k := TProblemValue.CalculateDenominatorValueSegment(AProblemOutA.iDenominator);
        if (AProblemOutB.iDenominator > 1)
          and (k < TProblemValue.CalculateDenominatorValueSegment(AProblemOutB.iDenominator)) then
          k := TProblemValue.CalculateDenominatorValueSegment(AProblemOutB.iDenominator);
        if (pvTemp.iDenominator > 1) and (k < TProblemValue.CalculateDenominatorValueSegment(pvTemp.iDenominator)) then
          k := TProblemValue.CalculateDenominatorValueSegment(pvTemp.iDenominator);

        if FOptionFractionsHigherDenValues and (iGenerateCtr < VERYLOW_PRIORITY) then
          if Random(100) < aSegmentRefusePerc[k] then
            Continue;

        if not FractionsComplyWithOptions(AProblemType, k, AProblemOutA, AProblemOutB, pvTemp,
          {ALowPriority=}iGenerateCtr < VERYLOW_PRIORITY) then
          Continue;
      end;

      if FOptionApplyTables then
        _GenerateTableValues;

      // decimals normal
      if eDoGenerate = ddsDecimals then
      begin
        // decimals normal priority because of possible deadlock:
        // f.e.  1000 + 0.001 is a problem of size 1000.001 == 1000001
        // if the maximum answer is lower, decimals will never work
        if (iGenerateCtr < NORMAL_PRIORITY) then
          _ApplyDecimals(FOptionMaxNumberOfDecimals, FOptionDecimalsVary, bDoPercentages);
      end;

      if FOptionZeroPractice and (iGenerateCtr < NORMAL_PRIORITY) then
        _GenerateZeroPracticeValues;

      if bDoPercentages then
        _GeneratePercentages;

      if (eDoGenerate = ddsMoney) and (AMaximumAnswer > Power10(CurrencyDecimals))
        and (iGenerateCtr < HIGH_PRIORITY) then
      begin
        // create moneystyle problems
        if (AProblemType = PT_ADD) or (AProblemType = PT_SUBTRACT) then
        begin
          AProblemOutA.iValue := ConvertEndValueMoneyRandom(AProblemOutA.iValue, FOptionMoneyStyle);

          AProblemOutA.iDecimals := CurrencyDecimals;
          AProblemOutA.eStyle := vsMoney;

          AProblemOutB.iValue := ConvertEndValueMoneyRandom(AProblemOutB.iValue, FOptionMoneyStyle);

          AProblemOutB.iDecimals := CurrencyDecimals;
          AProblemOutB.eStyle := vsMoney;
        end;

        if (AProblemType = PT_MULTIPLY) then
        begin
          if (iGenerateCtr < ULTRALOW_PRIORITY) then
            if (AProblemOutA.iValue > 10) and (AProblemOutA.eStyle = vsNormal)
              and (AProblemOutB.iValue * (AProblemOutA.iValue div 2) < MAX_PROBLEMVALUE_VALUE) then
            begin
              iOldValue := AProblemOutA.iValue;

              AProblemOutA.iValue := Random(9) + 2;

              Assert(AProblemOutA.iValue > 0);

              AProblemOutB.iValue := AProblemOutB.iValue * (iOldValue div AProblemOutA.iValue);
            end;

          if not bDoPercentages then
            // normal
            AProblemOutB.iValue := ConvertEndValueMoneyRandom(AProblemOutB.iValue, FOptionMoneyStyle)
          else
            // make it easier for percentages with money
            AProblemOutB.iValue := ConvertEndValueMoneyRandom(AProblemOutB.iValue, mySimpleValues);

          AProblemOutB.iDecimals := CurrencyDecimals;
          AProblemOutB.eStyle := vsMoney;
        end;

        if (AProblemType = PT_DIVIDE) then
        begin
          if (iGenerateCtr < ULTRALOW_PRIORITY) then
            if (AProblemOutB.iValue > 10) and (AProblemOutB.eStyle = vsNormal)
              and (AProblemOutA.iValue * (AProblemOutB.iValue div 2) < MAX_PROBLEMVALUE_VALUE) then
            begin
              iOldValue := AProblemOutB.iValue;

              AProblemOutB.iValue := Random(9) + 2;

              Assert(AProblemOutB.iValue > 0);

              AProblemOutA.iValue := AProblemOutA.iValue * (iOldValue div AProblemOutB.iValue);
            end;

          AProblemOutA.iValue := ConvertEndValueMoneyRandom(AProblemOutA.iValue, FOptionMoneyStyle);

          AProblemOutA.iDecimals := CurrencyDecimals;
          AProblemOutA.eStyle := vsMoney;
        end;
      end;

      // decimals for units
      if (iGenerateCtr < NORMAL_PRIORITY) then
        if (eDoGenerate = ddsUnitLength) or (eDoGenerate = ddsUnitWeight) or (eDoGenerate = ddsUnitVolume) then
        begin
          Assert(FOptionUnitsMaxVisibleDecimals + High(TPvUnitRange) <= High(TDecimalDigits));

          _ApplyDecimals(FOptionUnitsMaxVisibleDecimals, {AllowDecimalsVary=} True, bDoPercentages);
        end;

      if eDoGenerate = ddsUnitLength then
        _GenerateUnits({AGenerateUnitSyle}usLength);

      if eDoGenerate = ddsUnitWeight then
        _GenerateUnits({AGenerateUnitSyle}usWeight);

      if eDoGenerate = ddsUnitVolume then
        _GenerateUnits({AGenerateUnitSyle}usVolume);

      // v4.0.2
      // call this after decimals/money/units
      if iGenerateCtr < HIGH_PRIORITY then
        if FOptionLargerValues > lvAllSignificantDigits then
          _GenerateLargerValues;

      // after changing all values, create division problems
      if AProblemType = PT_DIVIDE then
      begin
        if (AProblemOutA.eStyle <> vsFraction) and (AProblemOutB.eStyle <> vsFraction) then
        begin
          // v3.0.4 extra check for units
          if AProblemOutA.iValue * AProblemOutB.iValue > MAX_PROBLEMVALUE_VALUE then
            Continue;

          if (AProblemOutA.iValue = 0) or (AProblemOutB.iValue = 0) then
            Continue;

          AProblemOutA.iValue := AProblemOutA.iValue * AProblemOutB.iValue;

          Assert(AProblemOutA.iDecimals + AProblemOutB.iDecimals <= MAX_DECIMALS_LENGTH);
          AProblemOutA.iDecimals := AProblemOutA.iDecimals + AProblemOutB.iDecimals;
        end
        else
        begin
          pvTemp2 := TProblemValue.Create;
          try
            if not pvTemp2.SetAnswerForValues(PT_MULTIPLY, AProblemOutA, AProblemOutB) then
              Continue;

            AProblemOutA.CopyValues(pvTemp2);

            if eDoGenerate = ddsFractions then
            begin
              if FOptionFractionsAllowSegmentedDenValues then
                iMaxSegment := AForceMaxDenominatorValueSegment
              else
                iMaxSegment := High(TDenominatorValueSegment);

              if not FractionsComplyWithOptions(AProblemType, iMaxSegment, AProblemOutA, AProblemOutB, pvTemp2,
                {ALowPriority=}iGenerateCtr < VERYLOW_PRIORITY) then
                Continue;
            end;
          finally
            pvTemp2.Free;
          end;
        end;
      end;

      // v3.0.4
      if not AProblemOutA.IsValid then
        Continue;
      if not AProblemOutB.IsValid then
        Continue;

      prTemp.Clear;
      prTemp.iProblemType := AProblemType;
      prTemp.pvValueA := AProblemOutA;
      prTemp.pvValueB := AProblemOutB;

      if FOptionFractionsAllowSegmentedDenValues then
        iMaxSegment := AForceMaxDenominatorValueSegment
      else
        iMaxSegment := High(TDenominatorValueSegment);

      bProblemValuesOk := ProblemCompliesWithOptions(
        AProblemType, AMaximumAnswer, iMaxSegment, iGenerateCtr, AHistoryList, AProblemOutA, AProblemOutB);

      // v3.0.4
      if bProblemValuesOk and (iGenerateCtr < LOW_PRIORITY) then
        bProblemValuesOk := GetAcceptGeneratedProblem(eDoGenerate, prTemp, bDoPercentages);

      // Note: ABORTPROBLEM_PRIORITY is used to fire FOnCouldNotRuleOutDuplicates
    until bProblemValuesOk or (iGenerateCtr >= ABORTPROBLEM_PRIORITY);
  finally
    pvTemp.Free;
    prTemp.Free;
  end;

  if not bProblemValuesOk then
    Result := -1 // likely iGenerateCtr > ABORTPROBLEM_PRIORITY
  else
    Result := iGenerateCtr;
end;

initialization
  // catch program changes, must be true to work
  Assert(ABORTPROBLEM_PRIORITY > HIGH_PRIORITY);

end.
