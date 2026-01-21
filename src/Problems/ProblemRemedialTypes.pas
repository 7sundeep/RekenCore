unit ProblemRemedialTypes;

{------------------------------------------------------------------------------+
+-< Original filename: ProblemRemedialTypes.pas                                |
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

{
// ADDITION //

1234567 + 1234567 =
(also reversed: a+b=b+a)

Example:
   8456 +    3271 =

// raSimpleBothValues
      7 +       7 =
     60 +      60 =
    500 +     500 =
  etc..

// raSimpleValueRight
// 1 digit
1234567 +       7 =
1234567 +      60 =
1234567 +     500 =
1234567 +    4000 =
1234567 +   30000 =
1234567 +  200000 =
1234567 + 1000000 =
// Example
   8456 +    3000 =
// Example reversed
   3271 +    8000 =

// raSimpleValueLeft
// same as above, but now reversed:
      7 + 1234567 =
     60 + 1234567 =
    500 + 1234567 =
  etc..

// raEndValuesBoth
      7 +       7 =
     67 +      67 =
    567 +     567 =
   etc..

// raEndValueRight
// ending values
1234567 +       7 =
1234567 +      67 =
1234567 +     567 =
1234567 +    4567 =
1234567 +   34567 =
1234567 +  234567 =
// Example
   8456 +     271 =
// Example reversed
   3271 +     456 =

// raEndValueLeft
      7 + 1234567 =
     67 + 1234567 =
    567 + 1234567 =
   4567 + 1234567 =
  etc..

// raSimpleAnswerRight
// 1 digit answerbased
( 1234567 + 1234560 ) +       7 =
( 1234567 + 1234507 ) +      60 =
( 1234567 + 1234067 ) +     500 =
( 1234567 + 1230567 ) +    4000 =
( 1234567 + 1204567 ) +   30000 =
( 1234567 + 1034567 ) +  200000 =
( 1234567 +  234567 ) + 1000000 =
// Example
// ( 8456 +     271 ) +    3000 =
     8727 +                3000 =
// Example reversed
// ( 3271 +     456 ) +    8000 =
     3727 +                8000 =

// raSimpleAnswerLeft
        7 + ( 1234567 + 1234560 ) =
       60 + ( 1234567 + 1234507 ) =
      500 + ( 1234567 + 1234067 ) =
    etc..

// raEndAnswerRight
// ending values answerbased
( 1234567 + 1234560 ) +       7 =
( 1234567 + 1234500 ) +      67 =
( 1234567 + 1234000 ) +     567 =
( 1234567 + 1230000 ) +    4567 =
( 1234567 + 1200000 ) +   34567 =
( 1234567 + 1000000 ) +  234567 =
// example
// ( 8456 +    3000 ) +     271 =
    11456             +     271 =
// example revered  (not used?)
// ( 3271 +    8000 ) +     456 =
    11271             +     456 =

// raEndAnswerLeft
        7 + ( 1234567 + 1234560 ) =
       67 + ( 1234567 + 1234500 ) =
      567 + ( 1234567 + 1234000 ) =
    etc..

raFractionOnlyValuesBoth,
remove values: 3 1/2 + 1 1/4 ->  3 + 1

raFractionOnlyFractionsBoth,
remove values: 3 1/2 + 1 1/4 ->  1/2 + 1/4

raFractionOnlyFractionRight,
1 1/8 + 1 5/8 = 2 1/8 +   5/8

raFractionEqualizeDenominators
unsimplified 3 1/2 + 1 1/4 = 3 2/4 + 1 1/4
}

type
  TRemedialAdd = (
    raSimpleValuesBoth,
    raSimpleValuesRight,
    raSimpleValuesLeft,
    raSimpleValuesRandom,
    raEndValuesBoth,
    raEndValuesRight,
    raEndValuesLeft,
    raEndValuesRandom,
    raSimpleAnswerRight,
    raSimpleAnswerLeft,
    raSimpleAnswerRandom,
    raEndAnswerRight,
    raEndAnswerLeft,
    raEndAnswerRandom,
    // v4.0.0
    raFractionOnlyValuesBoth,
    raFractionOnlyFractionsBoth,
    raFractionOnlyFractionRight,
    raFractionEqualizeDenominators
    );

  TRemedialAddSet = set of TRemedialAdd;

  {
1234567 - 1234567 =
Voorbeeld:
   8456 -    3271 =  5185
      a -       b =     c

// rsSimpleValues
// 1 digit
1234567 -       7 =
1234567 -      60 =
1234567 -     500 =
1234567 -    4000 =
1234567 -   30000 =
1234567 -  200000 =
1234567 - 1000000 =
// example:
   8456 -    3000 =

// rsSimpleValuesReversed
// same as above, but now reversed: a-c=b

// eindereeks
// rsTrailingValues
1234567 -       7 =
1234567 -      67 =
1234567 -     567 =
1234567 -    4567 =
1234567 -   34567 =
1234567 -  234567 =
// example:
   8456 -     271 =

// rsTrailingValuesReversed
// same as above, but now reversed: a-c=b

// rsSimpleAnswer
// 1 digit answerbased
( 1234567 - 1234560 ) -       7 =
( 1234567 - 1234507 ) -      60 =
( 1234567 - 1234067 ) -     500 =
( 1234567 - 1230567 ) -    4000 =
( 1234567 - 1204567 ) -   30000 =
( 1234567 - 1034567 ) -  200000 =
( 1234567 -  234567 ) - 1000000 =
// vb:
//   8456 -     271 ) -    3000 =
     8185             -    3000 =

// rsSimpleAnswerReversed
// same as above, but now reversed: a-c=b

// rsTrailingAnswerValue
// ending values answerbased
( 1234567 - 1234560 ) -       7 =
( 1234567 - 1234500 ) -      67 =
( 1234567 - 1234000 ) -     567 =
( 1234567 - 1230000 ) -    4567 =
( 1234567 - 1200000 ) -   34567 =
( 1234567 - 1000000 ) -  234567 =
// vb:
//   8456 -    3000 ) -     271 =
     5456 -                 271

// rsTrailingAnswerValueReversed
// same as above, but now reversed: a-c=b

// rsBuildup
// (not used)

  1234567 -       7 =
  1234567 -      60 =
  1234567 -      67 =
  1234567 -     500 =
  1234567 -     507 =
  1234567 -     567 =
  1234567 -    4000 =
  1234567 -    4007 =
  1234567 -    4067 =
  1234567 -    4567 =
  etc...

// rsOnlyReversed
// based on a-c=b
   8456 -    5185 = 3271
   }

type
  TRemedialSubtract = (
    rsSimpleValues,
    rsSimpleValuesReversed,

    rsTrailingValues,
    rsTrailingValuesReversed,
    rsSimpleAnswer,
    rsSimpleAnswerReversed,

    rsTrailingAnswerValue,
    rsTrailingAnswerValueReversed,
    rsProblemReversed,

    rsFractionRemoveRightValue,
    rsFractionMoveToRight,
    rsFractionEqualize
    );

  TRemedialSubtractSet = set of TRemedialSubtract;

  {
   1234 *    1234 =
(also reversed: a*b=b*a)

// rmSimpleValuesBoth
      4 *       4 =
     30 *      30 =
    200 *     200 =
   1000 *    1000 =

// rmSimpleValuesRight
// 1 digit simple b
   1234 *       4 =
   1234 *      30 =
   1234 *     200 =
   1234 *    1000 =

// rmSimpleValuesLeft
// 1 digit simple a
      4 *    1234 =
     30 *    1234 =
    200 *    1234 =
   1000 *    1234 =

// rmEndValuesBoth
      4 *       4 =
     34 *      34 =
    234 *     234 =

// rmEndValuesRight
// ending b
   1234 *       4 =
   1234 *      34 =
   1234 *     234 =
//   1234 *    1234 =

// rmEndValuesLeft
// ending a
      4 *    1234 =
     34 *    1234 =
    234 *    1234 =
//   1234 *    1234 =

rmFractionOnlyFractionBoth
// 3 1/2 * 1 1/4 -> 1/2 * 1/4

rmFractionOnlyFractionA
// 3 1/2 * 1 1/4 -> 1/2 * 1 1/4

rmFractionOnlyFractionB
// 3 1/2 * 1 1/4 -> 3 1/2 * 1/4

rmFractionOnlyFractionRandom
A or B

rmFractionOnlyValueBoth
// 3 1/2 * 1 1/4 -> 1/2 * 1/4

rmFractionOnlyValueA
// 3 1/2 * 1 1/4 -> 1/2 * 1 1/4

rmFractionOnlyValueB
// 3 1/2 * 1 1/4 -> 3 1/2 * 1/4

rmFractionOnlyValueRandom
A or B

rmFractionSimplifyNumerators
// 5 1|2 * 1 3|4 ->  5 1|2 * 1 1|4

rmFractionDenAndNum
// 15 1|7 * 3 1|7 = 106|7 * 22|7 = 106*22|7*7
// -> add 160*22 and 7*7
}

type
  TRemedialMultiply = (
    rmSimpleValuesBoth,
    rmSimpleValuesRight,
    rmSimpleValuesLeft,
    rmSimpleValuesRandom,
    rmEndValuesBoth,
    rmEndValuesRight,
    rmEndValuesLeft,
    rmEndValuesRandom,
    // v4.0.0
    rmFractionOnlyFractionBoth,
    rmFractionOnlyFractionA,
    rmFractionOnlyFractionB,
    rmFractionOnlyFractionRandom,
    rmFractionOnlyValueBoth,
    rmFractionOnlyValueA,
    rmFractionOnlyValueB,
    rmFractionOnlyValueRandom,
    rmFractionSimplifyNumerators,
    rmFractionDenAndNum
    );

  TRemedialMultiplySet = set of TRemedialMultiply;

  {
 7006652 /    1234 =    5678

// rdSimpleValues
// simple answer
   (8*1234)/    1234 =     8
  (70*1234)/    1234 =    70
 (600*1234)/    1234 =   600
(5000*1234)/    1234 =  5000

// rdSimpleValuesReversed
// simple answer reversed
   (4*5678)/    5678 =     4
  (30*5678)/    5678 =    30
 (200*5678)/    5678 =   200
(1000*5678)/    5678 =  1000

// rdEndValues
// ending values
   (8*1234)/    1234 =     8
  (78*1234)/    1234 =    78
 (678*1234)/    1234 =   678

// rdEndValuesReversed
// ending values reversed
   (4*5678)/    5678 =     4
  (34*5678)/    5678 =    34
 (234*5678)/    5678 =   234

// rdSimpleAnswer
// 1 digit answerbased
   (4*5678)/       4 =  5678
  (30*5678)/      30 =  5678
 (200*5678)/     200 =  5678
(1000*5678)/    1000 =  5678

// rdSimpleAnswerReversed
// 1 digit answerbased reversed
   (8*1234)/       8 =  1234
  (70*1234)/      70 =  1234
 (600*1234)/     600 =  1234
(5000*1234)/    5000 =  1234

// rdEndAnswer
// ending values answer based
   (4*5678)/       4 = 5678
  (34*5678)/      34 = 5678
 (234*5678)/     234 = 5678

// rdEndAnswerReversed
// ending values answer based reversed
   (8*1234)/       8 = 1234
  (78*1234)/      78 = 1234
 (678*1234)/     678 = 1234

// 4 1/3 / 1 1/2 = 8 2/3 / 3
rdFractionMoveToA

// 4 1/2 / 1 1/2 = 4 1/2 * 2/3
rdFractionReverse

      15  1| 7 :    3  1| 7 =    4  9|11
       7       x   15       =  105
       7       x    3       =   21
  // 105       +    1       =  106
     106       x    7       =  742
  //  21       +    1       =   22
       7       x   22       =  154
     742       :  154       =    4  9|11
  // 106       :   22       =    4  9|11

// 15 1|7 / 3 1|7 = 106|7 / 22|7 = 106|7 * 7|22
rdFractionMultiplyDenNum
}

type
  TRemedialDivide = (
    rdSimpleValues,
    rdSimpleValuesReversed,
    rdEndValues,
    rdEndValuesReversed,
    rdSimpleAnswer,
    rdSimpleAnswerReversed,
    rdEndAnswer,
    rdEndAnswerReversed,
    // v4.0.0
    rdFractionMoveToA,
    rdFractionReverse,
    rdFractionMultiplyDenNum
    );

  TRemedialDivideSet = set of TRemedialDivide;

const
{NO_FORMATTING>}
  REM_FR_BIT_ADD_VALUESBOTH            = $1;
  REM_FR_BIT_ADD_FRACTIONSBOTH         = $1 shl  1;
  REM_FR_BIT_ADD_FRACTIONSRIGHT        = $1 shl  2;
  REM_FR_BIT_ADD_EQUALIZEDEN           = $1 shl  3;
  REM_FR_BIT_ADD_RESERVED_04           = $1 shl  4;
  REM_FR_BIT_ADD_RESERVED_05           = $1 shl  5;
  REM_FR_BIT_ADD_RESERVED_06           = $1 shl  6;
  REM_FR_BIT_SUBTRACT_REMOVERIGHTVALUE = $1 shl  7;
  REM_FR_BIT_SUBTRACT_MOVETORIGHT      = $1 shl  8;
  REM_FR_BIT_SUBTRACT_EQUALIZE         = $1 shl  9;
  REM_FR_BIT_SUBTRACT_RESERVED_10      = $1 shl 10;
  REM_FR_BIT_SUBTRACT_RESERVED_11      = $1 shl 11;
  REM_FR_BIT_SUBTRACT_RESERVED_12      = $1 shl 12;
  REM_FR_BIT_MULTIPL_ONLYFRACTIONBOTH  = $1 shl 13;
  REM_FR_BIT_MULTIPL_ONLYFRACTIONA     = $1 shl 14;
  REM_FR_BIT_MULTIPL_ONLYFRACTIONB     = $1 shl 15;
  REM_FR_BIT_MULTIPL_ONLYFRACTIONRANDOM= $1 shl 16;
  REM_FR_BIT_MULTIPL_ONLYVALUEBOTH     = $1 shl 18;
  REM_FR_BIT_MULTIPL_ONLYVALUEA        = $1 shl 19;
  REM_FR_BIT_MULTIPL_ONLYVALUEB        = $1 shl 20;
  REM_FR_BIT_MULTIPL_ONLYVALUERANDOM   = $1 shl 21;
  REM_FR_BIT_MULTIPL_SIMPLIFYNUMERATORS= $1 shl 22;
  REM_FR_BIT_MULTIPL_DENANDNUM         = $1 shl 23;
  REM_FR_BIT_MULTIPL_RESERVED_24       = $1 shl 24;
  REM_FR_BIT_MULTIPL_RESERVED_25       = $1 shl 25;
  REM_FR_BIT_MULTIPL_RESERVED_26       = $1 shl 26;
  REM_FR_BIT_DIVISION_MOVETOA          = $1 shl 27;
  REM_FR_BIT_DIVISION_REVERSE          = $1 shl 28;
  REM_FR_BIT_DIVISION_MULTIPLYDENNUM   = $1 shl 29;
  REM_FR_BIT_DIVISION_RESERVED_30      = $1 shl 30;
  REM_FR_BIT_DIVISION_RESERVED_31      = $1 shl 31;
{<NO_FORMATTING}

type
  TRemedialStyle = (
    rsUnknown,
    rsAllProblems,
    rsAfterDifficultProblem,
    rsReserved1,
    rsReserved2
    );

  TCustomRemedialOptions = class(TObject)
  protected
    FOptionApplyRemedialProblems: Boolean;
    FOptionApplyRecursive: Boolean;
    FOptionRemoveLowValues: Boolean;
    FOptionRemoveDuplicates: Boolean;
    FOptionSkipRemedialProblemsAtStartup: Boolean;
    FOptionMaxNumber: Integer;

    FOptionApplyStyle: TRemedialStyle;
    // TODO -cRefactoring: Value of ApplySimpleOptions is never used, remove
    FApplySimpleOptions: Boolean;

    FOptionsAdd: TRemedialAddSet;
    FOptionsSubtract: TRemedialSubtractSet;
    FOptionsMultiply: TRemedialMultiplySet;
    FOptionsDivide: TRemedialDivideSet;
  public
    procedure AfterConstruction; override;

    procedure ResetOptions; virtual;

    procedure CopyFrom(oSource: TCustomRemedialOptions);
  private
    procedure AssignSimpleOptions(
      ApplyRemedialProblems: Boolean;
      Style: TRemedialStyle;
      MaxNumber: Integer);
  public
    procedure AssignOptions(
      ApplyRemedialProblems,
      ApplyRecursive,
      ApplyRemoveLowValues,
      SkipAtStartUp,
      RemoveDoubles: Boolean;
      MaxNumber: Integer;
      Style: TRemedialStyle;

      OptionsAdd: TRemedialAddSet;
      OptionsSubtract: TRemedialSubtractSet;
      OptionsMultiply: TRemedialMultiplySet;
      OptionsDivide: TRemedialDivideSet
      );

    property bOptionApplyRemedialProblems: boolean read FOptionApplyRemedialProblems write FOptionApplyRemedialProblems;
    property bOptionApplyRecursive: boolean read FOptionApplyRecursive write FOptionApplyRecursive;
    property bOptionRemoveLowValues: boolean read FOptionRemoveLowValues;
    property bOptionRemoveDuplicates: boolean read FOptionRemoveDuplicates write FOptionRemoveDuplicates;
    property bOptionSkipRemedialProblemsAtStartup: boolean read FOptionSkipRemedialProblemsAtStartup
      write FOptionSkipRemedialProblemsAtStartup;
    property iOptionMaxNumber: integer read FOptionMaxNumber write FOptionMaxNumber;
    property eOptionApplyStyle: TRemedialStyle read FOptionApplyStyle;

    property bOptionApplySimpleOptions: boolean read FApplySimpleOptions;

    property setOptionsAdd: TRemedialAddSet read FOptionsAdd; // write FOptionsAdd;
    property setOptionsSubtract: TRemedialSubtractSet read FOptionsSubtract; // write FOptionsSubtract;
    property setOptionsMultiply: TRemedialMultiplySet read FOptionsMultiply; // write FOptionsMultiply;
    property setOptionsDivide: TRemedialDivideSet read FOptionsDivide; // write FOptionsDivide;
  end;

const
  DEFAULT_REM_MAXNUMBER = 2;

  DEFAULT_REM_OPTIONS_ADD =
    [
    raSimpleValuesRight,
    raSimpleValuesLeft,
    raEndValuesRight,
    raEndValuesLeft,
    raSimpleAnswerRight,
    raSimpleAnswerLeft,
    raEndAnswerRight,
    raEndAnswerLeft,
    raFractionOnlyFractionsBoth,
    raFractionEqualizeDenominators
    ];

  DEFAULT_REM_OPTIONS_SUBTRACT = [
    rsSimpleValues,
    rsTrailingValues,
    rsSimpleAnswer,
    rsTrailingAnswerValue,
    rsFractionRemoveRightValue,
    rsFractionEqualize
    ];

  DEFAULT_REM_OPTIONS_MULTIPLY = [
    rmSimpleValuesRight,
    rmSimpleValuesLeft,
    rmEndValuesRight,
    rmEndValuesLeft,
    rmFractionOnlyFractionBoth,
    rmFractionOnlyFractionA,
    rmFractionOnlyFractionB,
    rmFractionOnlyValueA,
    rmFractionOnlyValueB,
    rmFractionSimplifyNumerators
    ];

  DEFAULT_REM_OPTIONS_DIVIDE = [
    rdSimpleValues,
    rdEndValues,
    rdSimpleAnswer,
    rdEndAnswer,
    rdFractionMoveToA,
    rdFractionReverse
    ];

implementation

{ TCustomRemedialOptions }

procedure TCustomRemedialOptions.AfterConstruction;
begin
  inherited;

  ResetOptions;
end;

procedure TCustomRemedialOptions.ResetOptions;
begin
  FApplySimpleOptions := True;

  FOptionsAdd := DEFAULT_REM_OPTIONS_ADD;
  FOptionsSubtract := DEFAULT_REM_OPTIONS_SUBTRACT;
  FOptionsMultiply := DEFAULT_REM_OPTIONS_MULTIPLY;
  FOptionsDivide := DEFAULT_REM_OPTIONS_DIVIDE;

  FOptionApplyRemedialProblems := True;
  FOptionApplyRecursive := False;
  FOptionRemoveLowValues := True;
  FOptionRemoveDuplicates := True;
  FOptionSkipRemedialProblemsAtStartup := True; // v3.0.3
  FOptionMaxNumber := DEFAULT_REM_MAXNUMBER;
  FOptionApplyStyle := rsAfterDifficultProblem;

  AssignSimpleOptions(
    FOptionApplyRemedialProblems,
    FOptionApplyStyle,
    FOptionMaxNumber
    );
end;

procedure TCustomRemedialOptions.CopyFrom(oSource: TCustomRemedialOptions);
begin
  Assert(Assigned(oSource));

  if oSource.bOptionApplySimpleOptions then
    AssignSimpleOptions(
      oSource.bOptionApplyRemedialProblems,
      oSource.eOptionApplyStyle,
      oSource.iOptionMaxNumber
      )
  else
    AssignOptions(
      oSource.bOptionApplyRemedialProblems,
      oSource.bOptionApplyRecursive,
      oSource.bOptionRemoveLowValues,
      oSource.bOptionSkipRemedialProblemsAtStartup,
      oSource.bOptionRemoveDuplicates,
      oSource.iOptionMaxNumber,
      oSource.eOptionApplyStyle,

      oSource.setOptionsAdd,
      oSource.setOptionsSubtract,
      oSource.setOptionsMultiply,
      oSource.setOptionsDivide
      );
end;

procedure TCustomRemedialOptions.AssignSimpleOptions(
  ApplyRemedialProblems: Boolean;
  Style: TRemedialStyle;
  MaxNumber: Integer);
begin
  AssignOptions(
    ApplyRemedialProblems,
    False, // recursive
    True, // remove low values
    True, // skip at startup
    True, // remove doubles
    MaxNumber,
    Style,
    DEFAULT_REM_OPTIONS_ADD,
    DEFAULT_REM_OPTIONS_SUBTRACT,
    DEFAULT_REM_OPTIONS_MULTIPLY,
    DEFAULT_REM_OPTIONS_DIVIDE
    );

  FApplySimpleOptions := True;
end;

procedure TCustomRemedialOptions.AssignOptions(
  ApplyRemedialProblems,
  ApplyRecursive,
  ApplyRemoveLowValues,
  SkipAtStartUp,
  RemoveDoubles: Boolean;
  MaxNumber: Integer;
  Style: TRemedialStyle;

  OptionsAdd: TRemedialAddSet;
  OptionsSubtract: TRemedialSubtractSet;
  OptionsMultiply: TRemedialMultiplySet;
  OptionsDivide: TRemedialDivideSet
  );
begin

  FOptionApplyRemedialProblems := ApplyRemedialProblems;
  FOptionApplyRecursive := ApplyRecursive;
  FOptionRemoveLowValues := ApplyRemoveLowValues;
  FOptionSkipRemedialProblemsAtStartup := SkipAtStartUp;
  FOptionRemoveDuplicates := RemoveDoubles;
  FOptionMaxNumber := MaxNumber;
  FOptionApplyStyle := Style;

  FOptionsAdd := OptionsAdd;
  FOptionsSubtract := OptionsSubtract;
  FOptionsMultiply := OptionsMultiply;
  FOptionsDivide := OptionsDivide;

  FApplySimpleOptions := False;
end;

end.
