unit ProblemValueClasses;

{------------------------------------------------------------------------------+
+-< Original filename: ProblemValueClasses.pas                                 |
|   Original project: RekenTest 4.4                                            |
|   Release date: 22-Feb-2021                                                  |
|   (c) Copyright 2002-2016 by Hendrik Jan Runhaar. All rights reserved.     >-+
|                                                                              |
+-< This Source Code Form is subject to the terms of the                       |
|   Mozilla Public License, v. 2.0. If a copy of the MPL was not distributed   |
|   with this file, You can obtain one at https://mozilla.org/MPL/2.0/       >-+
+------------------------------------------------------------------------------}

{
  Delphi 7 unit providing lowlevel functionality for educational math programs.

  Key features:
  - defines classes for problems: value A (problemtype) value B = correct answer
  - functionality to maintain lists of problems (based on TObjectList)
  - functionality to display problems to aligned and non-aligned strings
  - parse problems from text
  - functionality for creating and checking answers for problems
}

{$I ..\RtDefines.inc}

interface

uses
  Classes,
  Contnrs,
  SysUtils,
  StrUtils,
  ProblemValueTypes;

const
  PT_ADD = 0;
  PT_SUBTRACT = 1;
  PT_MULTIPLY = 2;
  PT_DIVIDE = 3;

  MAX_PROBLEMVALUE_LENGTH = 7;
  MAX_PROBLEMVALUE_VALUE = 9999999;
  // v4.4.0
  MIN_ANSWERVALUE_PROBLEMENGINE = 10;

  // v3.0.4  4->6
  MAX_DECIMALS_LENGTH = 6;
  MAX_CARRYDIGITS_COUNT = 6;

  PERC_DECIMALS_LENGTH = 2;

  MAX_FRACTION_LENGTH = 4;
  MAX_FRACTION_VALUE = 1000;
  MIN_ANSWERVALUE_FRACTION = 400; // v4.4.0: 200 -> 400
  MIN_FRACTIONVALUE_INTCONVENTION = 20;

  INVALID_RESULT = -1;

  MONEY_ALIGN_SPACES = '  ';
  PERC_ALIGN_SPACES = ' ';

  DEBUG_PROBLEMVALUE_OBSOLETE = False;

  COMMENT = '//';
  COMMENT3 = COMMENT + ' ';

const
  FRACTION_SEPARATOR = '|';

  PROBLEM_NUMERIC_CHARS = ['0'..'9', DEFAULT_DECIMALSEPARATOR, ALTERNATE_DECIMALSEPARATOR];
  PROBLEM_NUMERIC_CHARS_ARRAY: array[0..11] of string =
    ('0', '1', '2', '3', '4', '5', '6', '7', '8', '9', DEFAULT_DECIMALSEPARATOR, ALTERNATE_DECIMALSEPARATOR);

type
  TPercentageRangeMinus1_100 = -1..100;
  TPercentageRange0_100 = 0..100;
  TPercentageRange1_100 = 1..100;
  TPercentageRange1_99 = 1..99;

  TProblemTypeRange = PT_ADD..PT_DIVIDE;

  TIntProblemTypeArray = array[TProblemTypeRange] of integer;

  TDecimalDigits = 0..MAX_DECIMALS_LENGTH;

  // max number of digits + 2 for thousandseparator, example: 9,999,998 has 9 characters
  TAlignDigits = 0..MAX_PROBLEMVALUE_LENGTH + 2;

  TValueStyle = (vsNormal, vsPercentage, vsMoney, vsFraction, vsUnit);

  TProblemInteger = 0..MAX_PROBLEMVALUE_VALUE;
  TFractionInteger = 0..MAX_FRACTION_VALUE;

const
  MIN_FRACTION_DENOMINATORVALUE = 2;

type
  TDenominatorValueSegment = 0..11;
  TDenominatorValueSegmentArrayOfInteger = array[TDenominatorValueSegment] of integer;

const
  //  1  2  3  4  5  6  7  8  9 10 12 14 15 16 18 20 21 24 25 27 28 30 32 35 36 40 42 45 48 49 50 54 56 60 63 64 70 72 80 81 90 100
  DENONIMATOR_VALUE_SEGMENT_1 = [2, 4];
  DENONIMATOR_VALUE_SEGMENT_2 = DENONIMATOR_VALUE_SEGMENT_1 + [3];
  DENONIMATOR_VALUE_SEGMENT_3 = DENONIMATOR_VALUE_SEGMENT_2 + [5];
  DENONIMATOR_VALUE_SEGMENT_4 = DENONIMATOR_VALUE_SEGMENT_3 + [6, 10];
  DENONIMATOR_VALUE_SEGMENT_5 = DENONIMATOR_VALUE_SEGMENT_4 + [7, 8, 9];
  DENONIMATOR_VALUE_SEGMENT_6 = DENONIMATOR_VALUE_SEGMENT_5 + [12, 15, 20];
  DENONIMATOR_VALUE_SEGMENT_7 = DENONIMATOR_VALUE_SEGMENT_6 + [25, 50, 100];
  DENONIMATOR_VALUE_SEGMENT_8 = DENONIMATOR_VALUE_SEGMENT_7 + [14, 16, 18, 21, 30, 40];
  DENONIMATOR_VALUE_SEGMENT_9 = DENONIMATOR_VALUE_SEGMENT_8 + [24, 27, 28, 32, 60, 70, 80, 90];
  DENONIMATOR_VALUE_SEGMENT_10 =
    DENONIMATOR_VALUE_SEGMENT_9 + [35, 36, 42, 45, 48, 49, 54, 56, 63, 64, 72, 81];
  // segment 11 contains 2..1000

  MAX_DEN_IN_SEGMENT = 100;

type
  TProblemNumberEditStyle = (pneNone, pneValue, pneNumerator, pneDenominator, pneUnit);

  TProblemTextOption = (
    toThousandSeparator,
    toDisplaySymbol,
    toIncludeAnswer,
    toIncludeEqualSign,
    toExcludeFraction,
    toExcludeUnit
    );

  TProblemTextOptions = set of TProblemTextOption;

  TPvUnitRange = -3..3;
  TPvUnitRangeArray = array[TPvUnitRange] of boolean;

  TPvUnitStyle = (
    usNone,
    usLength,
    usWeight,
    usVolume
    );

const
  VALID_DISTANCE_UNITS: TPvUnitRangeArray = (
    True,
    True,
    True,
    True,
    False,
    True,
    True
    );

  UNIT_DISTANCE_TEXT: array[TPvUnitRange] of string = (
    'mm',
    'cm',
    'dm',
    'm',
    '??',
    'hm',
    'km'
    );

  VALID_WEIGHT_UNITS: TPvUnitRangeArray = (
    True,
    False,
    False,
    True,
    False,
    False,
    True
    );

  UNIT_WEIGHT_TEXT: array[TPvUnitRange] of string = (
    'mg',
    '??',
    '??',
    'g',
    '??',
    '??',
    'kg'
    );

  VALID_VOLUME_UNITS: TPvUnitRangeArray = (
    True,
    True,
    True,
    True,
    False,
    False,
    False
    );

  UNIT_VOLUME_TEXT: array[TPvUnitRange] of string = (
    'ml',
    'cl',
    'dl',
    'l',
    '??',
    '??',
    '??'
    );

  MAX_LENGTH_UNITTEXT = 2;

const
  PROBLEM_OPERATORS_INVALID_SUBSTRINGS: array[0..16] of string = (
    '=',
    FRACTION_SEPARATOR,
    DEFAULT_CURRENCYSTRING,
    '%',
    DEFAULT_DECIMALSEPARATOR,
    ALTERNATE_DECIMALSEPARATOR,
    ' ',
    '0',
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9'
    );

const
  PROBLEMOPERATOR_MAXLENGTH = 20;

type
  TBaseProblemObject = class(TObject)
  protected
    FReadOnly: Boolean;

    procedure Assert_NotReadOnly;
  public
    procedure AfterConstruction; override;

    procedure SetReadOnly; virtual;
    procedure SetWritable; virtual;

    procedure Clear; virtual;

    property bReadOnly: boolean read FReadOnly;
  end;

  TProblemValueAlign = record
    iDigitsBeforeDec: TAlignDigits;
    iDigitsAfterDec: TAlignDigits;
    iDigitsFracNum: TAlignDigits;
    iDigitsFracDen: TAlignDigits;
    iOperatorLength: Integer;
    bAlignMoneyStyle: Boolean;
    bAlignPercentageStyle: Boolean;
    bAlignUnitStyle: Boolean;
  end;

  TProblemValueTextRtfTags = record
    sBeforeLeadingsSpacesValue: string;
    sBeforeValue: string;
    sAfterValueBefUnit: string;
    sAfterValue: string;
    sBeforeNumerator: string;
    sAfterNumerator: string;
    sBeforeDenominator: string;
    sAfterDenominator: string;
    sAfterProblemText: string;
  end;

  TProblemValue = class(TBaseProblemObject)
  private
    FValue: TProblemInteger;
    FDecimals: TDecimalDigits;
    FStyle: TValueStyle;
    FFractionNumerator: TProblemInteger;
    FFractionDenominator: TFractionInteger;
    FUnitSize: TPvUnitRange;
    FUnitStyle: TPvUnitStyle;

    function GetValueAsIntegerConvention: TProblemInteger;

    function CalculateUnitDisplayValues(var DisplayValue: TProblemInteger;
      var DisplayDecimals: TDecimalDigits): Boolean;
    function GetDisplayUnitValue: TProblemInteger;
    function GetDisplayUnitDecimals: TDecimalDigits;
    function GetUnitText: string;
    function GetAsDebugText: string;
  protected
    procedure SetValue(const Value: TProblemInteger);
    procedure SetDecimals(const Value: TDecimalDigits);
    function GetStyle: TValueStyle;
    procedure SetStyle(const Value: TValueStyle);
    procedure SetFractionNumerator(const Value: TProblemInteger);
    procedure SetFractionDenominator(const Value: TFractionInteger);
    procedure SetUnitSize(const Value: TPvUnitRange);
    procedure SetUnitStyle(const Value: TPvUnitStyle);
  public
    procedure AfterConstruction; override;
    procedure Clear; override;
    procedure ClearFraction;

    procedure CopyValues(const pvSource: TProblemValue);
    function SetAnswerForValues(const AProblemType: TProblemTypeRange;
      const AProblemValueA, AProblemValueB: TProblemValue): Boolean;
  public // v4.0.0 public for debugging
    class function StripThousandSeparator(var AValue: string): Boolean;
    function ParseFromString(const sRawValue: string): Boolean;
    function CheckValue(
      const AExpectedStyle: TValueStyle;
      const AExpectedValue: TProblemInteger;
      const AExpectedDecimals: TDecimalDigits;
      const AExpectedFractionNumerator: TProblemInteger;
      const AExpectedFractionDenominator: TFractionInteger;
      const AExpectedUnitSize: TPvUnitRange;
      const AExpectedUnitStyle: TPvUnitStyle): Boolean;
    function TestParseFromString(
      const AProblemValue: string;
      const AExpectedStyle: TValueStyle;
      const AExpectedValue: TProblemInteger;
      const AExpectedDecimals: TDecimalDigits;
      const AExpectedFractionNumerator: TProblemInteger;
      const AExpectedFractionDenominator: TFractionInteger;
      const AExpectedUnitSize: TPvUnitRange;
      const AExpectedUnitStyle: TPvUnitStyle): Boolean;
  public
    function ValuesAreEqualBitwise(const pvOther: TProblemValue): Boolean;
    function ValuesAreEqualAsAnswer(const pvOther: TProblemValue;
      const RequireSimplifiedFractions: Boolean): Boolean;

    function ValueLessThanOrEqualToInteger(const AProblemValue: Integer): Boolean;
    function ValueGreaterThanInteger(const AProblemValue: Integer): Boolean;

    function GetTruncatedValue: TProblemInteger;
    function ConvertDecimalToFraction: Boolean;
    function ConvertFractionToDecimal: Boolean;

    procedure ConvertUnitToDecimalValue;

    function IncUnitSizeButKeepValueDecimals: Boolean;
    function DecUnitSizeButKeepValueDecimals: Boolean;
    function DecUnitSizeToDecimalsDisplayValue(const MaxUnitDecimals: TDecimalDigits;
      const LengthEnabled, WeightEnabled, VolumeEnabled: TPvUnitRangeArray): Boolean;
    function OptimizeUnitSizeToNonDecimalDisplayValue(
      const LengthEnabled, WeightEnabled, VolumeEnabled: TPvUnitRangeArray): Boolean;

    class function EqualizeDenominators(const pv1, pv2: TProblemValue): Boolean;
    class function CalculateDenominatorValueSegment(
      const ADenominator: TFractionInteger): TDenominatorValueSegment;
  private
    function GetDenominatorValueSegment: TDenominatorValueSegment;
  public
    function IsValid: Boolean;
    function IsEmpty: Boolean;
    function FractionIsValid: Boolean;
    function NumeratorIsValid: Boolean;
    function DenominatorIsvalid: Boolean;
    function UnitIsValid: Boolean;
    procedure RemoveTrailingZeros;
    function HasTrailingZeros: Boolean;
    procedure SimplifyFraction;
    function CanSimplifyFraction: Boolean;
    class function UnitStyleSizeValid(
      const UnitStyle: TPvUnitStyle; const UnitSize: TPvUnitRange): Boolean;
    class function GetUnitStyleSizeEnabled(const AUnitStyle: TPvUnitStyle;
      const AUnitSize: TPvUnitRange; const ALengthSizesEnabled,
      AWeightSizesEnabled, AVolumeSizesEnabled: TPvUnitRangeArray): Boolean;
    procedure ConvertUnitToDecimalTextValue;
    function ChangeValueForUnitSize(const NewUnitSize: TPvUnitRange): Boolean;

    procedure ClearAndAssign(const AValue: TProblemInteger; const ADecimals: TDecimalDigits);
    procedure ClearAndAssignFraction(const AValue: TProblemInteger;
      const ANumerator: TProblemInteger; ADenominator: TFractionInteger);
    procedure ClearAndAssignUnit(const AUnitStyle: TPvUnitStyle; const AValue: TProblemInteger;
      const ADecimals: TDecimalDigits; const AUnitSize: TPvUnitRange);

    procedure GetProblemValueMetrics(
      var iDigitsBeforeDecimal: TAlignDigits;
      var iDigitsAfterDecimal: TAlignDigits;
      var iDigitsFracNum, iDigitsFracDen: TAlignDigits);

    class procedure ClearRtfTags(var RtfTags: TProblemValueTextRtfTags);

    class procedure PostProcessAlignForThousandSeparator(var AAlign: TProblemValueAlign);
    class procedure PostProcessAlignForThousandSeparator_ObsoleteAlternative(var AAlign: TProblemValueAlign);
    function GetProblemValueText(
      const Options: TProblemTextOptions; const IncludeSymbol: boolean = True): string;
    function GetAlignedProblemValueText(const Options: TProblemTextOptions;
      const Align: TProblemValueAlign; const IncludeSymbol: Boolean): string;
    function GetAlignedProblemValueTextRTF(
      const Options: TProblemTextOptions; const Align: TProblemValueAlign;
      const RtfTags: TProblemValueTextRtfTags): string;

    class function AddCurrencySymbol(
      const AValueText: string; const AOnlyAlignSpaces: Boolean): string;
    procedure ConvertAnswerDecimalsToCurrencyDecimals;

    property iValue: TProblemInteger read FValue write SetValue;
    property iDecimals: TDecimalDigits read FDecimals write SetDecimals;
    property eStyle: TValueStyle read GetStyle write SetStyle;
    property iNumerator: TProblemInteger read FFractionNumerator write SetFractionNumerator;
    property iDenominator: TFractionInteger read FFractionDenominator write SetFractionDenominator;
    property iDenominatorValueSegment: TDenominatorValueSegment read GetDenominatorValueSegment;
    property iUnitSize: TPvUnitRange read FUnitSize write SetUnitSize;
    property eUnitStyle: TPvUnitStyle read FUnitStyle write SetUnitStyle;
    property iValueAsIntegerConvention: TProblemInteger read GetValueAsIntegerConvention;

    property iDisplayUnitValue: TProblemInteger read GetDisplayUnitValue;
    property iDisplayUnitDecimals: TDecimalDigits read GetDisplayUnitDecimals;
    property sUnitText: string read GetUnitText;

    property sAsDebugText: string read GetAsDebugText;
  end;

type
  TProblemCarryDigit = (pcdInvalid, pcdNoCarryDigit, pcdCarryDigit);

  TProblem = class(TBaseProblemObject)
  private
    FCorrectAnswerHelper: TProblemValue;
    FCachedCorrectAnswer: TProblemValue;

    procedure CalculateCorrectAnswer;

    function GetCorrectAnswer: TProblemValue;
  protected
    FProblemType: TProblemTypeRange;
    FProblemA: TProblemValue;
    FProblemB: TProblemValue;

    procedure SetProblemType(const Value: TProblemTypeRange);
    procedure SetProblemA(const Value: TProblemValue);
    procedure SetProblemB(const Value: TProblemValue);

    function GetIsValid: Boolean;
    function GetIsEmpty: Boolean;

    function GetContainsMoneyValues: Boolean;
    function GetContainsPercentageValues: Boolean;
    function GetContainsFractionValues: Boolean;
    function GetContainsUnitValues: Boolean;
  public
    procedure AfterConstruction; override;
    procedure BeforeDestruction; override;

    procedure Clear; override;

    procedure SetReadOnly; override;
    procedure SetWritable; override;

    procedure AssignValues(const AProblemType: TProblemTypeRange;
      const AProblemValueA, AProblemValueB: TProblemValue);
    procedure CopyValues(const ASource: TProblem);

    class function ValidateProblemOperators(
      const AOperators: TProblemTypeOperators): TProblemOperatorsValidation;
    function ParseFromString(
      const ASource: string; const AOperators: TProblemTypeOperators): Boolean;

    function ProblemsEqual(prOther: TProblem): Boolean;
    function GetGivenAnswerIsCorrect(const AGivenAnswer: TProblemValue;
      const ARequireSimplifiedFractions: Boolean): Boolean;
    function GetHighestValueAsIntConvention: TProblemInteger;

    function GetProblemText(const AOptions: TProblemTextOptions;
      const AAlign: TProblemValueAlign; const AOperators: TProblemTypeOperators): string;
    function GetProblemTextRTF(const AOptions: TProblemTextOptions;
      const AAlign: TProblemValueAlign; const AOperators: TProblemTypeOperators;
      const RtTagsA, RtfTagsB, RtfTagsCorrAnswer: TProblemValueTextRtfTags): string;

    function GetAsSimpleText(const AOperators: TProblemTypeOperators): string;

    function TestProblemAgainstAnswer(const AProblemText, AExpectedCorrectAnswer: string;
      const ARequireSimplifiedFractions: Boolean; const AOperators: TProblemTypeOperators;
      const AComment: string): Boolean; virtual;

    function GetNumberOfDecimals: TDecimalDigits;
    function GetAnswerUnitSize(const ALengthSizesEnabled, AWeightSizesEnabled,
      AVolumeSizesEnabled: TPvUnitRangeArray): TPvUnitRange;

    property iProblemType: TProblemTypeRange read FProblemType write SetProblemType;
    property pvValueA: TProblemValue read FProblemA write SetProblemA;
    property pvValueB: TProblemValue read FProblemB write SetProblemB;

    property pvCorrectAnswer: TProblemValue read GetCorrectAnswer;

    property IsValid: boolean read GetIsValid;
    property IsEmpty: boolean read GetIsEmpty;

    property bContainsMoneyValues: boolean read GetContainsMoneyValues;
    property bContainsPercentageValues: boolean read GetContainsPercentageValues;
    property bContainsFractionValues: boolean read GetContainsFractionValues;
    property bContainsUnitValues: boolean read GetContainsUnitValues;
  end;

type
  TMatchStyle = (msNone, msExactOnly, msNormal);

  TOnProblemExists = function(const AProblem: TProblem;
    const AMatchStyle: TMatchStyle): boolean of object;

  TProblemList = class(TObjectList)
  private
    FOnProblemExists: TOnProblemExists;
  protected
    function RemoveExistingProblems(const eMatchStyle: TMatchStyle;
      const iMaxNumber: Integer): Boolean;
  private
    function MatchValuesEqual(const prSource, prItem: TProblem): Boolean;
    function FindMatchStrict(const prSource: TProblem): Integer;
    function FindMatchNormal(const prSource: TProblem): Integer;

    function Get(const index: Integer): TProblem;
  public
    procedure AfterConstruction; override;
    procedure BeforeDestruction; override;

    function Add(const AObject: TProblem): Integer;
    function AddCopy(const AObject: TProblem): Integer;

    procedure CreateAndAddNewItem(const AProblemType: TProblemTypeRange;
      const AProblemA, AProblemB: TProblemValue);

    procedure Clear; override;

    function RemoveDuplicates: Integer;
    function RemoveInvalidProblems: Integer;

    procedure ParseProblemsFromStrings(const ARawProblems: TStrings; const AOperators: TProblemTypeOperators);

    function GetProblemMetrics(const AOperators: TProblemTypeOperators): TProblemValueAlign; virtual;
    class function GetHighestOperatorLength(const AProblem: TProblem;
      const ACurrentOperatorLength: Integer; const AOperators: TProblemTypeOperators): Integer;
    function FindMatch(const ASource: TProblem; const AMatchStyle: TMatchStyle): Integer;
    function ListContainsProblem(const ASource: TProblem): Boolean;
    function ListContainsUnitProblems: Boolean;

    class procedure PostProcessStrings(const AStringsToConvert: TStrings;
      const ACustomOperators: TProblemTypeOperators);

    property Items[const index: integer]: TProblem read Get; default;
    property OnProblemExists: TOnProblemExists read FOnProblemExists write FOnProblemExists;
  end;

  TProblemCompliesWithOptionsEvent = function(
    const AProblemType: TProblemTypeRange;
    const AMaximumAnswer: TProblemInteger;
    const AForceMaxDenValueSegment: TDenominatorValueSegment;
    const APriorityCtr: Integer;
    const AHistoryList: TProblemList;
    const AProblemValueA, AProblemValueB: TProblemValue): boolean of object;

  TProblemKind = (
    pkSizeBelow100,
    pkSizeBelow1000,
    pkSizeBelow10000,
    pkSizeOver10000,
    pkTables,
    pkTypeMistake,
    pkNoDecimals,
    pkDecimals,
    pkDecimal1WrongPos,
    pkDecimal2WrongPos,
    pkCross10,
    pkCross100,
    pkCross1000,
    pkCross10000,
    pkCross100000,
    pkCross1000000,
    pkPercentage,
    pkMoney);

  TProblemKinds = set of TProblemKind;

function Spaces(const ANumber: Integer): string;

procedure SwapIntegers(var iValue1, iValue2: Integer);

procedure InitProblemValueAlign(var rAProblemAlign: TProblemValueAlign);

function Power10(const AExtension: Integer): Integer;

function ProblemIsValid(const AProblemType: TProblemTypeRange;
  const AProblemValueA, AProblemValueB: TProblemValue): Boolean;

function GetCarryDigitWhenAdding(
  const AProblemAValue, AProblemBValue, A1EValue: Integer): TProblemCarryDigit;
function GetCarryDigitWhenSubtracting(
  const AProblemAValue, AProblemBValue, A1EValue: Integer): TProblemCarryDigit;

var
  // v4.4.0 avoid dependency on other units and use a separate debug flag
  PROBLEMVALUE_DEBUGGING: Boolean = False;

implementation

uses Math;

const
  FRACTION_SEPARATOR_RTF = '/';

function Spaces(const ANumber: Integer): string;
var
  i: Integer;
begin
  Result := '';

  if ANumber <= 0 then
    Exit;

  // this assertion blocks possible 'excessive memory consumption' ;)
  Assert(ANumber < 1024, 'Too many spaces');

  for i := 1 to ANumber do
    Result := Result + ' ';
end;

// this proc simply makes
// iValue1 := iValue2 and
// iValue2 := iValue1
procedure SwapIntegers(var iValue1, iValue2: Integer);
var
  iValueTemp: Integer;
begin
  iValueTemp := iValue1;

  iValue1 := iValue2;

  iValue2 := iValueTemp;
end;

procedure InitProblemValueAlign(var rAProblemAlign: TProblemValueAlign);
begin
  rAProblemAlign.iDigitsBeforeDec := 1;
  rAProblemAlign.iDigitsAfterDec := 0;
  rAProblemAlign.iDigitsFracNum := 0;
  rAProblemAlign.iDigitsFracDen := 0;
  rAProblemAlign.iOperatorLength := 1; // v4.3.0
  rAProblemAlign.bAlignMoneyStyle := False;
  rAProblemAlign.bAlignPercentageStyle := False;
  rAProblemAlign.bAlignUnitStyle := False;
end;

function Power10(const AExtension: Integer): Integer;
var
  i: Integer;
begin
  Assert(AExtension >= 0, 'Power10: AExtension < 1');
  // avoid int overflow
  Assert(AExtension < 10, 'Power10: AExtension >= 10');

  Result := 1;

  if AExtension = 0 then
    Exit;

  for i := 1 to AExtension do
    Result := Result * 10;
end;

function ProblemIsValid(const AProblemType: TProblemTypeRange;
  const AProblemValueA, AProblemValueB: TProblemValue): Boolean;
var
  AnswerValue: TProblemValue;
begin
  Assert(Assigned(AProblemValueA));
  Assert(Assigned(AProblemValueB));

  Result := AProblemValueA.IsValid;
  if Result then
    Result := AProblemValueB.IsValid;

  // v4.0.0
  // check answer valid improved
  if Result then
  begin
    AnswerValue := TProblemValue.Create;
    try
      Result := AnswerValue.SetAnswerForValues(AProblemType, AProblemValueA, AProblemValueB);

      if Result then
        Result := AnswerValue.IsValid;
    finally
      FreeAndNil(AnswerValue);
    end;
  end;
end;

//   TProblemCarryDigit = ( pcdInvalid, pcdNoCarryDigit, pcdCarryDigit );

// Returns pcdCarryDigit if SumA + SumB crosses 10^i1EValue otherwise it returns pcdNoCarryDigit
// Returns pcdInvalid (meaning invalid)
//    if ValueA > 0 and ValueB > 0
// or if ValueA + ValueB < 10^i1EValue
// 'tiental-, honderdtalpassering enz. optellen'
function GetCarryDigitWhenAdding(
  const AProblemAValue, AProblemBValue, A1EValue: Integer): TProblemCarryDigit;
var
  iBaseNumber: Integer;
  sProblemAPart, sProblemBPart: string;
  iProblemAPart, iProblemBPart: Integer;
begin
  // inital result is set to 'Invalid'
  Result := pcdInvalid;

  // iBaseNumber := 10^i1EValue
  case A1EValue of
    1: iBaseNumber := 10;
    2: iBaseNumber := 100;
    3: iBaseNumber := 1000;
    4: iBaseNumber := 10000;
    5: iBaseNumber := 100000;
    6: iBaseNumber := 1000000;
  else
    // exit if i1EValue is out of range
    Exit;
  end;

  // Check if sumvalues are > 0
  if (AProblemAValue <= 0) or (AProblemBValue <= 0) then
    Exit;

  // Check if the request is valid
  if (AProblemAValue + AProblemBValue < iBaseNumber) then
    Exit;

  sProblemAPart := IntToStr(AProblemAValue);
  if Length(sProblemAPart) < A1EValue then
    Exit;
  sProblemAPart :=
    Copy(sProblemAPart, Length(sProblemAPart) - A1EValue + 1, A1EValue);

  iProblemAPart := StrToInt(sProblemAPart);

  sProblemBPart := IntToStr(AProblemBValue);
  if Length(sProblemBPart) < A1EValue then
    Exit;
  sProblemBPart :=
    Copy(sProblemBPart, Length(sProblemBPart) - A1EValue + 1, A1EValue);

  iProblemBPart := StrToInt(sProblemBPart);

  if iProblemAPart + iProblemBPart >= iBaseNumber then
    Result := pcdCarryDigit
  else
    Result := pcdNoCarryDigit;
end;

// Returns pcdCarryDigit if SumA - SumB crosses 10^i1EValue otherwise it returns pcdNoCarryDigit
// Returns pcdInvalid
//    if SumA > 0 and SumB > 0
// or if SumA - SumB < 10^i1EValue
// 'tiental-, honderdtalpassering enz. aftrekken'
function GetCarryDigitWhenSubtracting(
  const AProblemAValue, AProblemBValue, A1EValue: Integer): TProblemCarryDigit;
var
  iBaseNumber: Integer;
  sProblemAPart, sProblemBPart: string;
  iProblemAPart, iProblemBPart: Integer;
begin
  // inital result is set to 'Invalid'
  Result := pcdInvalid;

  // iBaseNumber := 10^i1EValue
  case A1EValue of
    1: iBaseNumber := 10;
    2: iBaseNumber := 100;
    3: iBaseNumber := 1000;
    4: iBaseNumber := 10000;
    5: iBaseNumber := 100000;
    6: iBaseNumber := 1000000;
  else
    // exit if i1EValue is out of range
    Exit;
  end;

  // Check if sumvalues are > 0
  if (AProblemAValue <= 0) or (AProblemBValue <= 0) then
    Exit;

  // Check if the request is valid
  if (AProblemAValue - AProblemBValue < iBaseNumber) then
    Exit;
  if (AProblemAValue - AProblemBValue <= 0) then
    Exit;

  sProblemAPart := IntToStr(AProblemAValue);
  if Length(sProblemAPart) < A1EValue then
    Exit;
  sProblemAPart :=
    Copy(sProblemAPart, Length(sProblemAPart) - A1EValue + 1, A1EValue);

  iProblemAPart := StrToInt(sProblemAPart);

  sProblemBPart := IntToStr(AProblemBValue);
  if Length(sProblemBPart) < A1EValue then
    Exit;

  sProblemBPart := Copy(sProblemBPart, Length(sProblemBPart) - A1EValue + 1, A1EValue);

  iProblemBPart := StrToInt(sProblemBPart);

  if iProblemAPart - iProblemBPart < 0 then
    Result := pcdCarryDigit
  else
    Result := pcdNoCarryDigit;
end;

{ TBaseProblemObject }

procedure TBaseProblemObject.AfterConstruction;
begin
  inherited;

  FReadOnly := False;

  Clear;
end;

procedure TBaseProblemObject.Assert_NotReadOnly;
begin
  if PROBLEMVALUE_DEBUGGING then
    Assert(not FReadOnly);
end;

procedure TBaseProblemObject.SetReadOnly;
begin
  FReadOnly := True;
end;

procedure TBaseProblemObject.SetWritable;
begin
  FReadOnly := False;
end;

procedure TBaseProblemObject.Clear;
begin
  // clear if not readonly
  Assert_NotReadOnly;

  // clears other data too if overridden
end;

{ TProblemValue }

procedure TProblemValue.AfterConstruction;
begin
  inherited;

  // inherited AfterConstruction calls Clear
end;

procedure TProblemValue.SetValue(const Value: TProblemInteger);
begin
  Assert_NotReadOnly;

  // note: same variable name, but different in meaning: problemvalue = propertyvalue
  FValue := Value;
end;

procedure TProblemValue.SetDecimals(const Value: TDecimalDigits);
begin
  Assert_NotReadOnly;

  FDecimals := Value;
end;

function TProblemValue.GetStyle: TValueStyle;
begin
  Result := FStyle;
end;

procedure TProblemValue.SetStyle(const Value: TValueStyle);
var
  bSetStyleBackToNormal: Boolean;
begin
  Assert_NotReadOnly;

  //v3.0.4 avoid unnecesasary style assigments,
  // these can modify decimals (money+perc)
  if FStyle = Value then
    Exit;

  if (FStyle = vsUnit) and (FStyle <> Value) then
  begin
    FUnitSize := 0;
    FUnitStyle := usNone;
  end;

  FStyle := Value;

  // use a flag to avoid execptions ehre
  bSetStyleBackToNormal := False;

  if FStyle <> vsFraction then
  begin
    FFractionNumerator := 0;
    FFractionDenominator := 1;
  end
  else
    Assert(FDecimals = 0);

  // money style only (v3.0.2)
  // change values to valid format if needed
  // $4.2 -> $4.20
  // $4.200 -> $4.20, etc.
  if FStyle = vsMoney then
  begin
    while FDecimals > CurrencyDecimals do
    begin
      if FValue mod 10 = 0 then
      begin
        Dec(FDecimals);
        FValue := FValue div 10;
      end
      else
      begin
        bSetStyleBackToNormal := True;

        Break;
      end;
    end;

    while FDecimals < CurrencyDecimals do
    begin
      Assert(MAX_PROBLEMVALUE_VALUE div 10 < MaxInt, 'Possible overflow should be prevented here');
      if (FDecimals <> MAX_DECIMALS_LENGTH) and (FValue * 10 < MAX_PROBLEMVALUE_VALUE) then
      begin
        Inc(FDecimals);
        FValue := FValue * 10;
      end
      else
      begin
        bSetStyleBackToNormal := True;

        Break;
      end;
    end;
  end;

  if bSetStyleBackToNormal then
  begin
    // this value cannot be displayed in money-style
    FStyle := vsNormal;

    RemoveTrailingZeros;
  end;
end;

procedure TProblemValue.SetFractionNumerator(const Value: TProblemInteger);
begin
  if Value > 0 then
    Assert(FStyle = vsFraction);

  FFractionNumerator := Value;
end;

procedure TProblemValue.SetFractionDenominator(const Value: TFractionInteger);
begin
  if Value > 1 then
    Assert(FStyle = vsFraction);

  FFractionDenominator := Value;
end;

procedure TProblemValue.SetUnitSize(const Value: TPvUnitRange);
begin
  if INCLUDE_UNITS then
  begin
    if Value <> 0 then
      Assert(FUnitStyle <> usNone);

    FUnitSize := Value
  end
  else
    FUnitSize := 0;
end;

procedure TProblemValue.SetUnitStyle(const Value: TPvUnitStyle);
begin
  FUnitStyle := Value
end;

procedure TProblemValue.Clear;
begin
  inherited;

  FValue := 0;
  FDecimals := 0;
  FStyle := vsNormal;

  FFractionNumerator := 0;
  FFractionDenominator := 1;
  FUnitSize := 0;
  FUnitStyle := usNone;
end;

procedure TProblemValue.ClearFraction;
begin
  if FStyle <> vsFraction then
    Exit;

  eStyle := vsNormal;

  // just to be sure...
  Assert(FFractionNumerator = 0);
end;

procedure TProblemValue.CopyValues(const pvSource: TProblemValue);
begin
  Assert_NotReadOnly;

  Assert(Assigned(pvSource));

  FValue := pvSource.iValue;
  FDecimals := pvSource.iDecimals;
  FStyle := pvSource.eStyle;

  FFractionNumerator := pvSource.iNumerator;
  FFractionDenominator := pvSource.iDenominator;

  FUnitSize := pvSource.iUnitSize;
  FUnitStyle := pvSource.eUnitStyle;
end;

function TProblemValue.SetAnswerForValues(const AProblemType: TProblemTypeRange;
  const AProblemValueA, AProblemValueB: TProblemValue): Boolean;
var
  iNum, iDen, iNumB, iDenB: Integer;
  AnswerOut: TProblemValue;

  function _SimplifyFractionsNumDenAndWriteAnswerOut: Boolean;
  var
    i: Integer;
  begin
    // assumes iDen, iNum and AnswerOut are initialized

    Result := False;

    if iDen = 0 then
      Exit;

    // simplify found values
    for i := MIN_FRACTION_DENOMINATORVALUE to iDen do
    begin
      while (iNum mod i = 0) and (iDen mod i = 0) do
      begin
        iNum := iNum div i;
        iDen := iDen div i;
      end;

      if (i > iNum) and (i > iDen) then
        Break;
    end;

    // too high
    if iDen > High(TFractionInteger) then
      Exit;

    // compensate 'negative' fraction (subtraction only)
    while (iNum < 0) and (AnswerOut.iValue > 0) do
    begin
      iNum := iNum + iDen;

      // v4.4.0 avoid exception, removed try-except
      if AnswerOut.iValue - 1 <= 0 then
        Exit;

      AnswerOut.iValue := AnswerOut.iValue - 1;
    end;

    if iDen = 0 then
      Exit;

    AnswerOut.eStyle := vsFraction;
    // v4.4.0 avoid range check error
    if AnswerOut.iValue + (iNum div iDen) > MAX_PROBLEMVALUE_VALUE then
      Exit;

    AnswerOut.iValue := AnswerOut.iValue + (iNum div iDen);

    iNum := iNum mod iDen;

    if (iNum < 0) or (iNum > MAX_PROBLEMVALUE_VALUE) then
      Exit;

    AnswerOut.iNumerator := iNum;
    AnswerOut.iDenominator := iDen;

    AnswerOut.SimplifyFraction;

    Result := True;
  end;

  function _SetDecimalsEqual(const AProblemType: TProblemTypeRange;
    const AProblemValueA, AProblemValueB: TProblemValue): Boolean;
  var
    bProblemAIsSmallest: Boolean;
    i: Integer;
  begin
    Result := False;

    Assert(Assigned(AProblemValueA));
    Assert(Assigned(AProblemValueB));

    // check if decimals are equal and make them equal
    // --> only for add and subtract
    if (AProblemType = PT_ADD) or (AProblemType = PT_SUBTRACT) then
    begin
      if AProblemValueA.iDecimals <> AProblemValueB.iDecimals then
      begin
        if (AProblemValueA.eStyle <> vsNormal) or (AProblemValueB.eStyle <> vsNormal) then
          // should not happen
          Exit;

        if AProblemValueA.iDecimals < AProblemValueB.iDecimals then
          bProblemAIsSmallest := True
        else
          bProblemAIsSmallest := False;

        // make decimals to the HIGHEST decimals
        if bProblemAIsSmallest then
        begin
          // increase decimals problem A
          for i := 1 to AProblemValueB.iDecimals - AProblemValueA.iDecimals do
          begin
            // check if the values remain inside boundaries
            if (AProblemValueA.iValue * 10 < MAX_PROBLEMVALUE_VALUE) and
              (AProblemValueA.iDecimals < MAX_DECIMALS_LENGTH) then
            begin
              AProblemValueA.iValue := AProblemValueA.iValue * 10;
              AProblemValueA.iDecimals := AProblemValueA.iDecimals + 1;
            end
            else
              // exit if value out of range
              Exit;
          end;
        end
        else
        begin
          // increase decimals problem B
          for i := 1 to AProblemValueA.iDecimals - AProblemValueB.iDecimals do
          begin
            // check if the values remain inside boundaries
            if (AProblemValueB.iValue * 10 < MAX_PROBLEMVALUE_VALUE) and
              (AProblemValueB.iDecimals < MAX_DECIMALS_LENGTH) then
            begin
              AProblemValueB.iValue := AProblemValueB.iValue * 10;
              AProblemValueB.iDecimals := AProblemValueB.iDecimals + 1;
            end
            else
              // exit if value out of range
              Exit;
          end;
        end;
      end;

      // v4.0.0
      if PROBLEMVALUE_DEBUGGING then
      try
        Assert(AProblemValueA.iDecimals = AProblemValueB.iDecimals,
          Format('[AProblemValueA=%s] [AProblemValueB=%s]',
          [AProblemValueA.sAsDebugText, AProblemValueB.sAsDebugText]));
      except
      end;
    end;

    Result := True;
  end;

var
  bDivideAnswerOk: Boolean;
  iDivideDecimals, iExtraDecimals: Integer;
  pvTempProblemA, pvTempProblemB, pvHelper: TProblemValue;
var
  iDivValue: Int64;
  MultiplicationValue: Int64;
begin
  Assert_NotReadOnly;

  Assert(Assigned(AProblemValueA));
  Assert(Assigned(AProblemValueB));

  Result := False;

  pvTempProblemA := TProblemValue.Create;
  pvTempProblemB := TProblemValue.Create;
  AnswerOut := TProblemValue.Create;
  try
    try
      // use a copy, keep the original values intact
      pvTempProblemA.CopyValues(AProblemValueA);
      pvTempProblemB.CopyValues(AProblemValueB);

      // v4.0.0 for fractions

      pvTempProblemA.RemoveTrailingZeros;
      pvTempProblemB.RemoveTrailingZeros;

      pvTempProblemA.SimplifyFraction;
      pvTempProblemB.SimplifyFraction;

      AnswerOut.Clear;

      // check for invalid problem values
      if (not pvTempProblemA.IsValid) or
        (not pvTempProblemB.IsValid) then
        Exit;

      // v4.0.0
      if pvTempProblemA.eStyle = vsMoney then
      begin
        pvTempProblemA.eStyle := vsNormal;
        pvTempProblemA.RemoveTrailingZeros;
      end;
      if pvTempProblemB.eStyle = vsMoney then
      begin
        pvTempProblemB.eStyle := vsNormal;
        pvTempProblemB.RemoveTrailingZeros;
      end;

      if AProblemType = PT_MULTIPLY then
      begin
        // v3.0.4
        // this will not reject larger values
        // v4.0.0 moved up before converting to decimals, for fractions
        if pvTempProblemA.eStyle = vsPercentage then
        begin
          pvTempProblemA.eStyle := vsNormal;
          pvTempProblemA.RemoveTrailingZeros;
        end;
        if pvTempProblemB.eStyle = vsPercentage then
        begin
          pvTempProblemB.eStyle := vsNormal;
          pvTempProblemB.RemoveTrailingZeros;
        end;
      end;

      // convert fraction <-> decimal if needed
      if ((pvTempProblemA.eStyle = vsNormal) and (pvTempProblemA.iDecimals > 0))
        and (pvTempProblemB.eStyle = vsFraction) then
        // try to
        if not pvTempProblemA.ConvertDecimalToFraction then
          // try to
          if not pvTempProblemB.ConvertFractionToDecimal then
            // invalid fraction/decimal combi
            Exit;

      if ((pvTempProblemB.eStyle = vsNormal) and (pvTempProblemB.iDecimals > 0))
        and (pvTempProblemA.eStyle = vsFraction) then
        // try to
        if not pvTempProblemB.ConvertDecimalToFraction then
          // try to
          if not pvTempProblemA.ConvertFractionToDecimal then
            // invalid fraction/decimal combi
            Exit;

      // units -> normal decimals
      // not really needed, but avoids complaining by SetDecimalsEqual
      if (pvTempProblemA.eStyle = vsUnit) then
        pvTempProblemA.ConvertUnitToDecimalValue;
      if (pvTempProblemB.eStyle = vsUnit) then
        pvTempProblemB.ConvertUnitToDecimalValue;

      // the problem is cleaned here, but the cleaning is not given back
      // v3.0.4 fix: checking for validity
      // beforehand 10000-0.0001 was accepted with 9989,999 as answer
      if not _SetDecimalsEqual(AProblemType, pvTempProblemA, pvTempProblemB) then
        Exit;

      // create correct answer
      case AProblemType of
        PT_ADD:
          begin
            // v3.0.4 to avoid range check error
            if pvTempProblemA.iValue + pvTempProblemB.iValue > MAX_PROBLEMVALUE_VALUE then
              Exit;

            AnswerOut.iValue := pvTempProblemA.iValue + pvTempProblemB.iValue;

            // decimals of problem A and problem B are made equal above
            AnswerOut.iDecimals := pvTempProblemA.iDecimals;

            // cannot be percentage type
            if (pvTempProblemA.eStyle = vsPercentage) or (pvTempProblemB.eStyle = vsPercentage) then
              Exit;

            if (pvTempProblemA.eStyle = vsFraction) or (pvTempProblemB.eStyle = vsFraction) then
            begin
              iDen := pvTempProblemA.iDenominator * pvTempProblemB.iDenominator;
              iNum := (pvTempProblemB.iDenominator * pvTempProblemA.iNumerator)
                + (pvTempProblemA.iDenominator * pvTempProblemB.iNumerator);

              if not _SimplifyFractionsNumDenAndWriteAnswerOut then
                Exit;

              // no fraction as answer
              if AnswerOut.iNumerator = 0 then
                AnswerOut.eStyle := vsNormal;
            end;
          end;

        PT_SUBTRACT:
          begin
            if pvTempProblemB.iValue > pvTempProblemA.iValue then
              Exit;

            AnswerOut.iValue := pvTempProblemA.iValue - pvTempProblemB.iValue;

            // decimals of problem A and problem B are made equal above
            AnswerOut.iDecimals := pvTempProblemA.iDecimals;

            // cannot be percentage type
            if (pvTempProblemA.eStyle = vsPercentage) or (pvTempProblemB.eStyle = vsPercentage) then
              Exit;

            if (pvTempProblemA.eStyle = vsFraction) or (pvTempProblemB.eStyle = vsFraction) then
            begin
              iDen := pvTempProblemA.iDenominator * pvTempProblemB.iDenominator;
              iNum := (pvTempProblemB.iDenominator * pvTempProblemA.iNumerator)
                - (pvTempProblemA.iDenominator * pvTempProblemB.iNumerator);

              if not _SimplifyFractionsNumDenAndWriteAnswerOut then
                Exit;

              // no fraction as answer
              if AnswerOut.iNumerator = 0 then
                AnswerOut.eStyle := vsNormal;
            end;
          end;

        PT_MULTIPLY:
          begin
            // invalid number of decimals
            if pvTempProblemA.iDecimals + pvTempProblemB.iDecimals > MAX_DECIMALS_LENGTH then
              Exit;

            // only one value can vsPercentage type
            if (pvTempProblemA.eStyle = vsPercentage)
              and (pvTempProblemB.eStyle = vsPercentage) then
              Exit;

            // use Int64 to avoid integer overflows
            MultiplicationValue := Int64(pvTempProblemA.iValue) * Int64(pvTempProblemB.iValue);
            if MultiplicationValue <= High(TProblemInteger) then
              AnswerOut.iValue := pvTempProblemA.iValue * pvTempProblemB.iValue
            else
              Exit;

            AnswerOut.iDecimals := pvTempProblemA.iDecimals + pvTempProblemB.iDecimals;

            // clean answer before checking perc+money to avoid unnecesary rejects here
            AnswerOut.RemoveTrailingZeros;

            if (pvTempProblemA.eStyle = vsFraction) or (pvTempProblemB.eStyle = vsFraction) then
            begin
              AnswerOut.Clear;

              iDen := pvTempProblemA.iDenominator * pvTempProblemB.iDenominator;
              iNum := (
                (pvTempProblemA.iValue * pvTempProblemA.iDenominator) + pvTempProblemA.iNumerator
                ) * (
                (pvTempProblemB.iValue * pvTempProblemB.iDenominator) + pvTempProblemB.iNumerator
                );

              if not _SimplifyFractionsNumDenAndWriteAnswerOut then
                Exit;

              // no fraction as answer
              if AnswerOut.iNumerator = 0 then
                AnswerOut.eStyle := vsNormal;
            end;
          end;

        PT_DIVIDE:
          begin
            bDivideAnswerOk := True;

            if (pvTempProblemA.eStyle = vsFraction) or (pvTempProblemB.eStyle = vsFraction) then
            begin
              // fractions

              // the complete answer will be calulated again for fractions, so clear
              AnswerOut.Clear;

              pvHelper := TProblemValue.Create;
              try
                pvHelper.CopyValues(pvTempProblemB);

                // 'breuken delen is vermenigvuldigen met het omgekeerde'
                iDenB := (pvTempProblemB.iValue * pvTempProblemB.iDenominator)
                  + pvTempProblemB.iNumerator;
                iNumB := pvTempProblemB.iDenominator;

                iDen := pvTempProblemA.iDenominator * iDenB;
                iNum := ((pvTempProblemA.iValue * pvTempProblemA.iDenominator)
                  + pvTempProblemA.iNumerator)
                  * iNumB;
              finally
                pvHelper.Free;
              end;

              if not _SimplifyFractionsNumDenAndWriteAnswerOut then
                Exit;

              // no fraction as answer
              if AnswerOut.iNumerator = 0 then
                AnswerOut.eStyle := vsNormal;
            end
            else
            begin
              // non-fractions

              if pvTempProblemB.iValue = 0 then
                Exit;

              iDivValue := pvTempProblemA.iValue;

              // init, was a bug
              iExtraDecimals := 0;

              // make problem A bigger to get a valid answer
              while (iDivValue mod pvTempProblemB.iValue <> 0)
                and (iExtraDecimals < MAX_DECIMALS_LENGTH) do
              begin
                iDivValue := iDivValue * 10;

                Inc(iExtraDecimals);
              end;

              // fix v3.0.4
              iDivideDecimals :=
                pvTempProblemA.iDecimals - pvTempProblemB.iDecimals + iExtraDecimals;

              Assert(iDivideDecimals >= -MAX_DECIMALS_LENGTH, 'Invalid decimalno divide answer.');

              while iDivideDecimals < 0 do
              begin
                iDivValue := iDivValue * 10;
                Inc(iDivideDecimals);
                if iDivValue > MAX_PROBLEMVALUE_VALUE then
                  bDivideAnswerOk := False;
              end;

              if iDivValue mod pvTempProblemB.iValue = 0 then
              begin
                // answer is an integer value
                // normal style

                Assert(pvTempProblemB.iValue <> 0);
                iDivValue := iDivValue div pvTempProblemB.iValue;

                while (iDivideDecimals > 0) and (iDivValue > 0) and (iDivValue mod 10 = 0) do
                begin
                  Dec(iDivideDecimals);
                  iDivValue := iDivValue div 10;
                end;

                // exit here, iDivideDecimals may be out of range (0..4)
                if not bDivideAnswerOk then
                  Exit;

                if iDivValue > MAX_PROBLEMVALUE_VALUE then
                  Exit;

                try
                  AnswerOut.iValue := iDivValue;
                except
                  // range check error, debugger stops here
                  Exit;
                end;

                if (iDivideDecimals < 0) or (iDivideDecimals > MAX_DECIMALS_LENGTH) then
                  Exit;

                AnswerOut.iDecimals := iDivideDecimals;
              end
              else
              begin
                // answer is not an integer value

                // try to go for fractions, but
                if not INCLUDE_FRACTIONS then
                  Exit;
                if pvTempProblemA.eStyle <> vsNormal then
                  Exit;
                if pvTempProblemB.eStyle <> vsNormal then
                  Exit;

                // bijv. 1 / 0.3 = antwoord in breuken
                // dit moet nog, nu: exit
                if (pvTempProblemA.iDecimals > 0) or (pvTempProblemB.iDecimals > 0) then
                  Exit;

                Assert(pvTempProblemB.iValue > 0);
                if (pvTempProblemA.iValue mod pvTempProblemB.iValue <= MAX_FRACTION_VALUE)
                  and (pvTempProblemB.iValue <= MAX_FRACTION_VALUE) then
                begin
                  try
                    AnswerOut.eStyle := vsFraction;
                    AnswerOut.iValue := pvTempProblemA.iValue div pvTempProblemB.iValue;
                    AnswerOut.iNumerator := pvTempProblemA.iValue mod pvTempProblemB.iValue;
                    AnswerOut.iDenominator := pvTempProblemB.iValue;
                    AnswerOut.SimplifyFraction;
                  except
                    if PROBLEMVALUE_DEBUGGING then
                      raise;

                    Exit;
                  end;
                end
                else
                  // v4.0.0
                  // invalid fraction
                  Exit;
              end;

              // cannot be percentage type
              if (pvTempProblemA.eStyle = vsPercentage)
                or (pvTempProblemB.eStyle = vsPercentage) then
                Exit;
            end;
          end
      else
        raise Exception.Create('Invalid problemtype number');
      end;

      if INCLUDE_UNITS then
      begin
        // Note: be sure to access AProblemValueA and AProblemValueB read-only here

        if (AProblemValueA.eStyle = vsUnit) or (AProblemValueB.eStyle = vsUnit) then
        begin
          if AnswerOut.eStyle = vsFraction then
            if not AnswerOut.ConvertFractionToDecimal then
              // fraction can't be written as decimal value, invalid for units
              Exit;

          Assert(AnswerOut.eStyle <> vsFraction);

          AnswerOut.eStyle := vsUnit;

          case AProblemType of
            PT_ADD, PT_SUBTRACT:
              begin
                // both must be of style vsUnit
                if (AProblemValueA.eStyle <> vsUnit) or (AProblemValueB.eStyle <> vsUnit) then
                  Exit;
                // both unitstyles must be the same
                if (AProblemValueA.eUnitStyle <> AProblemValueB.eUnitStyle) then
                  Exit;

                AnswerOut.eUnitStyle := AProblemValueA.eUnitStyle;
              end;

            PT_MULTIPLY:
              begin
                // only one can be be of style vsUnit
                if (AProblemValueA.eStyle = vsUnit) and (AProblemValueB.eStyle = vsUnit) then
                  Exit;

                if AProblemValueA.eStyle = vsUnit then
                  AnswerOut.eUnitStyle := AProblemValueA.eUnitStyle
                else
                  AnswerOut.eUnitStyle := AProblemValueB.eUnitStyle;
              end;
            PT_DIVIDE:
              begin
                // only A can be be of style vsUnit
                if (AProblemValueB.eStyle = vsUnit) then
                  Exit;

                AnswerOut.eUnitStyle := AProblemValueA.eUnitStyle;
              end;
          else
            Assert(False);
          end;

          // iUnitSize can be between -3..3, this doesn't change the value (1g == 0.0001kg == 1000mg)
          AnswerOut.iUnitSize := 0;

          if AnswerOut.eStyle = vsUnit then
            Assert(AnswerOut.eUnitStyle <> usNone);
        end;
      end;

      // check for invalid problem values
      if not AnswerOut.IsValid then
        Exit;
    except
      Result := False;
      Exit;
    end;

    // v4.0.0 convert back to money
    // moved to here for fractions
    case AProblemType of
      PT_ADD, PT_SUBTRACT, PT_MULTIPLY:
        if (AProblemValueA.eStyle = vsMoney) or (AProblemValueB.eStyle = vsMoney) then
        begin
          if AnswerOut.eStyle = vsFraction then
            if not AnswerOut.ConvertFractionToDecimal then
              Exit;

          AnswerOut.eStyle := vsMoney;

          // if it can't be money-style bail out
          if AnswerOut.eStyle <> vsMoney then
            Exit;
        end;

      PT_DIVIDE:
        begin
          // money style: $8:2=$4
          if (AProblemValueA.eStyle = vsMoney) and (AProblemValueB.eStyle = vsNormal) then
          begin
            if AnswerOut.eStyle = vsFraction then
              if not AnswerOut.ConvertFractionToDecimal then
                Exit;

            AnswerOut.eStyle := vsMoney;

            // if it can't be money-style bail out
            if AnswerOut.eStyle <> vsMoney then
              Exit;
          end;

          // both: $8:$4=2 -> normal
          if (AProblemValueA.eStyle = vsMoney) and (AProblemValueB.eStyle = vsMoney) then
            AnswerOut.eStyle := vsNormal;

          // invalid money style 8:$2 = *invalid*
          if (AProblemValueA.eStyle = vsNormal) and (AProblemValueB.eStyle = vsMoney) then
            Exit;
        end;
    else
      Assert(False);
    end;

    // invalid CurrencyDecimals
    if (AnswerOut.eStyle = vsMoney) and (AnswerOut.iDecimals <> CurrencyDecimals) then
      Exit;

    Result := True;
  finally
    Self.CopyValues(AnswerOut);

    FreeAndNil(pvTempProblemA);
    FreeAndNil(pvTempProblemB);
    FreeAndNil(AnswerOut);
  end;
end;

// v4.4.0
class function TProblemValue.StripThousandSeparator(var AValue: string): Boolean;

  function _StripSeparatorBetweenNumerics(var s: string): Boolean;
  var
    i: Integer;
    Output: string;
  begin
    Output := s;
    Result := True;

    i := Length(s);
    while i > 1 do
    begin
      if SameText(s[i], ThousandSeparator) then
        System.Delete(Output, i, 1);

      Dec(i);
    end;

    if Result then
      s := Output;
  end;

var
  i: Integer;
  BeginProblemValuePos, EndProblemValuePos: Integer;
  ProblemValue: string;
  ValuePart: string;
  FractionPart: string;
begin
  Result := False;

  if AValue = '' then
  begin
    Result := True;
    Exit;
  end;

  i := 1;
  while (i < Length(AValue) - 1) do
  begin
    if AValue[i] in ['0'..'9'] then
      Break;

    Inc(i);
  end;
  BeginProblemValuePos := i;

  i := Length(AValue);
  while (i > 1) do
  begin
    if AValue[i] in ['0'..'9'] then
      Break;

    Dec(i);
  end;
  EndProblemValuePos := i;

  // no numbers found
  if (BeginProblemValuePos = Length(AValue)) or (EndProblemValuePos = 1) then
  begin
    Result := True;
    Exit;
  end;

  ProblemValue := AValue;
  if EndProblemValuePos < Length(AValue) then
    System.Delete(ProblemValue, EndProblemValuePos + 1, MaxInt);
  if BeginProblemValuePos > 1 then
    System.Delete(ProblemValue, 1, BeginProblemValuePos - 1);

  if Pos(FRACTION_SEPARATOR, ProblemValue) > 0 then
  begin
    while Pos(' ' + FRACTION_SEPARATOR, ProblemValue) > 0 do
      ProblemValue := StringReplace(ProblemValue, ' ' + FRACTION_SEPARATOR, FRACTION_SEPARATOR, []);
    while Pos(FRACTION_SEPARATOR + ' ', ProblemValue) > 0 do
      ProblemValue := StringReplace(ProblemValue, FRACTION_SEPARATOR + ' ', FRACTION_SEPARATOR, []);

    // Example: 1.234 5 | 6
    ValuePart := Copy(ProblemValue, 1, Pos(FRACTION_SEPARATOR, ProblemValue));
    Assert(Length(ValuePart) > 0);

    // "123"
    i := Length(ValuePart);
    // find first numerical char left of pipe (find the "5")
    while (i > 0) do
    begin
      if ValuePart[i] in ['0'..'9'] then
        Break;

      Dec(i);
    end;

    if i = 0 then
    begin
      // invalid fraction
      Result := True;
      Exit;
    end;

    // find first non-numerical char left of numerical-pipe (Find space left of "5")
    while (i > 0) do
    begin
      if ThousandSeparator = ' ' then
      begin
        if not (ValuePart[i] in ['0'..'9']) then
          Break;
      end
      else
      begin
        if not (ValuePart[i] in ['0'..'9', ThousandSeparator]) then
          Break;
      end;

      Dec(i);
    end;

    // i is a space and separates value and fraction
    ValuePart := Trim(Copy(ProblemValue, 1, i));
    FractionPart := Trim(Copy(ProblemValue, i, MaxInt));

    if not _StripSeparatorBetweenNumerics(ValuePart) then
      Exit;
    if not _StripSeparatorBetweenNumerics(FractionPart) then
      Exit;

    ProblemValue := ValuePart + ' ' + FractionPart;
  end
  else
  begin
    ValuePart := Trim(ProblemValue);
    FractionPart := '';

    if not _StripSeparatorBetweenNumerics(ValuePart) then
      Exit;

    ProblemValue := ValuePart;
  end;

  // alleen value part ont-thousandseppen, fraction part mag geen thousans sep bevatten

  if (BeginProblemValuePos > 1) and (EndProblemValuePos < Length(AValue)) then
    AValue := Copy(AValue, 1, BeginProblemValuePos - 1) + ProblemValue + Copy(AValue, EndProblemValuePos + 1, MaxInt)
  else
    if (BeginProblemValuePos > 1) then
      AValue := Copy(AValue, 1, BeginProblemValuePos - 1) + ProblemValue
    else
      if (EndProblemValuePos < Length(AValue)) then
        AValue := ProblemValue + Copy(AValue, EndProblemValuePos + 1, MaxInt)
      else
        AValue := ProblemValue;

  Result := True;
end;

// Result indicates success
function TProblemValue.ParseFromString(const sRawValue: string): Boolean;

  procedure _ParseUnits(const APostFix: string);
  var
    AUnitSize: TPvUnitRange;
  begin
    // in sub-proc to avoid hint

    for AUnitSize := Low(TPvUnitRange) to High(TPvUnitRange) do
    begin
      if APostfix = UNIT_DISTANCE_TEXT[AUnitSize] then
      begin
        FStyle := vsUnit;
        FUnitSize := AUnitSize;
        FUnitStyle := usLength;

        // just to be sure
        Assert(VALID_DISTANCE_UNITS[iUnitSize]);

        Break;
      end;

      if APostfix = UNIT_WEIGHT_TEXT[AUnitSize] then
      begin
        FStyle := vsUnit;
        FUnitSize := AUnitSize;
        FUnitStyle := usWeight;

        // just to be sure
        Assert(VALID_WEIGHT_UNITS[iUnitSize]);

        Break;
      end;

      if APostfix = UNIT_VOLUME_TEXT[AUnitSize] then
      begin
        FStyle := vsUnit;
        FUnitSize := AUnitSize;
        FUnitStyle := usVolume;

        // just to be sure
        Assert(VALID_VOLUME_UNITS[iUnitSize]);

        Break;
      end;

      // compensate for unitsize later on
    end;
  end;

var
  i, iPosPostFix: Integer;
  iDecSeparatorPos, iSpacePos, iFracSepPos: Integer;
  iProblemValue, iCode: Integer;
  iVal, iNum, iDen: Integer;
  bValidFraction: Boolean;
  sPrefix, sValue: string;
  sPostFix: string;
begin
  Assert_NotReadOnly;

  // v4.3.0: fix
  Clear;

  Result := False;

  try
    sPrefix := '';
    sValue := Trim(sRawValue);

    // v4.4.0
    if INCLUDE_THOUSAND_SEPARATORS then
      if not StripThousandSeparator({var}sValue) then
        Exit;

    for i := 1 to Length(sValue) do
      if sValue[i] in PROBLEM_NUMERIC_CHARS + [DecimalSeparator] then
      begin
        sPrefix := Copy(sValue, 1, i - 1);
        Break;
      end;

    sPostfix := '';
    iPosPostFix := MaxInt;
    for i := Length(sValue) downto 1 do
      if (sValue[i] in PROBLEM_NUMERIC_CHARS + [DecimalSeparator]) then
      begin
        sPostfix := Copy(sValue, i + 1, MAXINT);
        iPosPostFix := i;
        Break;
      end;

    // v4.4.0 fix: trim text before and after correctly
    // remove postfix first
    sValue := Copy(sValue, 1, iPosPostFix);
    // then remove prefix
    System.Delete(sValue, 1, Length(sPrefix));

    sPrefix := Trim(sPrefix);
    sValue := Trim(sValue);
    sPostfix := Trim(sPostfix);

    if Length(sValue) < 1 then
      Exit;

    // find style
    FStyle := vsNormal;

    if INCLUDE_FRACTIONS then
    begin
      if (Pos(FRACTION_SEPARATOR, sValue) > 0) then
        FStyle := vsFraction;
    end;

    if (Pos(ProblemValueTypes.CurrencyString, sPrefix) > 0) or (Pos(DEFAULT_CURRENCYSTRING, sPrefix) > 0) then
      FStyle := vsMoney;
    if (Pos(ProblemValueTypes.CurrencyString, sPostfix) > 0) or (Pos(DEFAULT_CURRENCYSTRING, sPostfix) > 0) then
      FStyle := vsMoney;

    if Pos('%', sPostfix) > 0 then
      FStyle := vsPercentage;

    // find units
    if INCLUDE_UNITS then
      _ParseUnits(sPostFix);

    // Find decimal separator, if present
    iDecSeparatorPos := -1;
    for i := 1 to Length(sValue) do
      if (sValue[i] = DecimalSeparator) or (sValue[i] = DEFAULT_DECIMALSEPARATOR) or
        (sValue[i] = ALTERNATE_DECIMALSEPARATOR) then
      begin
        iDecSeparatorPos := i;
        Break;
      end;

    // invalid dec separator value
    if (iDecSeparatorPos <> -1) and (
      (Length(sValue) - iDecSeparatorPos = 0) or
      (Length(sValue) - iDecSeparatorPos > MAX_DECIMALS_LENGTH)
      ) then
      Exit;

    // assign dec separator value
    if iDecSeparatorPos = -1 then
      FDecimals := 0
    else
      FDecimals := Length(sValue) - iDecSeparatorPos;

    // v4.4.0 moved to here
    if FStyle = vsPercentage then
    begin
      if FDecimals + PERC_DECIMALS_LENGTH <= MAX_DECIMALS_LENGTH then
        FDecimals := FDecimals + PERC_DECIMALS_LENGTH
      else
      begin
        FStyle := vsNormal;
        Exit;
      end;
    end;

    // remove decimal separator
    Delete(sValue, iDecSeparatorPos, 1);

    if (FStyle = vsFraction) and INCLUDE_FRACTIONS then
    begin
      bValidFraction := iDecSeparatorPos < 0;

      iFracSepPos := Pos(FRACTION_SEPARATOR, sValue);

      if (iFracSepPos = 0) then
        bValidFraction := False;

      // remove spaces around fraction separator
      while Length(sValue) >= iFracSepPos + 1 do
        if sValue[iFracSepPos + 1] = ' ' then
          System.Delete(sValue, iFracSepPos + 1, 1)
        else
          Break;

      while iFracSepPos > 1 do
      begin
        if sValue[iFracSepPos - 1] = ' ' then
          System.Delete(sValue, iFracSepPos - 1, 1)
        else
          Break;

        // frac separator position was changed
        iFracSepPos := Pos(FRACTION_SEPARATOR, sValue);
      end;

      // find the space separating value and fraction: 1<space>1|2
      iSpacePos := Pos(' ', sValue);

      // remove double spaces
      if bValidFraction and (iSpacePos > 0) then
      begin
        Assert(iSpacePos + 1 < Length(sValue));

        while sValue[iSpacePos + 1] = ' ' do
          Delete(sValue, iSpacePos + 1, 1);
      end;

      // separator position could be changed, so find again
      iFracSepPos := Pos(FRACTION_SEPARATOR, sValue);

      if (iFracSepPos = 0) then
        bValidFraction := False;

      // problemvalue
      iVal := 0;

      if iSpacePos > 0 then
      begin
        Val(Copy(sValue, 1, iSpacePos - 1), iVal, iCode);

        if iCode <> 0 then
          bValidFraction := False;
      end;

      // set iNum
      Val(Copy(sValue, iSpacePos + 1, (iFracSepPos - 1) - (iSpacePos)), iNum, iCode);

      if iCode <> 0 then
        bValidFraction := False;

      // set iDen
      Val(Copy(sValue, iFracSepPos + 1, MAXINT), iDen, iCode);

      if iCode <> 0 then
        bValidFraction := False;

      if bValidFraction then
        bValidFraction := iNum >= 0;
      if bValidFraction then
        bValidFraction := iDen > 1;

      if bValidFraction then
      begin
        // must be set to vsFraction later on !!

        // v4.2.0 accept improper fractions, removed code to simplify improper fractions: 3 3/2 no longer converted to 4 1/2
        if PROBLEMVALUE_DEBUGGING then
          Assert(INCLUDE_IMPROPER_FRACTIONS);

        FValue := iVal;
        FFractionNumerator := iNum;
        FFractionDenominator := iDen;
      end
      else
      begin
        // fraction invalid, refuse
        FFractionNumerator := 0;
        FFractionDenominator := 1;
        FStyle := vsNormal;
        Exit;
      end;
    end
    else
    begin
      // no fractions, so
      bValidFraction := False;
    end;

    // normal value
    if not bValidFraction then
    begin
      Val(sValue, iProblemValue, iCode);

      // something went wrong
      if iCode <> 0 then
        Exit;

      // v3.0.4 value too large
      if iProblemValue > MAX_PROBLEMVALUE_VALUE then
        Exit;

      FValue := iProblemValue;
    end;

    // compensate for unit size
    if FStyle = vsUnit then
    begin
      if FDecimals - FUnitSize > MAX_DECIMALS_LENGTH then
        Exit;

      i := FDecimals - FUnitSize;
      while i < 0 do
      begin
        FValue := FValue * 10;
        Inc(i);
      end;

      FDecimals := i;
    end;

    RemoveTrailingZeros;

    // final check
    if not IsValid then
      Exit;

    Result := True;
  except
    Result := False;
  end;
end;

function TProblemValue.CheckValue(
  const AExpectedStyle: TValueStyle;
  const AExpectedValue: TProblemInteger;
  const AExpectedDecimals: TDecimalDigits;
  const AExpectedFractionNumerator: TProblemInteger;
  const AExpectedFractionDenominator: TFractionInteger;
  const AExpectedUnitSize: TPvUnitRange;
  const AExpectedUnitStyle: TPvUnitStyle): Boolean;
begin
  Result := FStyle = AExpectedStyle;

  if Result then
    Result := FValue = AExpectedValue;

  if Result then
    Result := FDecimals = AExpectedDecimals;

  if Result then
    Result := FFractionNumerator = AExpectedFractionNumerator;

  if Result then
    Result := FFractionDenominator = AExpectedFractionDenominator;

  if INCLUDE_UNITS then
  begin
    if Result then
      Result := FUnitSize = AExpectedUnitSize;

    if Result then
      Result := FUnitStyle = AExpectedUnitStyle;
  end;
end;

function TProblemValue.TestParseFromString(
  const AProblemValue: string;
  const AExpectedStyle: TValueStyle;
  const AExpectedValue: TProblemInteger;
  const AExpectedDecimals: TDecimalDigits;
  const AExpectedFractionNumerator: TProblemInteger;
  const AExpectedFractionDenominator: TFractionInteger;
  const AExpectedUnitSize: TPvUnitRange;
  const AExpectedUnitStyle: TPvUnitStyle): Boolean;
begin
  Clear;

  Result := ParseFromString(AProblemValue);

  if Result then
    Result := CheckValue(AExpectedStyle, AExpectedValue, AExpectedDecimals,
      AExpectedFractionNumerator, AExpectedFractionDenominator, AExpectedUnitSize, AExpectedUnitStyle);
end;

function TProblemValue.ValuesAreEqualBitwise(const pvOther: TProblemValue): Boolean;
var
  pvSelf, pvCopyOther: TProblemValue;
begin
  Assert(Assigned(pvOther));

  Result := True;
  if Self.eStyle <> pvOther.eStyle then
  begin
    Result := False;
    // different, no need to do more checks
    Exit;
  end;

  case FStyle of
    vsNormal, vsPercentage, vsMoney, vsUnit:
      begin
        if Self.HasTrailingZeros or pvOther.HasTrailingZeros then
        begin
          pvSelf := TProblemValue.Create;
          pvCopyOther := TProblemValue.Create;
          try
            // copying allows modify
            pvSelf.CopyValues(Self);
            pvCopyOther.CopyValues(pvOther);

            pvSelf.RemoveTrailingZeros;
            pvCopyOther.RemoveTrailingZeros;

            // do NOT call SimplifyFraction : fractions need to be compared unchanged,
            //  so 2/6 will be <> 1/3

            if pvSelf.iValue <> pvCopyOther.iValue then
              Result := False;
            if pvSelf.iDecimals <> pvCopyOther.iDecimals then
              Result := False;
          finally
            FreeAndNil(pvSelf);
            FreeAndNil(pvCopyOther);
          end;
        end
        else
        begin
          if Self.iValue <> pvOther.iValue then
            Result := False;
          if Self.iDecimals <> pvOther.iDecimals then
            Result := False;
        end;

        if INCLUDE_UNITS then
          if Self.eStyle = vsUnit then
          begin
            if Self.eUnitStyle <> pvOther.eUnitStyle then
              Result := False;
            if Self.iUnitSize <> pvOther.iUnitSize then
              Result := False;
          end;
      end;

    vsFraction:
      if INCLUDE_FRACTIONS then
      begin
        if Self.iValue <> pvOther.iValue then
          Result := False;
        if Self.iNumerator <> pvOther.iNumerator then
          Result := False;
        if Self.iDenominator <> pvOther.iDenominator then
          Result := False;
      end;

  else
    Assert(False);
  end;
end;

// v3.0.4
function TProblemValue.ValuesAreEqualAsAnswer(
  const pvOther: TProblemValue; const RequireSimplifiedFractions: Boolean): Boolean;
var
  pvTempProblemA, pvTempProblemB: TProblemValue;
  bCorrectAnswerIsSmallest, bFractionsAreUnsimplified: Boolean;
  i: Integer;
begin
  Result := ValuesAreEqualBitwise(pvOther);

  // check if one the values is unsimplified
  bFractionsAreUnsimplified := False;
  if pvOther.eStyle = vsFraction then
    bFractionsAreUnsimplified := pvOther.CanSimplifyFraction;
  if not bFractionsAreUnsimplified then
    if Self.eStyle = vsFraction then
      bFractionsAreUnsimplified := Self.CanSimplifyFraction;

  // fractions need to be unsimplified -> return False
  if RequireSimplifiedFractions and bFractionsAreUnsimplified then
  begin
    Result := False;

    // don't check for decimals<->fractions anymore
    Exit;
  end;

  if not Result then
  begin
    pvTempProblemA := TProblemValue.Create;
    pvTempProblemB := TProblemValue.Create;
    try
      // TODO -cRefactoring: Variable naming: Should these variables be called TempSelf and TempOther for consistency?
      pvTempProblemA.CopyValues(Self);
      pvTempProblemB.CopyValues(pvOther);

      // trim trailing zeros
      pvTempProblemA.RemoveTrailingZeros;
      pvTempProblemB.RemoveTrailingZeros;

      // simplify fractions, so 1/3 will be = 2/6
      pvTempProblemA.SimplifyFraction;
      pvTempProblemB.SimplifyFraction;

      Result := pvTempProblemA.ValuesAreEqualBitwise(pvTempProblemB);
      if Result then
        Exit;

      // convert decimals <-> fraction if needed
      if ((pvTempProblemA.eStyle = vsNormal) and (pvTempProblemA.iDecimals > 0))
        and (pvTempProblemB.eStyle = vsFraction) then
        // try to
        if not pvTempProblemA.ConvertDecimalToFraction then
          // try to
          pvTempProblemB.ConvertFractionToDecimal;

      if ((pvTempProblemB.eStyle = vsNormal) and (pvTempProblemB.iDecimals > 0))
        and (pvTempProblemA.eStyle = vsFraction) then
        // try to
        if not pvTempProblemB.ConvertDecimalToFraction then
          // try to
          pvTempProblemA.ConvertFractionToDecimal;

      // make answer decimals equal to correct answer decimals
      if pvTempProblemA.iDecimals <> pvTempProblemB.iDecimals then
      begin
        if pvTempProblemA.iDecimals < pvTempProblemB.iDecimals then
          bCorrectAnswerIsSmallest := True
        else
          bCorrectAnswerIsSmallest := False;

        // make decimals to the HIGHEST decimals
        if bCorrectAnswerIsSmallest then
        begin
          // increase decimals correct answer
          for i := 1 to pvTempProblemB.iDecimals - pvTempProblemA.iDecimals do
          begin
            // only if value & decimals remain ok
            if (pvTempProblemA.iValue * 10 <= MAX_PROBLEMVALUE_VALUE) and
              (pvTempProblemA.iDecimals < MAX_DECIMALS_LENGTH) then
            begin
              pvTempProblemA.iValue := pvTempProblemA.iValue * 10;
              pvTempProblemA.iDecimals := pvTempProblemA.iDecimals + 1;
            end;
          end;
        end
        else
        begin
          // increase decimals given answer
          for i := 1 to pvTempProblemA.iDecimals - pvTempProblemB.iDecimals do
          begin
            // only if value & decimals remain ok
            if (pvTempProblemB.iValue * 10 <= MAX_PROBLEMVALUE_VALUE) and
              (pvTempProblemB.iDecimals < MAX_DECIMALS_LENGTH) then
            begin
              pvTempProblemB.iValue := pvTempProblemB.iValue * 10;
              pvTempProblemB.iDecimals := pvTempProblemB.iDecimals + 1;
            end;
          end;
        end;
      end;

      if INCLUDE_UNITS then
        if (pvTempProblemA.eStyle = vsUnit) then
        begin
          pvTempProblemA.iUnitSize := pvTempProblemB.iUnitSize;
          if pvTempProblemA.eStyle = vsUnit then
            Assert(pvTempProblemA.UnitIsValid);
          if pvTempProblemB.eStyle = vsUnit then
            Assert(pvTempProblemB.UnitIsValid);
        end;

      // invalid results, this shouldn't happen...
      Assert(pvTempProblemA.iValue <= MAX_PROBLEMVALUE_VALUE, 'Value too high');
      Assert(pvTempProblemB.iValue <= MAX_PROBLEMVALUE_VALUE, 'Value too high');

      Result := pvTempProblemA.ValuesAreEqualBitwise(pvTempProblemB);
    finally
      pvTempProblemA.Free;
      pvTempProblemB.Free;
    end;
  end;
end;

// this function creates a virtual value from ProblemValue to count leading zeros
// e.g.: 0,1 + 0,1 is like 10 + 10 in an educational setting
// the leading zero counts as a digit in a problemvalue/difficulty setting
function TProblemValue.GetValueAsIntegerConvention: TProblemInteger;
var
  UnitDecimals: TDecimalDigits;
  DecimalIndex: TDecimalDigits;
begin
  Result := FValue;

  if not IsValid then
    Exit;

  // v4.4.0: values beginning with 0, example: 0.2 now return 2 instead of 20

  case FStyle of
    vsNormal, vsMoney, vsPercentage:
      begin
        // 50%=0.5 1dec => return 50
        // 50%=0.50 2dec => return 50
        // 5%=0.05 2dec => return 5
        // 0.5%=0.005 3dec => return 5

        // 100%=1 => return 100
        if (FStyle = vsPercentage) and (FDecimals = 0) then
          Result := Result * 100;

        // all 3 styles
        for DecimalIndex := 1 to High(TDecimalDigits) do
          if (FDecimals >= DecimalIndex) then
            if (Result > Power10(DecimalIndex)) then
              if Result div Power10(DecimalIndex) = 0 then
                Result := Result * 10;
      end;

    vsFraction:
      begin
        Assert(FDecimals = 0);

        // v4.4.0: simplified, value 20 is now an absolute minimum

        if FValue > 0 then
        begin
          if Int64(FValue) * Int64(FFractionDenominator) <= Int64(MAX_PROBLEMVALUE_VALUE) then
            Result := Int64(FValue) * Int64(FFractionDenominator)
          else
            // avoid overflow
            Result := MAX_PROBLEMVALUE_VALUE;
        end
        else
          Result := Max(FFractionDenominator, FFractionNumerator);

        Result := Max(Result, FValue);
        // v4.4.0: enforce 20 as a minimum
        Result := Max(Result, MIN_FRACTIONVALUE_INTCONVENTION);
        // unsimplified fractions: 5 1000|2 -> take numerator
        Result := Max(Result, FFractionNumerator);
      end;

    vsUnit:
      begin
        UnitDecimals := iDisplayUnitDecimals;
        Result := iDisplayUnitValue;

        if UnitDecimals >= 1 then
          if Result div 10 = 0 then
            Result := Result * 10;
        if UnitDecimals >= 2 then
          if Result div 100 = 0 then
            Result := Result * 10;
        if UnitDecimals >= 3 then
          if Result div 1000 = 0 then
            Result := Result * 10;
        if UnitDecimals >= 4 then
          if Result div 10000 = 0 then
            Result := Result * 10;
        if UnitDecimals >= 5 then
          if Result div 100000 = 0 then
            Result := Result * 10;
        if UnitDecimals >= 6 then
          if Result div 1000000 = 0 then
            Result := Result * 10;
      end;
  else
    Assert(False);
  end;

  if Result > MAX_PROBLEMVALUE_VALUE then
    Result := MAX_PROBLEMVALUE_VALUE
  else
    Result := Result;
end;

function TProblemValue.CalculateUnitDisplayValues(var DisplayValue: TProblemInteger;
  var DisplayDecimals: TDecimalDigits): Boolean;
var
  iUnitDecimals: Integer;
  iResultValue, iResultDecimals: Integer;
begin
  Result := False;

  Assert(FStyle = vsUnit);
  try
    Assert(FUnitStyle <> usNone);
  except
    // Halt in IDE
  end;

  if FUnitStyle = usNone then
  begin
    // should not happen
    DisplayValue := FValue;
    DisplayDecimals := FDecimals;

    Exit;
  end;

  iResultValue := FValue;

  iUnitDecimals := FDecimals + FUnitSize;
  while iUnitDecimals < 0 do
  begin
    if iResultValue * 10 <= MAX_PROBLEMVALUE_VALUE then
      iResultValue := iResultValue * 10
    else
    begin
      // this shouldn't happen, invalid
      if PROBLEMVALUE_DEBUGGING then
      try
        Assert(False);
      except
      end;

      Result := False;
      Exit;
    end;

    Inc(iUnitDecimals);
  end;

  if FDecimals + FUnitSize < 0 then
    iResultDecimals := 0
  else
    iResultDecimals := FDecimals + FUnitSize;

  // remove trailing display decimal zeros
  while (iResultValue > 0) and (iResultValue mod 10 = 0) and (iResultDecimals > 0) do
  begin
    iResultValue := iResultValue div 10;
    Dec(iResultDecimals);
  end;

  Assert(iResultDecimals >= 0);
  Result := (iResultDecimals <= High(TDecimalDigits)) and (iResultValue <= High(TProblemInteger));

  if Result then
  begin
    DisplayDecimals := iResultDecimals;
    DisplayValue := iResultValue;
  end
  else
  begin
    DisplayDecimals := 0;
    DisplayValue := 1;
  end;
end;

function TProblemValue.GetDisplayUnitValue: TProblemInteger;
var
  DummyDecimals: TDecimalDigits;
begin
  DummyDecimals := 0; // avoid warning
  CalculateUnitDisplayValues({var}Result, {var} DummyDecimals);
end;

function TProblemValue.GetDisplayUnitDecimals: TDecimalDigits;
var
  DummyValue: TProblemInteger;
begin
  DummyValue := 0; // avoid warning
  CalculateUnitDisplayValues({var}DummyValue, {var} Result);
end;

function TProblemValue.GetUnitText: string;
begin
  Assert(FStyle = vsUnit);

  case FUnitStyle of
    usLength: Result := UNIT_DISTANCE_TEXT[FUnitSize];
    usWeight: Result := UNIT_WEIGHT_TEXT[FUnitSize];
    usVolume: Result := UNIT_VOLUME_TEXT[FUnitSize];
  else
    Assert(False);
  end;
end;

function TProblemValue.GetAsDebugText: string;
var
  rOptions: TProblemTextOptions;
  UnitDecimals: string;
begin
  rOptions := [toDisplaySymbol];

  if INCLUDE_UNITS then
    UnitDecimals := IntToStr(iDisplayUnitDecimals)
  else
    UnitDecimals := '<not supported>';

  Result := Format('%s  .eStyle=%d .iValue=%d .iDecimals=%d .iDisplayUnitDecimals=%s'
    + ' .iNumerator=%d .iDenominator=%d',
    [GetProblemValueText(rOptions), Ord(eStyle), iValue, iDecimals,
    UnitDecimals, iNumerator, iDenominator]);
end;

function TProblemValue.ValueLessThanOrEqualToInteger(const AProblemValue: Integer): Boolean;
begin
  // v3.0.5 v4.0.0 less than -> less than or equal to
  Result := iValueAsIntegerConvention <= AProblemValue;
end;

function TProblemValue.ValueGreaterThanInteger(const AProblemValue: Integer): Boolean;
begin
  Result := iValueAsIntegerConvention > AProblemValue;
end;

// v4.4.0
function TProblemValue.GetTruncatedValue: TProblemInteger;
begin
  Result := FValue;

  if (FStyle in [vsNormal, vsMoney]) then
    if FDecimals > 0 then
    begin
      Result := FValue div Power10(FDecimals);
      Exit;
    end;

  if FStyle = vsPercentage then
    if FDecimals > PERC_DECIMALS_LENGTH then
    begin
      Result := FValue div Power10(FDecimals - PERC_DECIMALS_LENGTH);
      Exit;
    end;

end;

function TProblemValue.ConvertDecimalToFraction: Boolean;
var
  iValueDecimalOnly, iValueWithoutDec: Integer;
begin
  Assert_NotReadOnly;

  Assert(IsValid);

  Result := False;

  if FStyle <> vsNormal then
    Exit;

  if FDecimals = 0 then
    Exit;

  // sorry...
  if Power10(FDecimals) > MAX_FRACTION_VALUE then
    Exit;

  iValueWithoutDec := FValue div Power10(FDecimals);
  iValueDecimalOnly := FValue mod Power10(FDecimals);

  FStyle := vsFraction;
  FValue := iValueWithoutDec;
  FFractionNumerator := iValueDecimalOnly;
  FFractionDenominator := Power10(FDecimals);
  FDecimals := 0;

  Assert(IsValid);

  SimplifyFraction;

  Result := True;
end;

function TProblemValue.ConvertFractionToDecimal: Boolean;
var
  iValueDecimalOnly, iNewDecimals: Integer;
begin
  Assert_NotReadOnly;

  Assert(IsValid);

  Result := False;

  if FStyle <> vsFraction then
    Exit;

  Assert(FFractionDenominator <> 0);

  // catch fractions like 1|3 which cannot be converted to a decimal value
  if Frac((FFractionNumerator * MAX_FRACTION_VALUE / FFractionDenominator) + 0.000001) > 0.0001 then
    Exit;

  // catch program changes
  Assert(MAX_FRACTION_VALUE < Power10(4));
  // avoid overflow
  Assert(FFractionNumerator <= MAX_FRACTION_VALUE);

  iValueDecimalOnly := (FFractionNumerator * Power10(MAX_DECIMALS_LENGTH)) div FFractionDenominator;
  iNewDecimals := MAX_DECIMALS_LENGTH;

  Assert(iValueDecimalOnly <> 0);
  while iValueDecimalOnly mod 10 = 0 do
  begin
    iValueDecimalOnly := iValueDecimalOnly div 10;
    Dec(iNewDecimals);
  end;

  if (FValue * Power10(iNewDecimals)) + iValueDecimalOnly < MAX_PROBLEMVALUE_VALUE then
  begin
    FStyle := vsNormal;
    FValue := (FValue * Power10(iNewDecimals)) + iValueDecimalOnly;
    FDecimals := iNewDecimals;
    FFractionNumerator := 0;
    FFractionDenominator := 1;

    Result := True;
  end;

  Assert(IsValid);
end;

procedure TProblemValue.ConvertUnitToDecimalValue;
var
  AOldValue, AOldDecimals: Integer;
begin
  Assert_NotReadOnly;

  if FStyle <> vsUnit then
    Exit;

  AOldValue := FValue;
  AOldDecimals := FDecimals;

  eStyle := vsNormal;
  iUnitSize := 0;
  eUnitStyle := usNone;

  Assert(FValue = AOldValue);
  Assert(FDecimals = AOldDecimals);
end;

// 10mm -> 10cm
function TProblemValue.IncUnitSizeButKeepValueDecimals: Boolean;
var
  i, iOldUnitSize, iNewUnitSize: TPvUnitRange;
  AValue, ADecimals: Integer;
begin
  Result := False;

  if FStyle <> vsUnit then
    Exit;

  if FUnitSize = High(TPvUnitRange) then
    Exit;

  AValue := FValue;
  ADecimals := FDecimals;
  iOldUnitSize := FUnitSize;
  try
    iNewUnitSize := FUnitSize;
    for i := iOldUnitSize + 1 to High(TPvUnitRange) do
    begin
      case FUnitStyle of
        usLength:
          if VALID_DISTANCE_UNITS[i] then
          begin
            iNewUnitSize := i;
            Break;
          end;
        usWeight:
          if VALID_WEIGHT_UNITS[i] then
          begin
            iNewUnitSize := i;
            Break;
          end;
        usVolume:
          if VALID_VOLUME_UNITS[i] then
          begin
            iNewUnitSize := i;
            Break;
          end;
      else
        Assert(False);
      end;
    end;

    // no change, fail
    if iNewUnitSize = FUnitSize then
      Exit;

    while FUnitSize <> iNewUnitSize do
    begin
      Inc(FUnitSize);
      if FDecimals > 0 then
        Dec(FDecimals)
      else
        if FValue * 10 <= MAX_PROBLEMVALUE_VALUE then
          FValue := FValue * 10
        else
          // fail
          Exit;
    end;

    Assert(UnitStyleSizeValid(FUnitStyle, FUnitSize));

    Result := True;
  finally
    if not Result then
    begin
      FUnitSize := iOldUnitSize;
      FDecimals := ADecimals;
      FValue := AValue;
    end;
  end;
end;

// 10cm -> 10mm
function TProblemValue.DecUnitSizeButKeepValueDecimals: Boolean;
var
  i, iOldUnitSize, iNewUnitSize: TPvUnitRange;
  ADecimals: Integer;
begin
  Result := False;

  if FStyle <> vsUnit then
    Exit;

  if FUnitSize = Low(TPvUnitRange) then
    Exit;

  ADecimals := FDecimals;
  iOldUnitSize := FUnitSize;
  try
    iNewUnitSize := FUnitSize;
    for i := iOldUnitSize - 1 downto Low(TPvUnitRange) do
    begin
      case FUnitStyle of
        usLength:
          if VALID_DISTANCE_UNITS[i] then
          begin
            iNewUnitSize := i;
            Break;
          end;
        usWeight:
          if VALID_WEIGHT_UNITS[i] then
          begin
            iNewUnitSize := i;
            Break;
          end;
        usVolume:
          if VALID_VOLUME_UNITS[i] then
          begin
            iNewUnitSize := i;
            Break;
          end;
      else
        Assert(False);
      end;
    end;

    // no change, fail
    if iNewUnitSize = FUnitSize then
      Exit;

    while FUnitSize <> iNewUnitSize do
    begin
      Dec(FUnitSize);
      if FDecimals < MAX_DECIMALS_LENGTH then
        Inc(FDecimals)
      else
        // fail
        Exit;
    end;

    Assert(UnitStyleSizeValid(FUnitStyle, FUnitSize));

    Result := True;
  finally
    if not Result then
    begin
      FUnitSize := iOldUnitSize;
      FDecimals := ADecimals;

      // FValue was not changed
    end;
  end;
end;

// False=no change
function TProblemValue.DecUnitSizeToDecimalsDisplayValue(const MaxUnitDecimals: TDecimalDigits;
  const LengthEnabled, WeightEnabled, VolumeEnabled: TPvUnitRangeArray): Boolean;
var
  OldUnitSize, NewUnitSize: TPvUnitRange;
  EnabledUnitSizes: TPvUnitRangeArray;
begin
  Assert(UnitIsValid);

  OldUnitSize := FUnitSize;

  EnabledUnitSizes := LengthEnabled; // avoid warning
  case FUnitStyle of
    usLength: EnabledUnitSizes := LengthEnabled;
    usWeight: EnabledUnitSizes := WeightEnabled;
    usVolume: EnabledUnitSizes := VolumeEnabled;
  else
    Assert(False);
  end;

  // remove decimals, 1,02km -> 1020m or 1,02km -> 10,2hm, depending on MaxUnitDecimals
  if iDisplayUnitDecimals > MaxUnitDecimals then
  begin
    if FUnitSize > Low(TPvUnitRange) then
      NewUnitSize := FUnitSize - 1
    else
      NewUnitSize := Low(TPvUnitRange); // do nothing

    FUnitSize := NewUnitSize;

    while NewUnitSize >= Low(TPvUnitRange) do
    begin
      FUnitSize := NewUnitSize;

      if (iDisplayUnitDecimals <= MaxUnitDecimals)
        and UnitIsValid and (EnabledUnitSizes[FUnitSize]) then
        Break;

      if NewUnitSize > Low(TPvUnitRange) then
        Dec(NewUnitSize)
      else
        Break; // just to be sure
    end;

    // valid but not enabled -> take the lowest enabled unitsize
    if UnitIsValid and (not EnabledUnitSizes[FUnitSize]) then
      for NewUnitSize := Low(TPvUnitRange) to High(TPvUnitRange) do
        if EnabledUnitSizes[NewUnitSize] then
        begin
          FUnitSize := NewUnitSize;
          Break;
        end;
  end;

  Result := UnitIsValid
    and (FUnitSize <> OldUnitSize)
    and EnabledUnitSizes[FUnitSize];

  if not Result then
    FUnitSize := OldUnitSize;
end;

// False=no change
// 12,01m -> 1201cm  (or kg -> g, l -> ml, etc.)
// 12000m -> 12km
function TProblemValue.OptimizeUnitSizeToNonDecimalDisplayValue(
  const LengthEnabled, WeightEnabled, VolumeEnabled: TPvUnitRangeArray): Boolean;
var
  OldUnitSize, NewUnitSize: TPvUnitRange;
  EnabledUnitSizes: TPvUnitRangeArray;
begin
  Assert(UnitIsValid);

  OldUnitSize := FUnitSize;

  // remove all decimals, 1,02km -> 1020m
  DecUnitSizeToDecimalsDisplayValue(0, LengthEnabled, WeightEnabled, VolumeEnabled);

  EnabledUnitSizes := LengthEnabled; // avoid warning
  case FUnitStyle of
    usLength: EnabledUnitSizes := LengthEnabled;
    usWeight: EnabledUnitSizes := WeightEnabled;
    usVolume: EnabledUnitSizes := VolumeEnabled;
  else
    Assert(False);
  end;

  // 1000m -> 1km
  if iDisplayUnitValue mod 10 = 0 then
  begin
    if FUnitSize < Low(TPvUnitRange) then
      NewUnitSize := FUnitSize + 1
    else
      NewUnitSize := High(TPvUnitRange); // do nothing

    FUnitSize := NewUnitSize;

    while NewUnitSize >= Low(TPvUnitRange) do
    begin
      FUnitSize := NewUnitSize;

      if (iDisplayUnitValue mod 10 > 0) and UnitIsValid and (EnabledUnitSizes[FUnitSize]) then
        Break;

      if NewUnitSize < High(TPvUnitRange) then
        Inc(NewUnitSize)
      else
        Break; // just to be sure
    end;

    // valid but not enabled -> take the lowest enabled unitsize
    if UnitIsValid and (not EnabledUnitSizes[FUnitSize]) then
      for NewUnitSize := High(TPvUnitRange) downto Low(TPvUnitRange) do
        if EnabledUnitSizes[NewUnitSize] then
        begin
          FUnitSize := NewUnitSize;
          Break;
        end;
  end;

  Result := UnitIsValid
    and (FUnitSize <> OldUnitSize)
    and EnabledUnitSizes[FUnitSize];

  if not Result then
    FUnitSize := OldUnitSize;
end;

class function TProblemValue.EqualizeDenominators(const pv1, pv2: TProblemValue): Boolean;
var
  i, ADenominator: Integer;
  iNumA, iNumB, iDenA, iDenB: Integer;
  ho1, ho2: TProblemValue;
begin
  Assert(INCLUDE_FRACTIONS_REMEDIAL);

  Assert(Assigned(pv1));
  Assert(Assigned(pv2));

  Result := False;

  if (pv1.eStyle <> vsFraction) or (pv2.eStyle <> vsFraction) then
    Exit;

  if pv1.iDenominator <> pv2.iDenominator then
  begin
    ho1 := TProblemValue.Create;
    ho2 := TProblemValue.Create;
    try
      ho1.CopyValues(pv1);
      ho2.CopyValues(pv2);

      ADenominator := ho2.iDenominator;

      iDenB := ho1.iDenominator * ho2.iDenominator;
      iNumB := ho1.iDenominator * ho2.iNumerator;
      iDenA := ADenominator * ho1.iDenominator;
      iNumA := ADenominator * ho1.iNumerator;

      Assert(iDenA = iDenB);

      // simplify while keeping denominators the same
      for i := 2 to High(ho1.iDenominator) do
        if (iDenA mod i = 0) and (iNumA mod i = 0) then
          if (iDenB mod i = 0) and (iNumB mod i = 0) then
          begin
            iDenA := iDenA div i;
            iNumA := iNumA div i;
            iDenB := iDenB div i;
            iNumB := iNumB div i;
          end;

      Assert(iDenA = iDenB);

      // values too large
      if iDenA > High(TFractionInteger) then
        Exit;
      if iNumA > High(TFractionInteger) then
        Exit;
      if iDenB > High(TFractionInteger) then
        Exit;
      if iNumB > High(TFractionInteger) then
        Exit;

      ho1.iDenominator := iDenA;
      ho1.iNumerator := iNumA;
      ho2.iDenominator := iDenB;
      ho2.iNumerator := iNumB;

      pv1.CopyValues(ho1);
      pv2.CopyValues(ho2);

      Result := True;
    finally
      FreeAndNil(ho1);
      FreeAndNil(ho2);
    end;
  end;
end;

class function TProblemValue.CalculateDenominatorValueSegment(
  const ADenominator: TFractionInteger): TDenominatorValueSegment;
begin
  Assert(ADenominator > 1);

  Result := High(TDenominatorValueSegment);

  if ADenominator in DENONIMATOR_VALUE_SEGMENT_10 then
    Result := 10;
  if ADenominator in DENONIMATOR_VALUE_SEGMENT_9 then
    Result := 9;
  if ADenominator in DENONIMATOR_VALUE_SEGMENT_8 then
    Result := 8;
  if ADenominator in DENONIMATOR_VALUE_SEGMENT_7 then
    Result := 7;
  if ADenominator in DENONIMATOR_VALUE_SEGMENT_6 then
    Result := 6;
  if ADenominator in DENONIMATOR_VALUE_SEGMENT_5 then
    Result := 5;
  if ADenominator in DENONIMATOR_VALUE_SEGMENT_4 then
    Result := 4;
  if ADenominator in DENONIMATOR_VALUE_SEGMENT_3 then
    Result := 3;
  if ADenominator in DENONIMATOR_VALUE_SEGMENT_2 then
    Result := 2;
  if ADenominator in DENONIMATOR_VALUE_SEGMENT_1 then
    Result := 1;
end;

function TProblemValue.GetDenominatorValueSegment: TDenominatorValueSegment;
begin
  Result := 0;

  if FStyle = vsFraction then
    Result := CalculateDenominatorValueSegment({ADenominator=}FFractionDenominator);
end;

function TProblemValue.IsValid: Boolean;
var
  CheckValue: Int64;
begin
  Result := True;

  case FStyle of
    vsNormal, vsUnit:
      begin
        Assert(FFractionNumerator = 0, 'TProblemValue.FStyle needs to be set to vsFraction');

        if FStyle = vsUnit then
          if Result then
            Result := UnitIsValid;
      end;

    // v4.4.0
    vsPercentage:
      begin
        Assert(FFractionNumerator = 0, 'TProblemValue.FStyle needs to be set to vsFraction');

        if FDecimals < PERC_DECIMALS_LENGTH then
        begin
          CheckValue := Int64(FValue) * Int64(Power10(PERC_DECIMALS_LENGTH - FDecimals));
          if CheckValue > MAX_PROBLEMVALUE_VALUE then
            Result := False;
        end;
      end;

    // v4.4.0
    vsMoney:
      begin
        Assert(FFractionNumerator = 0, 'TProblemValue.FStyle needs to be set to vsFraction');

        if FDecimals < CurrencyDecimals then
        begin
          CheckValue := Int64(FValue) * Int64(Power10(CurrencyDecimals - FDecimals));
          if CheckValue > MAX_PROBLEMVALUE_VALUE then
            Result := False;
        end;
      end;

    vsFraction:
      begin
        if Result then
          Result := FractionIsValid;
      end;
  else
    Assert(False);
  end;
end;

function TProblemValue.IsEmpty: Boolean;
begin
  Result := (FValue = 0) and (FDecimals = 0) and (FStyle = vsNormal);
end;

function TProblemValue.FractionIsValid: Boolean;
begin
  Result := False;

  if FStyle <> vsFraction then
    Exit;

  if not NumeratorIsValid then
    Exit;

  if not DenominatorIsValid then
    Exit;

  if FDecimals > 0 then
    Exit;

  Result := ((FValue > 0) or (FFractionNumerator > 0))
    and (FValue <= MAX_PROBLEMVALUE_VALUE);
end;

function TProblemValue.NumeratorIsValid: Boolean;
begin
  Result := False;

  if FStyle <> vsFraction then
    Exit;

  if not INCLUDE_IMPROPER_FRACTIONS then
    if FFractionDenominator <= FFractionNumerator then
      Exit;

  Result := FFractionNumerator > 0;
end;

function TProblemValue.DenominatorIsValid: Boolean;
begin
  Result := False;

  if FStyle <> vsFraction then
    Exit;

  if not INCLUDE_IMPROPER_FRACTIONS then
    if FFractionDenominator <= FFractionNumerator then
      Exit;

  Result := FFractionDenominator > 1;
end;

function TProblemValue.UnitIsValid: Boolean;
var
  DummyValue: TProblemInteger;
  DummyDecimals: TDecimalDigits;
begin
  Result := False;

  if FStyle <> vsUnit then
    Exit;

  Assert(FStyle = vsUnit);

  case FUnitStyle of
    usLength: Result := VALID_DISTANCE_UNITS[FUnitSize];
    usWeight: Result := VALID_WEIGHT_UNITS[FUnitSize];
    usVolume: Result := VALID_VOLUME_UNITS[FUnitSize];
  else
    // usNone -> invalid
    Result := False;
  end;

  if Result then
  begin
    DummyValue := 0;
    DummyDecimals := 0;

    Result := CalculateUnitDisplayValues({var}DummyValue, {var} DummyDecimals);
  end;
end;

procedure TProblemValue.RemoveTrailingZeros;
var
  i: Integer;
begin
  // TODO -cRefactoring: Money en percentage values can be partly trimmed (To currencydecimals and 2 decimals respectively)
  // money/percentage style are supposed to have fixed decimals
  if (FStyle = vsMoney) or (FStyle = vsPercentage) then
    Exit;

  for i := 1 to FDecimals do
    if FDecimals >= 1 then
      if FValue mod 10 = 0 then
      begin
        // v4.2.0 trailing zeros found, edit only if not readonly
        Assert_NotReadOnly;

        FValue := FValue div 10;
        Dec(FDecimals);
      end;
end;

// v4.4.0
function TProblemValue.HasTrailingZeros: Boolean;
begin
  Result := (FDecimals > 0) and (FValue mod 10 = 0);
end;

procedure TProblemValue.SimplifyFraction;
var
  i: TFractionInteger;
begin
  Assert_NotReadOnly;

  if FStyle <> vsFraction then
    Exit;

  Assert(FDecimals = 0);

  if FFractionDenominator <> 0 then
    if FFractionDenominator < FFractionNumerator then
    begin
      // unlikely, but...
      Assert(FValue + (FFractionNumerator div FFractionDenominator) <= MAX_PROBLEMVALUE_VALUE);

      FValue := FValue + (FFractionNumerator div FFractionDenominator);
      FFractionNumerator := FFractionNumerator mod FFractionDenominator;
    end;

  if FFractionDenominator <> 0 then
    for i := Low(TFractionInteger) + 2 to High(TFractionInteger) do
    begin
      Assert(i > 1);

      while (FFractionNumerator mod i = 0) and (FFractionDenominator mod i = 0) do
      begin
        FFractionNumerator := FFractionNumerator div i;
        FFractionDenominator := FFractionDenominator div i;
      end;

      if (i > FFractionNumerator) and (i > FFractionDenominator) then
        Break;
    end;

  if FFractionNumerator = FFractionDenominator then
  begin
    Inc(FValue);
    FFractionNumerator := 0;
    FFractionDenominator := 1;
  end;

  if FFractionNumerator = 0 then
  begin
    FStyle := vsNormal;
    FFractionNumerator := 0;
    FFractionDenominator := 1;
  end;
end;

function TProblemValue.CanSimplifyFraction: Boolean;
var
  pvTemp: TProblemValue;
begin
  Result := False;

  if FStyle <> vsFraction then
    Exit;

  pvTemp := TProblemValue.Create;
  try
    pvTemp.CopyValues(Self);

    pvTemp.SimplifyFraction;

    Result := pvTemp.iNumerator <> FFractionNumerator;
  finally
    pvTemp.Free;
  end;
end;

class function TProblemValue.UnitStyleSizeValid(
  const UnitStyle: TPvUnitStyle; const UnitSize: TPvUnitRange): Boolean;
begin
  Result := False;

  case UnitStyle of
    usNone: Result := False;
    usLength: Result := VALID_DISTANCE_UNITS[UnitSize];
    usWeight: Result := VALID_WEIGHT_UNITS[UnitSize];
    usVolume: Result := VALID_VOLUME_UNITS[UnitSize];
  else
    Assert(False);
  end;
end;

class function TProblemValue.GetUnitStyleSizeEnabled(const AUnitStyle: TPvUnitStyle;
  const AUnitSize: TPvUnitRange; const ALengthSizesEnabled,
  AWeightSizesEnabled, AVolumeSizesEnabled: TPvUnitRangeArray): Boolean;
begin
  Result := False;
  Assert(False, 'not implemented');

  // base on TCustomProblemEngineOptions.UnitStyleSizeEnabled
end;

procedure TProblemValue.ConvertUnitToDecimalTextValue;
var
  AValue, ADecimals: Integer;
begin
  if FStyle <> vsUnit then
    Exit;

  AValue := iDisplayUnitValue;
  ADecimals := iDisplayUnitDecimals;

  eStyle := vsNormal;
  iUnitSize := 0;
  eUnitStyle := usNone;

  FValue := AValue;
  FDecimals := ADecimals;
end;

function TProblemValue.ChangeValueForUnitSize(const NewUnitSize: TPvUnitRange): Boolean;
var
  iUnitDelta: Integer;
begin
  Result := False;

  // suggested new unitsize in invalid, so fail
  if not UnitStyleSizeValid(FUnitStyle, NewUnitSize) then
    Exit;

  iUnitDelta := NewUnitSize - FUnitSize;

  try
    while iUnitDelta < 0 do
    begin
      if FUnitSize <> NewUnitSize then
        DecUnitSizeButKeepValueDecimals;

      Inc(iUnitDelta);
    end;

    while iUnitDelta > 0 do
    begin
      if FUnitSize <> NewUnitSize then
        IncUnitSizeButKeepValueDecimals;

      Dec(iUnitDelta);
    end;
  finally
    Result := FUnitSize = NewUnitSize;

    RemoveTrailingZeros;
  end;
end;

procedure TProblemValue.ClearAndAssign(const AValue: TProblemInteger; const ADecimals: TDecimalDigits);
begin
  Clear;

  FStyle := vsNormal;

  FValue := AValue;
  FDecimals := ADecimals;
end;

procedure TProblemValue.ClearAndAssignFraction(const AValue: TProblemInteger;
  const ANumerator: TProblemInteger; ADenominator: TFractionInteger);
begin
  ClearAndAssign(AValue, {ADecimals=} 0);

  FStyle := vsFraction;

  FFractionNumerator := ANumerator;
  FFractionDenominator := ADenominator;
end;

procedure TProblemValue.ClearAndAssignUnit(const AUnitStyle: TPvUnitStyle; const AValue: TProblemInteger;
  const ADecimals: TDecimalDigits; const AUnitSize: TPvUnitRange);
begin
  ClearAndAssign(AValue, ADecimals);

  FStyle := vsUnit;
  FUnitStyle := AUnitStyle;
  FUnitSize := AUnitSize;

  Assert(IsValid);
end;

procedure TProblemValue.GetProblemValueMetrics(
  var iDigitsBeforeDecimal: TAlignDigits;
  var iDigitsAfterDecimal: TAlignDigits;
  var iDigitsFracNum, iDigitsFracDen: TAlignDigits);
var
  iNewLength: Integer;
begin
  iDigitsBeforeDecimal := 1; // even 0 occupies one place
  iDigitsAfterDecimal := 0;
  iDigitsFracNum := 0;
  iDigitsFracDen := 0;
  iNewLength := iDigitsBeforeDecimal;

  case FStyle of
    vsNormal:
      begin
        // normal
        iNewLength := Length(IntToStr(FValue)) - FDecimals;

        if FDecimals > iDigitsAfterDecimal then
          iDigitsAfterDecimal := FDecimals;
      end;

    vsPercentage:
      begin
        // percentages
        iNewLength := Length(IntToStr(FValue)) - (FDecimals - 2);

        if FDecimals - PERC_DECIMALS_LENGTH > iDigitsAfterDecimal then
          iDigitsAfterDecimal := FDecimals - PERC_DECIMALS_LENGTH;
      end;

    vsMoney:
      begin
        iNewLength := Length(IntToStr(FValue)) - FDecimals;

        if FDecimals > iDigitsAfterDecimal then
          iDigitsAfterDecimal := FDecimals;
        if iDigitsAfterDecimal < CurrencyDecimals then
          iDigitsAfterDecimal := CurrencyDecimals;
      end;

    vsFraction:
      begin
        // value part
        iNewLength := Length(IntToStr(FValue)) - FDecimals;

        // fraction part
        iDigitsFracNum := Length(IntToStr(FFractionNumerator));
        iDigitsFracDen := Length(IntToStr(FFractionDenominator));
      end;

    vsUnit:
      begin
        iNewLength := Length(IntToStr(iDisplayUnitValue)) - iDisplayUnitDecimals;

        if iDisplayUnitDecimals > iDigitsAfterDecimal then
          iDigitsAfterDecimal := iDisplayUnitDecimals;
      end;
  else
    Assert(False);
  end;

  if iNewLength > iDigitsBeforeDecimal then
    iDigitsBeforeDecimal := iNewLength;
end;

// TODO -cRefactoring: declare const for values (make sure all members are initialized)
class procedure TProblemValue.ClearRtfTags(var RtfTags: TProblemValueTextRtfTags);
begin
  RtfTags.sBeforeLeadingsSpacesValue := '';
  RtfTags.sBeforeValue := '';
  RtfTags.sAfterValueBefUnit := '';
  RtfTags.sAfterValue := '';
  RtfTags.sBeforeNumerator := '';
  RtfTags.sAfterNumerator := '';
  RtfTags.sBeforeDenominator := '';
  RtfTags.sAfterDenominator := '';
  RtfTags.sAfterProblemText := '';
end;

class procedure TProblemValue.PostProcessAlignForThousandSeparator(var AAlign: TProblemValueAlign);

  function _GetWidthWithThousandSeparators(const ADigits: Integer): Integer;
  var
    i: Integer;
    FormatString: string;
  begin
    if ADigits = 0 then
    begin
      Result := 0;
      Exit;
    end;

    // get number of digits by calculating length of FormatFloat('######,.', 100000)
    FormatString := '';
    for i := 1 to ADigits do
      FormatString := FormatString + '#';

    FormatString := FormatString + ',.';

    // Standard 1000000 -> 1,000,000, so 7 digits -> 9 digits including thousand separator
    // In countries like India, digit grouping is different:
    // 1000000 -> 10,00,000
    // so this may lead to a different number of digits:
    // Example: 100000 -> 100,000 or 1,00,000
    // TODO -cFeature: Implement Indian separation: 1,00,00,000 based on system digit grouping. FormatFloat always returns 3-digit grouping: 1,000,000,000
    Result := Length(FormatFloat(FormatString, Power10(ADigits - 1)));
  end;

begin
  if not GetShowThousandSeparator then
    // optimization only, calculation in subfunction also results in unchanged AAlign 
    Exit;

  AAlign.iDigitsBeforeDec := _GetWidthWithThousandSeparators(AAlign.iDigitsBeforeDec);
  AAlign.iDigitsFracNum := _GetWidthWithThousandSeparators(AAlign.iDigitsFracNum);
  AAlign.iDigitsFracDen := _GetWidthWithThousandSeparators(AAlign.iDigitsFracDen);
end;

class procedure TProblemValue.PostProcessAlignForThousandSeparator_ObsoleteAlternative(var AAlign: TProblemValueAlign);
var
  ExtraDigits: Integer;
begin
  Assert(False, 'this alternative only works for digit grouping 1,000,000');

  ExtraDigits := 0;
  if AAlign.iDigitsBeforeDec > 3 then
    Inc(ExtraDigits);
  if AAlign.iDigitsBeforeDec > 6 then
    Inc(ExtraDigits);

  AAlign.iDigitsBeforeDec := AAlign.iDigitsBeforeDec + ExtraDigits;

  ExtraDigits := 0;
  if AAlign.iDigitsFracNum > 3 then
    Inc(ExtraDigits);
  if AAlign.iDigitsFracNum > 6 then
    Inc(ExtraDigits);

  AAlign.iDigitsFracNum := AAlign.iDigitsFracNum + ExtraDigits;

  ExtraDigits := 0;
  if AAlign.iDigitsFracDen > 3 then
    Inc(ExtraDigits);
  if AAlign.iDigitsFracDen > 6 then
    Inc(ExtraDigits);

  AAlign.iDigitsFracDen := AAlign.iDigitsFracDen + ExtraDigits;
end;

function TProblemValue.GetProblemValueText(
  const Options: TProblemTextOptions; const IncludeSymbol: boolean = True): string;
var
  sNumberFormat: string;
  AValue, ADecimals: Integer;
begin
  // init
  Result := '';

  try
    if FStyle <> vsUnit then
    begin
      AValue := FValue;
      ADecimals := FDecimals;
    end
    else
    begin
      AValue := iDisplayUnitValue;
      ADecimals := iDisplayUnitDecimals;
    end;

    case FStyle of
      vsNormal, vsPercentage, vsFraction, vsUnit:
        begin
          if (toThousandSeparator) in Options then
            sNumberFormat := '######0,.######'
          else
            sNumberFormat := '######0.######';

          if IncludeSymbol and (FStyle = vsPercentage) then
            sNumberFormat := sNumberFormat + '%';

          if FStyle <> vsPercentage then
          begin
            case ADecimals of
              0: Result := FormatFloat(sNumberFormat, AValue);
              1: Result := FormatFloat(sNumberFormat, AValue / 10);
              2: Result := FormatFloat(sNumberFormat, AValue / 100);
              3: Result := FormatFloat(sNumberFormat, AValue / 1000);
              4: Result := FormatFloat(sNumberFormat, AValue / 10000);
              5: Result := FormatFloat(sNumberFormat, AValue / 100000);
              6: Result := FormatFloat(sNumberFormat, AValue / 1000000);
            else
              Assert(False);
            end
          end
          else
          begin

            // percentages
            case ADecimals of
              0: Result := FormatFloat(sNumberFormat, AValue * 100);
              1: Result := FormatFloat(sNumberFormat, AValue * 10);
              2: Result := FormatFloat(sNumberFormat, AValue);
              3: Result := FormatFloat(sNumberFormat, AValue / 10);
              4: Result := FormatFloat(sNumberFormat, AValue / 100);
              5: Result := FormatFloat(sNumberFormat, AValue / 1000);
              6: Result := FormatFloat(sNumberFormat, AValue / 10000);
            else
              Assert(False);
            end;
          end;

          if IncludeSymbol and (not (toExcludeUnit in Options)) and (FStyle = vsUnit) then
          begin
            case FUnitStyle of
              usNone: ; //
              usLength: Result := Result + ' ' + UNIT_DISTANCE_TEXT[FUnitSize];
              usWeight: Result := Result + ' ' + UNIT_WEIGHT_TEXT[FUnitSize];
              usVolume: Result := Result + ' ' + UNIT_VOLUME_TEXT[FUnitSize];
            else
              Assert(False);
            end;
          end;

          if FStyle = vsFraction then
          begin
            if (toExcludeFraction) in Options then
            begin
              // no fraction string
              if AValue = 0 then
                // empty space
                Result := ' '
              else
                // AValue <> 0 keep original string
                ;
            end
            else
            begin
              if (toThousandSeparator) in Options then
              begin
                // add fraction string
                if AValue <> 0 then
                  Result := Format('%s %s%s%s',
                    [Result, FormatFloat('######0,.#', FFractionNumerator), FRACTION_SEPARATOR,
                    FormatFloat('######0,.#', FFractionDenominator)])
                else
                  Result := Format('%s%s%s',
                    [FormatFloat('######0,.#', FFractionNumerator), FRACTION_SEPARATOR,
                    FormatFloat('######0,.#', FFractionDenominator)]);
              end
              else
              begin
                // add fraction string
                if AValue <> 0 then
                  Result := Format('%s %d%s%d',
                    [Result, FFractionNumerator, FRACTION_SEPARATOR, FFractionDenominator])
                else
                  Result := Format('%d%s%d',
                    [FFractionNumerator, FRACTION_SEPARATOR, FFractionDenominator]);
              end;
            end;
          end;
        end;

      vsMoney:
        begin
          if (toThousandSeparator) in Options then
            sNumberFormat := '######0,.'
          else
            sNumberFormat := '######0.';

          case CurrencyDecimals of
            0: sNumberFormat := sNumberFormat + '######';
            1: sNumberFormat := sNumberFormat + '0#####';
            2: sNumberFormat := sNumberFormat + '00####';
            3: sNumberFormat := sNumberFormat + '000###';
            4: sNumberFormat := sNumberFormat + '0000##';
            5: sNumberFormat := sNumberFormat + '00000#';
            6: sNumberFormat := sNumberFormat + '000000';
          else
            sNumberFormat := sNumberFormat + '000000';
            if PROBLEMVALUE_DEBUGGING then
              raise Exception.Create('Unsupported number of currency decimals: ' +
                IntToStr(CurrencyDecimals) + '. Valid values are 0..6. You can change ' +
                'this setting in the Control panel, Regional Settings.');
          end;

          if IncludeSymbol then
            sNumberFormat := AddCurrencySymbol(sNumberFormat, False);

          case ADecimals of
            0: Result := FormatFloat(sNumberFormat, AValue);
            1: Result := FormatFloat(sNumberFormat, AValue / 10);
            2: Result := FormatFloat(sNumberFormat, AValue / 100);
            3: Result := FormatFloat(sNumberFormat, AValue / 1000);
            4: Result := FormatFloat(sNumberFormat, AValue / 10000);
            5: Result := FormatFloat(sNumberFormat, AValue / 100000);
            6: Result := FormatFloat(sNumberFormat, AValue / 1000000);
          else
            Result := 'invalid';
            raise Exception.Create('Invalid problem value factor.');
          end;
        end;
    else
      Assert(False);
    end;
  except
    if PROBLEMVALUE_DEBUGGING then
      raise
    else
      // v4.4.0 should not happen and this is unit-tested, but try to avoid a crash
      Result := '?error?'
  end;
end;

function TProblemValue.GetAlignedProblemValueText(
  const Options: TProblemTextOptions; const Align: TProblemValueAlign;
  const IncludeSymbol: Boolean): string;
var
  iDigits, iMaxSpacesAfterDec: Integer;
  iNoDecimals: 0..1;
  pvTempProblemValue: TProblemValue;
  iValuePlaced, iDecimalsPlaced: Integer;
  sFraction, sFractionDenPart, sFractionNumPart: string;
  sSymbolBefore, sSymbolBehind: string;
begin
  // then get problemtext without fraction part, unit
  Result := GetProblemValueText(Options + [toExcludeFraction, toExcludeUnit], False);

  pvTempProblemValue := TProblemValue.Create;
  try
    // keep the original value
    pvTempProblemValue.CopyValues(Self);

    iMaxSpacesAfterDec := 0;

    sSymbolBefore := '';
    sSymbolBehind := '';
    if IncludeSymbol then
    begin
      if Align.bAlignMoneyStyle then
      begin
        if FStyle = vsMoney then
        begin
          if (CurrencyFormat = CURRENCYSYMBOL_BEHIND_NOSPACE)
            or (CurrencyFormat = CURRENCYSYMBOL_BEHIND_SPACE) then
          begin
            // behind
            sSymbolBefore := '';
            sSymbolBehind := AddCurrencySymbol('', False);
          end
          else
          begin
            // before
            sSymbolBefore := AddCurrencySymbol('', False);
            sSymbolBehind := '';
          end;
        end
        else
        begin
          if (CurrencyFormat = CURRENCYSYMBOL_BEHIND_NOSPACE)
            or (CurrencyFormat = CURRENCYSYMBOL_BEHIND_SPACE) then
          begin
            // behind
            sSymbolBefore := '';
            sSymbolBehind := AddCurrencySymbol('', True); // spaces only
          end
          else
          begin
            // before
            sSymbolBefore := AddCurrencySymbol('', True); // spaces only
            sSymbolBehind := ''
          end;
        end;
      end;

      if Align.bAlignUnitStyle then
      begin
        if FStyle = vsUnit then
        begin
          if INCLUDE_UNITS then
            sSymbolBehind := sUnitText + Spaces(MAX_LENGTH_UNITTEXT - Length(sUnitText))
          else
            sSymbolBehind := sUnitText + '?unit?';
        end
        else
        begin
          if INCLUDE_UNITS then
            sSymbolBehind := sSymbolBehind + Spaces(MAX_LENGTH_UNITTEXT)
          else
            ; // no unit, no action needed
        end
      end;

      if Align.bAlignPercentageStyle then
      begin
        if FStyle = vsPercentage then
          sSymbolBehind := sSymbolBehind + '%'
        else
          sSymbolBehind := sSymbolBehind + ' ';
      end;

    end;

    // convert to normal for position calculations
    pvTempProblemValue.ConvertUnitToDecimalTextValue;
    pvTempProblemValue.RemoveTrailingZeros;

    iDecimalsPlaced := pvTempProblemValue.iDecimals;
    iValuePlaced := pvTempProblemValue.iValue;
    if pvTempProblemValue.eStyle = vsPercentage then
    begin
      iDecimalsPlaced := pvTempProblemValue.iDecimals - 2;

      iValuePlaced := pvTempProblemValue.iValue;

      while iDecimalsPlaced < 0 do
      begin
        Inc(iDecimalsPlaced);

        iValuePlaced := iValuePlaced * 10;
      end;
    end;

    if pvTempProblemValue.eStyle = vsMoney then
    begin
      while iDecimalsPlaced < CurrencyDecimals do
      begin
        Inc(iDecimalsPlaced);

        iValuePlaced := iValuePlaced * 10;
      end;
    end;

    iDigits := Length(IntToStr(iValuePlaced));
    iDigits := iDigits - iDecimalsPlaced;
    if (toThousandSeparator in Options) and GetShowThousandSeparator then
    begin
      // value 1000 -> 1,000 takes 1 extra digit for thousand separator
      if iDigits > 3 then
        Inc(iDigits);
      // value 1000000 -> 1,000,000 takes another 1 extra digit for thousand separator
      if iDigits > 7 then
        Inc(iDigits);
    end;
    if iDigits <= 0 then
      iDigits := 1;

    if (iDecimalsPlaced = 0) and (Align.iDigitsAfterDec > 0) then
      // this value does not hace decimals, so no decimal separator is placed, but other values do,
      // so +1 to reserve a space for the decimal separator
      iNoDecimals := 1
    else
      iNoDecimals := 0;

    sFraction := '';
    if INCLUDE_FRACTIONS then
    begin
      if FStyle = vsFraction then
      begin
        if toThousandSeparator in Options then
        begin
          sFractionNumPart := FormatFloat('######0,.#', FFractionNumerator);
          sFractionDenPart := FormatFloat('######0,.#', FFractionDenominator);
        end
        else
        begin
          sFractionNumPart := FormatFloat('######0.#', FFractionNumerator);
          sFractionDenPart := FormatFloat('######0.#', FFractionDenominator);
        end;

        sFraction :=
          Spaces(Align.iDigitsFracNum - (Length(sFractionNumPart)))
          + sFractionNumPart
          + FRACTION_SEPARATOR
          + Spaces(Align.iDigitsFracDen - (Length(sFractionDenPart)))
          + sFractionDenPart;

        sFraction := ' ' + sFraction;
      end;
    end
    else
      // not supported
      if FStyle = vsFraction then
        sFraction := '?fraction?';

    if (Align.iDigitsFracDen = 0)
      or (Align.iDigitsAfterDec > Align.iDigitsFracNum + 1 + Align.iDigitsFracDen) then
    begin
      //decimals take the most space
      iMaxSpacesAfterDec := iMaxSpacesAfterDec + Align.iDigitsAfterDec
    end
    else
    begin
      // fractions take the most space
      iMaxSpacesAfterDec := iMaxSpacesAfterDec + Align.iDigitsFracNum + 1 + Align.iDigitsFracDen;

      // no spaces come from decimal dot, so compensate
      if Align.iDigitsAfterDec = 0 then
        Inc(iMaxSpacesAfterDec);
    end;

    Result :=
      sSymbolBefore
      + Spaces(Align.iDigitsBeforeDec - (iDigits))
      + Result
      + sFraction
      + Spaces(iMaxSpacesAfterDec - iDecimalsPlaced + iNoDecimals - Length(sFraction))
      + sSymbolBehind;

  finally
    pvTempProblemValue.Free;
  end;
end;

function TProblemValue.GetAlignedProblemValueTextRTF(
  const Options: TProblemTextOptions; const Align: TProblemValueAlign;
  const RtfTags: TProblemValueTextRtfTags): string;
var
  iDigits: Integer;
  pvTempProblemValue: TProblemValue;
  iValuePlaced, iDecimalsPlaced: Integer;
  sFraction, sFractionFormat: string;
  sSymbolBefore, sSymbolBehind: string;
const
  IncludeSymbol = True;
begin
  // get problemtext without fraction part & without symbols
  Result := GetProblemValueText(Options + [toExcludeFraction, toExcludeUnit], False);

  Assert(not (toIncludeAnswer in Options), 'not tested');

  pvTempProblemValue := TProblemValue.Create;
  try
    // keep the original value
    pvTempProblemValue.CopyValues(Self);

    pvTempProblemValue.RemoveTrailingZeros;

    sSymbolBefore := '';
    sSymbolBehind := '';
    if IncludeSymbol then
    begin
      if Align.bAlignMoneyStyle then
      begin
        if FStyle = vsMoney then
        begin
          if (CurrencyFormat = CURRENCYSYMBOL_BEHIND_NOSPACE)
            or (CurrencyFormat = CURRENCYSYMBOL_BEHIND_SPACE) then
          begin
            // behind
            sSymbolBefore := '';
            sSymbolBehind := AddCurrencySymbol('', False);
          end
          else
          begin
            // before
            sSymbolBefore := AddCurrencySymbol('', False);
            sSymbolBehind := '';
          end;
        end
        else
        begin
          if (CurrencyFormat = CURRENCYSYMBOL_BEHIND_NOSPACE)
            or (CurrencyFormat = CURRENCYSYMBOL_BEHIND_SPACE) then
          begin
            // behind
            sSymbolBefore := '';
            // no alignment spaces needed for RTF
            sSymbolBehind := ''; //Spaces( Length( AddCurrencySymbol('') ));
          end
          else
          begin
            // before
            sSymbolBefore := AddCurrencySymbol('', True);
            sSymbolBehind := ''
          end;
        end;
      end;

      if Align.bAlignUnitStyle then
      begin
        if FStyle = vsUnit then
        begin
          if INCLUDE_UNITS then
            sSymbolBehind := sUnitText + Spaces(MAX_LENGTH_UNITTEXT - Length(sUnitText))
          else
            sSymbolBehind := sUnitText + '?unit?';
        end;
      end;

      if Align.bAlignPercentageStyle then
      begin
        if FStyle = vsPercentage then
          sSymbolBehind := '%';
      end;
    end;

    // after getting the unittext convert to normal value
    pvTempProblemValue.ConvertUnitToDecimalTextValue;
    pvTempProblemValue.RemoveTrailingZeros;

    iDecimalsPlaced := pvTempProblemValue.iDecimals;
    iValuePlaced := pvTempProblemValue.iValue;
    if pvTempProblemValue.eStyle = vsPercentage then
    begin
      iDecimalsPlaced := pvTempProblemValue.iDecimals - 2;

      iValuePlaced := pvTempProblemValue.iValue;

      while iDecimalsPlaced < 0 do
      begin
        Inc(iDecimalsPlaced);

        iValuePlaced := iValuePlaced * 10;
      end;
    end;

    iDigits := Length(IntToStr(iValuePlaced));
    iDigits := iDigits - iDecimalsPlaced;
    if (toThousandSeparator in Options) and GetShowThousandSeparator then
    begin
      // value 1000 -> 1,000 takes 1 extra digit for thousand separator
      if iDigits > 3 then
        Inc(iDigits);
      // value 1000000 -> 1,000,000 takes another 1 extra digit for thousand separator
      if iDigits > 7 then
        Inc(iDigits);
    end;
    if iDigits <= 0 then
      iDigits := 1;

    // TODO -cRefactoring: Move this to a testable GetFractionAsString function
    sFraction := '';
    if INCLUDE_FRACTIONS then
    begin
      if FStyle = vsFraction then
      begin
        if toThousandSeparator in Options then
          sFractionFormat := '######0,.#'
        else
          sFractionFormat := '######0.#';

        sFraction :=
          RtfTags.sBeforeNumerator + FormatFloat(sFractionFormat, FFractionNumerator) + RtfTags.sAfterNumerator
          + RtfTags.sBeforeValue + FRACTION_SEPARATOR_RTF + RtfTags.sAfterValue
          + RtfTags.sBeforeDenominator + FormatFloat(sFractionFormat, FFractionDenominator)
          + RtfTags.sAfterDenominator;
      end;
    end
    else
      // not supported
      if FStyle = vsFraction then
        sFraction := '?fraction?';

    // it's either sFraction or sSymbolBehind
    // align symbolbehind here
    if Trim(sFraction) = '' then
    begin
      if iDecimalsPlaced = 0 then
        sSymbolBehind := Spaces(Align.iDigitsAfterDec + 1) + sSymbolBehind
      else
        sSymbolBehind := Spaces(Align.iDigitsAfterDec - iDecimalsPlaced) + sSymbolBehind;

      sSymbolBehind := TrimRight(sSymbolBehind);
    end
    else
      Assert(Trim(sSymbolBehind) = '');

    Result :=
      RtfTags.sBeforeLeadingsSpacesValue
      + sSymbolBefore
      + Spaces(Align.iDigitsBeforeDec - (iDigits))
      + RtfTags.sBeforeValue
      + Result
      + RtfTags.sAfterValueBefUnit
      + sSymbolBehind
      + RtfTags.sAfterValue
      + ' '
      + sFraction;

    Result := TrimRight(Result) + RtfTags.sAfterProblemText;
  finally
    pvTempProblemValue.Free;
  end;
end;

class function TProblemValue.AddCurrencySymbol(
  const AValueText: string; const AOnlyAlignSpaces: Boolean): string;
var
  s: string;
begin
  if AOnlyAlignSpaces then
    s := Spaces(Length(ProblemValueTypes.CurrencyString))
  else
    s := ProblemValueTypes.CurrencyString;

  case CurrencyFormat of
    CURRENCYSYMBOL_BEFORE_NOSPACE: Result := s + AValueText;
    CURRENCYSYMBOL_BEHIND_NOSPACE: Result := AValueText + s;
    CURRENCYSYMBOL_BEHIND_SPACE: Result := AValueText + ' ' + s;
  else
    // CURRENCYSYMBOL_BEFORE_SPACE
    // or fallback
    Result := s + ' ' + AValueText;
  end;
end;

procedure TProblemValue.ConvertAnswerDecimalsToCurrencyDecimals;
begin
  // v3.0.5 v4.0.0 expand money answer $4 -> $4.00
  // v4.4.0 moved from frmMain to here
  if (FStyle <> vsMoney) then
    Exit;

  if (CurrencyDecimals <= MAX_DECIMALS_LENGTH) then
  begin
    while (FDecimals < CurrencyDecimals)
      and (FValue * 10 <= MAX_PROBLEMVALUE_VALUE) and (FDecimals + 1 <= MAX_DECIMALS_LENGTH) do
    begin
      FValue := FValue * 10;
      FDecimals := FDecimals + 1;
    end; // while

    while (FDecimals > CurrencyDecimals) and HasTrailingZeros do
    begin
      FValue := FValue div 10; // non-lossy change: 120 div 10 = 12, 125 -> stays 125
      FDecimals := FDecimals - 1;
    end; // while
  end;
end;

{ TProblem }

procedure TProblem.AfterConstruction;
begin
  FProblemA := TProblemValue.Create;
  FProblemB := TProblemValue.Create;

  FCorrectAnswerHelper := TProblemValue.Create;
  FCachedCorrectAnswer := TProblemValue.Create;

  // inherited AfterConstruction calls Clear
  inherited;
end;

procedure TProblem.BeforeDestruction;
begin
  FreeAndNil(FProblemA);
  FreeAndNil(FProblemB);

  FreeAndNil(FCorrectAnswerHelper);
  FreeAndNil(FCachedCorrectAnswer);

  inherited;
end;

procedure TProblem.CalculateCorrectAnswer;
var
  bProblemOk: Boolean;
begin
  if FReadOnly then
  begin
    // v4.4.0 performance improvement
    FCorrectAnswerHelper.SetWritable;
    FCorrectAnswerHelper.CopyValues(FCachedCorrectAnswer);
    FCorrectAnswerHelper.SetReadOnly;
  end
  else
  begin
    FCorrectAnswerHelper.SetWritable;
    FCorrectAnswerHelper.Clear;

    bProblemOk := FCorrectAnswerHelper.SetAnswerForValues(FProblemType, FProblemA, FProblemB);

    if not bProblemOk then
      FCorrectAnswerHelper.Clear;

    FCorrectAnswerHelper.SimplifyFraction;
    FCorrectAnswerHelper.RemoveTrailingZeros;

    FCachedCorrectAnswer.SetWritable;
    FCachedCorrectAnswer.CopyValues(FCorrectAnswerHelper);
    FCachedCorrectAnswer.SetReadOnly;

    FCorrectAnswerHelper.SetReadOnly;
  end;
end;

function TProblem.GetCorrectAnswer: TProblemValue;
begin
  CalculateCorrectAnswer;

  Assert(FCorrectAnswerHelper.bReadOnly);

  Result := FCorrectAnswerHelper;
end;

procedure TProblem.SetReadOnly;
begin
  // cache correct answer before locking
  CalculateCorrectAnswer;

  inherited;

  FProblemA.SetReadOnly;
  FProblemB.SetReadOnly;
end;

procedure TProblem.SetWritable;
begin
  inherited;

  FProblemA.SetWritable;
  FProblemB.SetWritable;
end;

procedure TProblem.SetProblemType(const Value: TProblemTypeRange);
begin
  Assert_NotReadOnly;

  FProblemType := Value;
end;

procedure TProblem.SetProblemA(const Value: TProblemValue);
begin
  Assert_NotReadOnly;

  FProblemA.Assert_NotReadOnly;

  FProblemA.CopyValues(Value);
end;

procedure TProblem.SetProblemB(const Value: TProblemValue);
begin
  Assert_NotReadOnly;
  FProblemB.Assert_NotReadOnly;

  FProblemB.CopyValues(Value);
end;

function TProblem.GetIsValid: Boolean;
begin
  Result := ProblemIsValid(FProblemType, FProblemA, FProblemB);
end;

function TProblem.GetIsEmpty: Boolean;
begin
  Result :=
    (FProblemType = PT_ADD) and
    FProblemA.IsEmpty and
    FProblemB.IsEmpty;
end;

function TProblem.GetContainsMoneyValues: Boolean;
begin
  Result := (FProblemA.eStyle = vsMoney)
    or (FProblemB.eStyle = vsMoney)
    or (pvCorrectAnswer.eStyle = vsMoney);
end;

function TProblem.GetContainsPercentageValues: Boolean;
begin
  Result := (FProblemA.eStyle = vsPercentage)
    or (FProblemB.eStyle = vsPercentage)
    or (pvCorrectAnswer.eStyle = vsPercentage);
end;

function TProblem.GetContainsFractionValues: Boolean;
begin
  Result := (FProblemA.eStyle = vsFraction)
    or (FProblemB.eStyle = vsFraction)
    or (pvCorrectAnswer.eStyle = vsFraction);
end;

function TProblem.GetContainsUnitValues: Boolean;
begin
  Result := (FProblemA.eStyle = vsUnit)
    or (FProblemB.eStyle = vsUnit)
    or (pvCorrectAnswer.eStyle = vsUnit);
end;

procedure TProblem.Clear;
begin
  inherited;

  FProblemType := PT_ADD;

  FProblemA.Clear;
  FProblemB.Clear;

  FCachedCorrectAnswer.SetWritable;
  FCachedCorrectAnswer.Clear;
  FCachedCorrectAnswer.SetReadOnly;
end;

procedure TProblem.AssignValues(const AProblemType: TProblemTypeRange;
  const AProblemValueA, AProblemValueB: TProblemValue);
begin
  iProblemType := AProblemType;
  pvValueA := AProblemValueA;
  pvValueB := AProblemValueB;
end;

procedure TProblem.CopyValues(const ASource: TProblem);
begin
  Assert(Assigned(ASource));
  Assert_NotReadOnly;

  FProblemType := ASource.iProblemType;
  FProblemA.CopyValues(ASource.pvValueA);
  FProblemB.CopyValues(ASource.pvValueB);
end;

function TProblem.ProblemsEqual(prOther: TProblem): Boolean;
begin
  Assert(Assigned(prOther));

  Result := True;

  if FProblemType <> prOther.iProblemType then
    Result := False;
  if not FProblemA.ValuesAreEqualBitwise(prOther.pvValueA) then
    Result := False;
  if not FProblemB.ValuesAreEqualBitwise(prOther.pvValueB) then
    Result := False;
end;

function TProblem.GetGivenAnswerIsCorrect(const AGivenAnswer: TProblemValue;
  const ARequireSimplifiedFractions: Boolean): Boolean;
begin
  Assert(Assigned(AGivenAnswer));

  Result := False;

  // check for invalid problem values
  if (not FProblemA.IsValid)
    or (not FProblemB.IsValid) then
    Exit;

  // invalid results
  if not pvCorrectAnswer.IsValid then
    Exit;
  if not AGivenAnswer.IsValid then
    Exit;

  Result := pvCorrectAnswer.ValuesAreEqualAsAnswer(AGivenAnswer, ARequireSimplifiedFractions);
end;

// v4.4.0
function TProblem.GetHighestValueAsIntConvention: TProblemInteger;
var
  ValueA: TProblemInteger;
  ValueB: TProblemInteger;
  MultiplicationValue: Int64;
  ValueConventionAnswer: TProblemInteger;
begin
  ValueA := FProblemA.iValueAsIntegerConvention;
  ValueB := FProblemB.iValueAsIntegerConvention;
  try
    ValueConventionAnswer := 1; // int
    case FProblemType of
      PT_ADD:
        if ValueA + ValueB <= High(TProblemInteger) then
          ValueConventionAnswer := ValueA + ValueB;
      PT_SUBTRACT:
        if ValueA - ValueB >= Low(TProblemInteger) then
          ValueConventionAnswer := ValueA - ValueB;
      PT_MULTIPLY:
        begin
          // Use Int64 to avoid integer overflow exception
          MultiplicationValue := Int64(ValueA) * Int64(ValueB);
          if MultiplicationValue <= High(TProblemInteger) then
            ValueConventionAnswer := ValueA * ValueB;
        end;
      PT_DIVIDE:
        if ValueB > 0 then
          ValueConventionAnswer := ValueA div ValueB;
    else
      Assert(False);
    end;

  except
    // likely an invalid problem
    on E: EIntOverflow do
      ValueConventionAnswer := MAX_PROBLEMVALUE_VALUE;
    on E: EAssertionFailed do
      raise;
    on E: Exception do
      ValueConventionAnswer := 1;
  end;

  Result := 1;
  Result := Max(Result, ValueA);
  Result := Max(Result, ValueB);
  Result := Max(Result, pvCorrectAnswer.iValueAsIntegerConvention);
  Result := Max(Result, ValueConventionAnswer);
end;

class function TProblem.ValidateProblemOperators(
  const AOperators: TProblemTypeOperators): TProblemOperatorsValidation;
var
  Operators: array[TProblemOperatorEnum] of string;

  function _OperatorsAreSameMultiply(const AOperator1, AOperator2: TProblemOperatorEnum): Boolean;
  begin
    Result :=
      ((AOperator1 = ptoMultiply) and (AOperator2 = ptoMultiply))
      or ((AOperator1 = ptoMultiplyPercentage) and (AOperator2 = ptoMultiplyPercentage))
      or ((AOperator1 = ptoMultiply) and (AOperator2 = ptoMultiplyPercentage))
      or ((AOperator1 = ptoMultiplyPercentage) and (AOperator2 = ptoMultiply));
  end;

var
  i, j: TProblemOperatorEnum;
  k: Integer;
begin
  Operators[ptoAdd] := AOperators.Add;
  Operators[ptoSubtract] := AOperators.Subtract;
  Operators[ptoMultiply] := AOperators.Multiply;
  Operators[ptoMultiplyPercentage] := AOperators.MultiplyPercentage;
  Operators[ptoDivide] := AOperators.Divide;

  Result := povOk;

  for i := Low(TProblemOperatorEnum) to High(TProblemOperatorEnum) do
    for j := Low(TProblemOperatorEnum) to High(TProblemOperatorEnum) do
      if (i <> j) and (not _OperatorsAreSameMultiply(i, j)) then
        if SameText(Operators[i], Operators[j]) then
        begin
          Result := povEqual;
          Exit;
        end;

  {NO_FORMATTING>}
  for i := Low(TProblemOperatorEnum) to High(TProblemOperatorEnum) do
    for k := Low(PROBLEM_OPERATORS_COMMON_VALUES) to High(PROBLEM_OPERATORS_COMMON_VALUES) do
    case i of
      ptoMultiply, ptoMultiplyPercentage:
        // Example: Value '*' is acceptable to both ptoMultiply and ptoMultiplyPercentage
        if (not _OperatorsAreSameMultiply(i, PROBLEM_OPERATORS_COMMON_VALUES[k].PrOperator)) then
          if Pos(PROBLEM_OPERATORS_COMMON_VALUES[k].Value, Operators[i]) > 0 then
            Result := povReservedForOtherProblemType;
    else
      // Example: All operators except Add
      if PROBLEM_OPERATORS_COMMON_VALUES[k].PrOperator <> i then
        // Example: if Value '+' is found -> invalid
        if Pos(PROBLEM_OPERATORS_COMMON_VALUES[k].Value, Operators[i]) > 0 then
          Result := povReservedForOtherProblemType;
    end;
  {<NO_FORMATTING}

  if Result <> povOk then
    Exit;

  for i := Low(TProblemOperatorEnum) to High(TProblemOperatorEnum) do
    if Operators[i] = '' then
    begin
      Result := povEmpty;
      Exit;
    end;

  for i := Low(TProblemOperatorEnum) to High(TProblemOperatorEnum) do
    if Length(Operators[i]) > PROBLEMOPERATOR_MAXLENGTH then
    begin
      Result := povTooLong;
      Exit;
    end;

  for i := Low(TProblemOperatorEnum) to High(TProblemOperatorEnum) do
    for k := Low(PROBLEM_OPERATORS_INVALID_SUBSTRINGS)
      to High(PROBLEM_OPERATORS_INVALID_SUBSTRINGS) do
      if Pos(PROBLEM_OPERATORS_INVALID_SUBSTRINGS[k], Operators[i]) > 0 then
      begin
        Result := povContainsInvalidChars;
        Exit;
      end;
end;

function TProblem.ParseFromString(
  const ASource: string; const AOperators: TProblemTypeOperators): Boolean;
var
  iOperatorPos, iOperatorLength: Integer;
  i: Integer;
  sProblemA, sProblemB: string;
  pvAnswer: TProblemValue;
  eStyleA, eStyleB: TValueStyle;
  sSource: string;

  procedure _GetOperatorPosAndLength(
    const AOperator: string; const AProblemType: TProblemTypeRange);
  begin
    if iOperatorPos > 0 then
    begin
      Assert(iOperatorLength > 0);
      Exit;
    end;

    iOperatorPos := Pos(AOperator, sSource);

    if iOperatorPos > 0 then
    begin
      iOperatorLength := Length(AOperator);
      FProblemType := AProblemType;
    end;
  end;

begin
  Result := False;
  try
    Clear;

    // supplied operator valid?
    Assert(ValidateProblemOperators(AOperators) = povOk);
    if ValidateProblemOperators(AOperators) <> povOk then
      Exit;

    sSource := Trim(ASource);

    // first integriy checks of the string
    if sSource = '' then
      Exit;

    // strip off anything beyond '='-operator
    if Pos('=', ASource) > 0 then
      sSource := Copy(ASource, 1, Pos('=', ASource) - 1);

    // Length < 3 cannot be a valid problem, 1+1 is the minimum
    if Length(sSource) < 3 then
      Exit;

    // Text is commented out
    if SameText(LeftStr(sSource, 2), COMMENT) then
      Exit;

    //find operator position
    iOperatorPos := -1;
    iOperatorLength := -1;
    FProblemType := PT_ADD; // init only

    _GetOperatorPosAndLength(AOperators.Add, PT_ADD);
    _GetOperatorPosAndLength(AOperators.Subtract, PT_SUBTRACT);
    _GetOperatorPosAndLength(AOperators.Multiply, PT_MULTIPLY);
    _GetOperatorPosAndLength(AOperators.MultiplyPercentage, PT_MULTIPLY);
    _GetOperatorPosAndLength(AOperators.Divide, PT_DIVIDE);

    for i := Low(PROBLEM_OPERATORS_COMMON_VALUES) to High(PROBLEM_OPERATORS_COMMON_VALUES) do
    begin
    {NO_FORMATTING>} // for some reason auto-formatting does not like this case-block
      case PROBLEM_OPERATORS_COMMON_VALUES[i].PrOperator of
        ptoAdd:
          _GetOperatorPosAndLength(PROBLEM_OPERATORS_COMMON_VALUES[i].Value, PT_ADD);
        ptoSubtract:
          _GetOperatorPosAndLength(PROBLEM_OPERATORS_COMMON_VALUES[i].Value, PT_SUBTRACT);
        ptoMultiply, ptoMultiplyPercentage:
          _GetOperatorPosAndLength(PROBLEM_OPERATORS_COMMON_VALUES[i].Value, PT_MULTIPLY);
        ptoDivide:
          _GetOperatorPosAndLength(PROBLEM_OPERATORS_COMMON_VALUES[i].Value, PT_DIVIDE);
      else
        Assert(False);
      end; // case
    {<NO_FORMATTING}
    end; // if

    // exit if operator not found
    if iOperatorPos <= 0 then
      Exit;

    // operator found, it must have a length
    Assert(iOperatorLength >= 1);

    // exit if operator pos at beginning or end of the string
    if (iOperatorPos = 1) or (iOperatorPos = Length(sSource)) then
      Exit;

    // define problem numbers as text
    sProblemA := Copy(sSource, 1, iOperatorPos - 1);
    sProblemB := Copy(sSource, iOperatorPos + iOperatorLength, MAXINT);

    // parse the strings into values
    // exit on failure
    if not FProblemA.ParseFromString(sProblemA) then
      Exit;

    if not FProblemB.ParseFromString(sProblemB) then
      Exit;

    eStyleA := FProblemA.eStyle;
    eStyleB := FProblemB.eStyle;

    // correct style if needed
    if (FProblemType = PT_ADD) or (FProblemType = PT_SUBTRACT) then
      if eStyleA <> eStyleB then
        if (eStyleA = vsMoney) or (eStyleB = vsMoney) then
        begin
          eStyleA := vsMoney;
          eStyleB := vsMoney;
        end;

    if (FProblemType = PT_MULTIPLY) or (FProblemType = PT_DIVIDE) then
      if (eStyleA = vsMoney) and (eStyleB = vsMoney) then
      begin
        eStyleA := vsMoney;
        eStyleB := vsNormal;
      end;

    // cannot be both unit
    if (FProblemType = PT_MULTIPLY) or (FProblemType = PT_DIVIDE) then
      if (eStyleA = vsUnit) and (eStyleB = vsUnit) then
        Exit;

    // cannot be both money and unit
    if ((eStyleA = vsUnit) and (eStyleB = vsMoney)) or
      ((eStyleA = vsMoney) and (eStyleB = vsUnit)) then
      Exit;

    FProblemA.eStyle := eStyleA;
    FProblemB.eStyle := eStyleB;

    if not INCLUDE_IMPROPER_FRACTIONS then
    begin
      FProblemA.SimplifyFraction;
      FProblemB.SimplifyFraction;
    end;

    // check if answer is valid
    // note that we don't need the answer value itself here
    pvAnswer := TProblemValue.Create;
    try
      if not pvAnswer.SetAnswerForValues(FProblemType, FProblemA, FProblemB) then
        Exit;
    finally
      pvAnswer.Free;
    end;

    CalculateCorrectAnswer;

    Result := True;
  except
    Result := False;
  end;
end;

function TProblem.GetProblemText(const AOptions: TProblemTextOptions;
  const AAlign: TProblemValueAlign; const AOperators: TProblemTypeOperators): string;
var
  OperatorTemplate: string;
begin
  Result := FProblemA.GetAlignedProblemValueText(AOptions, AAlign, True);

  Assert(AAlign.iOperatorLength > 0);
  // Example: returns ' %1s' (note: include leading AND trailing space)
  OperatorTemplate := Format(' %%%ds ', [AAlign.iOperatorLength]);

  case FProblemType of
    PT_ADD: Result := Result + Format(OperatorTemplate, [AOperators.Add]);
    PT_SUBTRACT: Result := Result + Format(OperatorTemplate, [AOperators.Subtract]);
    PT_MULTIPLY:
      if (FProblemA.eStyle = vsPercentage) or (FProblemB.eStyle = vsPercentage) then
        Result := Result + Format(OperatorTemplate, [AOperators.MultiplyPercentage])
      else
        Result := Result + Format(OperatorTemplate, [AOperators.Multiply]);

    PT_DIVIDE: Result := Result + Format(OperatorTemplate, [AOperators.Divide]);
  else
    Assert(False, 'Unsupported problemtype');
  end;

  Result := Result + FProblemB.GetAlignedProblemValueText(AOptions, AAlign, True);

  if toIncludeEqualSign in AOptions then
    Result := Result + ' = ';

  if IsValid then
  begin
    if toIncludeAnswer in AOptions then
      Result := Result + pvCorrectAnswer.GetAlignedProblemValueText(AOptions, AAlign, True)
  end
  else
    // invalid problem
    Result := COMMENT3 + Result;
end;

function TProblem.GetProblemTextRTF(
  const AOptions: TProblemTextOptions;
  const AAlign: TProblemValueAlign; const AOperators: TProblemTypeOperators;
  const RtTagsA, RtfTagsB, RtfTagsCorrAnswer: TProblemValueTextRtfTags): string;
var
  OperatorTemplate: string;
begin
  // assumes the other records set the same value
  Assert(RtTagsA.sAfterValue <> '');

  Result := FProblemA.GetAlignedProblemValueTextRTF(AOptions, AAlign, RtfTagsB);

  Assert(AAlign.iOperatorLength > 0);
  // Example: returns '%1s' (note: without leading (replaced by tab) but with trailing space)
  OperatorTemplate := Format('%%%ds ', [AAlign.iOperatorLength]);

  case FProblemType of
    PT_ADD: Result := Result + Format(OperatorTemplate, [AOperators.Add]);
    PT_SUBTRACT: Result := Result + Format(OperatorTemplate, [AOperators.Subtract]);
    PT_MULTIPLY:
      if (FProblemA.eStyle = vsPercentage) or (FProblemB.eStyle = vsPercentage) then
        Result := Result + Format(OperatorTemplate, [AOperators.MultiplyPercentage])
      else
        Result := Result + Format(OperatorTemplate, [AOperators.Multiply]);

    PT_DIVIDE: Result := Result + Format(OperatorTemplate, [AOperators.Divide]);
  else
    Assert(False, 'Unsupported problemtype');
  end;

  Result := Result + FProblemB.GetAlignedProblemValueTextRTF(AOptions, AAlign, RtfTagsB);

  if toIncludeEqualSign in AOptions then
    // leading space not needed, replaced by tab
    Result := Result + '= ';

  if IsValid then
  begin
    if toIncludeAnswer in AOptions then
      // TODO -cTest: Answer in ProblemTextRTF is never actually used yet, so this needs to be verified
      Result := Result
        + pvCorrectAnswer.GetAlignedProblemValueTextRTF(AOptions, AAlign, RtfTagsCorrAnswer)
  end
  else
    // invalid problem
    Result := COMMENT3 + Result;
end;

function TProblem.GetAsSimpleText(const AOperators: TProblemTypeOperators): string;
var
  rAlign: TProblemValueAlign;
begin
  InitProblemValueAlign(rAlign);

  // v4.3.0
  if (FProblemA.eStyle = vsMoney) or (FProblemB.eStyle = vsMoney) then
    rAlign.bAlignMoneyStyle := True;
  if (FProblemA.eStyle = vsPercentage) or (FProblemB.eStyle = vsPercentage) then
    rAlign.bAlignPercentageStyle := True;

  Result := GetProblemText([toDisplaySymbol, toIncludeEqualSign], rAlign, AOperators);

  // v4.3.0 remove surplus spaces in cases like this:
  // "   1|4 +  1|3 = "
  // " 25% x 100  = "
  Result := StringReplace(Result, '   ', ' ', [rfReplaceAll]);
  Result := TrimLeft(StringReplace(Result, '  ', ' ', [rfReplaceAll]));
end;

function TProblem.TestProblemAgainstAnswer(const AProblemText, AExpectedCorrectAnswer: string;
  const ARequireSimplifiedFractions: Boolean; const AOperators: TProblemTypeOperators;
  const AComment: string): Boolean;
var
  AnswerValue: TProblemValue;
begin
  Result := False;

  Clear;

  // this test assumes parsing works well!
  if not ParseFromString(AProblemText, AOperators) then
    raise Exception.CreateFmt('Failed to parse ''%s''', [AProblemText]);

  AnswerValue := TProblemValue.Create;
  try
    if not AnswerValue.ParseFromString(AExpectedCorrectAnswer) then
      raise Exception.CreateFmt('Failed to parse ''%s''', [AExpectedCorrectAnswer]);

    Result := GetGivenAnswerIsCorrect(AnswerValue, ARequireSimplifiedFractions);

  finally
    FreeAndNil(AnswerValue);
  end;
end;

// v4.4.0
function TProblem.GetNumberOfDecimals: TDecimalDigits;
var
  ProblemADecimals: TDecimalDigits;
  ProblemBDecimals: TDecimalDigits;
begin
  Result := 0;
  if not GetIsValid then
    Exit;

  ProblemADecimals := FProblemA.iDecimals;
  if FProblemA.eStyle = vsPercentage then
  begin
    if ProblemADecimals >= PERC_DECIMALS_LENGTH then
      ProblemADecimals := ProblemADecimals - PERC_DECIMALS_LENGTH
    else
      ProblemADecimals := 0;
  end;

  ProblemBDecimals := FProblemB.iDecimals;
  if FProblemB.eStyle = vsPercentage then
  begin
    if ProblemBDecimals >= PERC_DECIMALS_LENGTH then
      ProblemBDecimals := ProblemBDecimals - PERC_DECIMALS_LENGTH
    else
      ProblemBDecimals := 0;
  end;

  case FProblemType of
    PT_ADD, PT_SUBTRACT:
      begin
        Result := Max(Result, ProblemADecimals);
        Result := Max(Result, ProblemBDecimals);
        Result := Max(Result, pvCorrectAnswer.iDecimals);
      end;
    PT_MULTIPLY:
      begin
        Result := Max(Result, ProblemADecimals + ProblemBDecimals);
        Result := Max(Result, pvCorrectAnswer.iDecimals);
      end;
    PT_DIVIDE:
      begin
        Result := Max(Result, pvCorrectAnswer.iDecimals + ProblemBDecimals);
        Result := Max(Result, ProblemADecimals)
      end;
  else
    Assert(False);
  end;
end;

// v4.3.0
function TProblem.GetAnswerUnitSize(const ALengthSizesEnabled, AWeightSizesEnabled,
  AVolumeSizesEnabled: TPvUnitRangeArray): TPvUnitRange;
begin
  Result := 0;
  Assert(False, 'not implemented');

  // TODO -cUnits: Move code from TCustomProblemEngineOptions.GetAnswerUnitSizeForProblem to here
end;

{ TProblemList }

procedure TProblemList.AfterConstruction;
begin
  inherited;

  OwnsObjects := True;
end;

procedure TProblemList.BeforeDestruction;
begin
  while Count > 0 do
    Delete(0);

  inherited;
end;

function TProblemList.RemoveExistingProblems(
  const eMatchStyle: TMatchStyle; const iMaxNumber: Integer): Boolean;
var
  j, iRemoved: Integer;
begin
  j := Count - 1;
  iRemoved := 0;

  while (j >= 0) and (iRemoved < iMaxNumber) do
  begin
    // without this event this proc will not work...
    try
      Assert(Assigned(FOnProblemExists));
    except
    end;

    if Assigned(FOnProblemExists) then
      if FOnProblemExists(Items[j], eMatchStyle) then
      begin
        Delete(j);

        Inc(iRemoved);
      end;

    Dec(j);
  end;

  Result := iRemoved > 0;
end;

function TProblemList.Add(const AObject: TProblem): Integer;
begin
  Result := inherited Add(AObject);
end;

function TProblemList.AddCopy(const AObject: TProblem): Integer;
var
  oCopy: TProblem;
begin
  oCopy := TProblem.Create;
  try
    oCopy.CopyValues(AObject);

    Result := Add(oCopy);
  except
    oCopy.Free;

    raise;
  end;
end;

procedure TProblemList.CreateAndAddNewItem(const AProblemType: TProblemTypeRange;
  const AProblemA, AProblemB: TProblemValue);
var
  oProblem: TProblem;
begin
  Assert(Assigned(AProblemA));
  Assert(Assigned(AProblemB));

  oProblem := TProblem.Create;
  try
    oProblem.iProblemType := AProblemType;
    oProblem.pvValueA.CopyValues(AProblemA);
    oProblem.pvValueB.CopyValues(AProblemB);

    oProblem.SetReadOnly;

    if oProblem.IsValid then
      Add(oProblem)
    else
      // v4.0.0 never add invalid problems
      FreeAndNil(oProblem);

  except
    FreeAndNil(oProblem);

    raise;
  end;
end;

procedure TProblemList.Clear;
begin
  Assert(OwnsObjects);

  while Count > 0 do
    Delete(0);

  inherited;
end;

function TProblemList.Get(const index: Integer): TProblem;
begin
  Result := TProblem(inherited Get(index));
end;

function TProblemList.RemoveDuplicates: Integer;
var
  i, j: Integer;
  pr: TProblem;
begin
  Result := 0;

  i := Count - 1;

  while i >= 0 do
  begin
    pr := Items[i];

    j := Count - 1;

    while j >= 0 do
    begin
      // this removes the second, third etc of a double occurence of the
      // same problem
      if (i <> j) and (pr.ProblemsEqual(Items[j])) then
      begin
        // delete last occurence
        Delete(i);

        Inc(Result);

        Break;
      end;

      Dec(j);
    end;

    Dec(i);
    if i > Count - 1 then
      i := Count - 1;
  end;
end;

// v4.0.0
function TProblemList.RemoveInvalidProblems: Integer;
var
  i: Integer;
begin
  Result := 0;

  i := Count - 1;

  while i >= 0 do
  begin
    if not Items[i].IsValid then
    begin
      Delete(i);
      Inc(Result);
    end;

    Dec(i);
  end;
end;

procedure TProblemList.ParseProblemsFromStrings(const ARawProblems: TStrings; const AOperators: TProblemTypeOperators);
var
  i: Integer;
  prProblem: TProblem;
begin
  Assert(Assigned(ARawProblems));

  Assert(OwnsObjects);

  for i := 0 to ARawProblems.Count - 1 do
  begin
    prProblem := TProblem.Create;
    try
      Trim(ARawProblems.Strings[i]);

      // comment lines
      if (ARawProblems.Strings[i] = '') or
        (Copy(ARawProblems.Strings[i], 1, 2) = COMMENT) then
      begin
        // ignore this line
        FreeAndNil(prProblem);
      end
      else
        if prProblem.ParseFromString(ARawProblems.Strings[i], AOperators) then
        begin
          // valid problem
          // (list becomes owner of this object)
          Add(prProblem);
        end
        else
        begin
          // bad problem, comment out
          ARawProblems.Strings[i] := COMMENT3 + ARawProblems.Strings[i];
          FreeAndNil(prProblem);
        end;
    except
      prProblem.Free;

      raise;
    end;
  end;
end;

class function TProblemList.GetHighestOperatorLength(const AProblem: TProblem;
  const ACurrentOperatorLength: Integer; const AOperators: TProblemTypeOperators): Integer;
begin
  Result := ACurrentOperatorLength;

  case AProblem.iProblemType of
    PT_ADD:
      if Length(AOperators.Add) > Result then
        Result := Length(AOperators.Add);
    PT_SUBTRACT:
      if Length(AOperators.Subtract) > Result then
        Result := Length(AOperators.Subtract);

    PT_MULTIPLY:
      begin
        if AProblem.bContainsPercentageValues then
        begin
          // percentage
          if Length(AOperators.MultiplyPercentage) > Result then
            Result := Length(AOperators.MultiplyPercentage);
        end
        else
          // normal multiplication
          if Length(AOperators.Multiply) > Result then
            Result := Length(AOperators.Multiply);
      end;

    PT_DIVIDE:
      if Length(AOperators.Divide) > Result then
        Result := Length(AOperators.Divide);

  else
    Assert(False);
  end;
end;

function TProblemList.GetProblemMetrics(const AOperators: TProblemTypeOperators): TProblemValueAlign;
var
  i: Integer;
  iNewLengthBefore: TAlignDigits;
  iNewLengthAfter: TAlignDigits;
  iNewDigitsFracNum, iNewDigitsFracDen: TAlignDigits;
  prProblem: TProblem;
  iDigitsBeforeDecimal, iDigitsAfterDecimal: Integer;
  iDigitsFracNum, iDigitsFracDen: TAlignDigits;
  iOperatorLength: Integer;
begin
  iDigitsBeforeDecimal := 1; // even 0 occupies one place
  iDigitsAfterDecimal := 0;
  iDigitsFracNum := 0;
  iDigitsFracDen := 0;
  iOperatorLength := 1;

  InitProblemValueAlign(Result);

  for i := 0 to Count - 1 do
  begin
    prProblem := Items[i];

    // TODO -cRefactoring: Avoid code duplication, looks like we have 3 copy pasted blocks of code with slight changes, can these 3 be merged in a general function? Use unit tests here
    prProblem.pvValueA.GetProblemValueMetrics(
      iNewLengthBefore, iNewLengthAfter, iNewDigitsFracNum, iNewDigitsFracDen);
    if iDigitsBeforeDecimal < iNewLengthBefore then
      iDigitsBeforeDecimal := iNewLengthBefore;
    if iDigitsAfterDecimal < iNewLengthAfter then
      iDigitsAfterDecimal := iNewLengthAfter;
    if iDigitsFracNum < iNewDigitsFracNum then
      iDigitsFracNum := iNewDigitsFracNum;
    if iDigitsFracDen < iNewDigitsFracDen then
      iDigitsFracDen := iNewDigitsFracDen;

    case prProblem.pvValueA.eStyle of
      vsNormal:
        ; // do nothing
      vsMoney:
        Result.bAlignMoneyStyle := True;
      vsPercentage:
        Result.bAlignPercentageStyle := True;
      vsFraction:
        ; // do nothing
      vsUnit:
        Result.bAlignUnitStyle := True;
    else
      Assert(False);
    end;

    iOperatorLength := GetHighestOperatorLength(prProblem, {ACurrentOperatorLength=} iOperatorLength, AOperators);

    prProblem.pvValueB.GetProblemValueMetrics(
      iNewLengthBefore, iNewLengthAfter, iNewDigitsFracNum, iNewDigitsFracDen);
    if iDigitsBeforeDecimal < iNewLengthBefore then
      iDigitsBeforeDecimal := iNewLengthBefore;
    if iDigitsAfterDecimal < iNewLengthAfter then
      iDigitsAfterDecimal := iNewLengthAfter;
    if iDigitsFracNum < iNewDigitsFracNum then
      iDigitsFracNum := iNewDigitsFracNum;
    if iDigitsFracDen < iNewDigitsFracDen then
      iDigitsFracDen := iNewDigitsFracDen;

    case prProblem.pvValueB.eStyle of
      vsNormal:
        ; // do nothing
      vsMoney:
        Result.bAlignMoneyStyle := True;
      vsPercentage:
        Result.bAlignPercentageStyle := True;
      vsFraction:
        ; // do nothing
      vsUnit:
        Result.bAlignUnitStyle := True;
    else
      Assert(False);
    end;

    prProblem.pvCorrectAnswer.GetProblemValueMetrics(
      iNewLengthBefore, iNewLengthAfter, iNewDigitsFracNum, iNewDigitsFracDen);
    if iDigitsBeforeDecimal < iNewLengthBefore then
      iDigitsBeforeDecimal := iNewLengthBefore;
    if iDigitsAfterDecimal < iNewLengthAfter then
      iDigitsAfterDecimal := iNewLengthAfter;
    if iDigitsFracNum < iNewDigitsFracNum then
      iDigitsFracNum := iNewDigitsFracNum;
    if iDigitsFracDen < iNewDigitsFracDen then
      iDigitsFracDen := iNewDigitsFracDen;

    case prProblem.pvCorrectAnswer.eStyle of
      vsNormal:
        ; // do nothing
      vsMoney:
        Result.bAlignMoneyStyle := True;
      vsPercentage:
        Result.bAlignPercentageStyle := True;
      vsFraction:
        ; // do nothing
      vsUnit:
        Result.bAlignUnitStyle := True;
    else
      Assert(False);
    end;
  end;

  Result.iDigitsBeforeDec := iDigitsBeforeDecimal;
  Result.iDigitsAfterDec := iDigitsAfterDecimal;
  Result.iDigitsFracNum := iDigitsFracNum;
  Result.iDigitsFracDen := iDigitsFracDen;
  Result.iOperatorLength := iOperatorLength;
end;

function TProblemList.FindMatch(const ASource: TProblem; const AMatchStyle: TMatchStyle): Integer;
begin
  Assert(Assigned(ASource));

  case AMatchStyle of
    msNone:
      Result := -1;
    msExactOnly:
      Result := FindMatchStrict(ASource);
    msNormal:
      Result := FindMatchNormal(ASource);
  else
    raise Exception.Create('Unknown MatchStyle');
  end;
end;

function TProblemList.ListContainsProblem(const ASource: TProblem): Boolean;
begin
  Result := FindMatchStrict(ASource) >= 0;
end;

function TProblemList.ListContainsUnitProblems: Boolean;
var
  i: Integer;
begin
  Result := False;

  for i := 0 to Count - 1 do
    if Items[i].bContainsUnitValues then
    begin
      Result := True;
      Break;
    end;
end;

class procedure TProblemList.PostProcessStrings(const AStringsToConvert: TStrings;
  const ACustomOperators: TProblemTypeOperators);
var
  pr: TProblem;
  i: Integer;
  OldDecimalSeparator: Char;
  OldCurrencyString: string;
  OldCurrencyDecimals: Integer;
  OldCurrencyFormat: Integer;
begin
  OldDecimalSeparator := DecimalSeparator;
  OldCurrencyString := ProblemValueTypes.CurrencyString;
  OldCurrencyDecimals := CurrencyDecimals;
  OldCurrencyFormat := CurrencyFormat;

  pr := TProblem.Create;
  try
    for i := 0 to AStringsToConvert.Count - 1 do
    begin
      // use current formatsettings for parsing
      SetDecimalSeparator(OldDecimalSeparator);
      SetCurrencyString(OldCurrencyString);
      SetCurrencyDecimals(OldCurrencyDecimals);
      SetCurrencyFormat(OldCurrencyFormat);

      if pr.ParseFromString(AStringsToConvert[i], ACustomOperators) then
      begin
        // use hardcoded defaults for output strings
        SetDecimalSeparator(DEFAULT_DECIMALSEPARATOR);
        SetCurrencyString(DEFAULT_CURRENCYSTRING);
        SetCurrencyDecimals(DEFAULT_CURRENCYDECIMALS);
        SetCurrencyFormat(DEFAULT_CURRENCYFORMAT);

        AStringsToConvert[i] := pr.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS);
      end
      else
        // insert comment-symbol for invalid problems
        if not SameText(COMMENT, Copy(AStringsToConvert[i], 1, 2)) then
          AStringsToConvert[i] := COMMENT3 + AStringsToConvert[i]
        else
          ; // do nothing
    end;
  finally
    FreeAndNil(pr);

    SetDecimalSeparator(OldDecimalSeparator);
    SetCurrencyString(OldCurrencyString);
    SetCurrencyDecimals(OldCurrencyDecimals);
    SetCurrencyFormat(OldCurrencyFormat);
  end;
end;

function TProblemList.MatchValuesEqual(const prSource, prItem: TProblem): Boolean;
begin
  // stated this the answers are presumed to be equal as well...
  Result := (prItem.iProblemType = prSource.iProblemType)
    and (prItem.pvValueA.ValuesAreEqualBitwise(prSource.pvValueA))
    and (prItem.pvValueB.ValuesAreEqualBitwise(prSource.pvValueB));
end;

function TProblemList.FindMatchStrict(const prSource: TProblem): Integer;
var
  i: Integer;
begin
  Assert(Assigned(prSource));

  Result := -1;

  for i := 0 to Count - 1 do
    if MatchValuesEqual(prSource, Items[i]) then
    begin
      Result := i;

      Break;
    end;
end;

function TProblemList.FindMatchNormal(const prSource: TProblem): Integer;
var
  i: Integer;
  pvSourceAnswer: TProblemValue;
begin
  Assert(Assigned(prSource));

  Result := FindMatchStrict(prSource);

  if Result = -1 then
  begin
    case prSource.iProblemType of
      PT_ADD, PT_MULTIPLY:
        // swapped values: A+B=B+A
        // swapped values: A*B=C  B*A=C
        for i := 0 to Count - 1 do
        begin
          if Items[i].pvValueA.ValuesAreEqualBitwise(prSource.pvValueB) and
            Items[i].pvValueB.ValuesAreEqualBitwise(prSource.pvValueA) then
          begin
            Result := i;
            Break;
          end;
        end;

      PT_SUBTRACT, PT_DIVIDE:
        begin
          // swapped values: C-A=B  C-B=A
          // swapped values: C/A=B  C/B=A
          pvSourceAnswer := TProblemValue.Create;
          try
            // because pvCorrectAnswer is a property calculating its value when called
            // using a temp-value is faster (not proven however)
            pvSourceAnswer.CopyValues(prSource.pvCorrectAnswer);

            for i := 0 to Count - 1 do
            begin
              if Items[i].pvCorrectAnswer.ValuesAreEqualBitwise(prSource.pvValueB) and
                Items[i].pvValueB.ValuesAreEqualBitwise(pvSourceAnswer) then
              begin
                Result := i;
                Break;
              end;
            end;
          finally
            FreeAndNil(pvSourceAnswer);
          end;
        end;

    else
      Assert(False);
    end;
  end;
end;

end.
