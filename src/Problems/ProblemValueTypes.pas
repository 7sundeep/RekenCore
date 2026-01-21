unit ProblemValueTypes;

{------------------------------------------------------------------------------+
+-< Original filename: ProblemValueTypes.pas                                   |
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
  SysUtils;

const
  MAX_MULTIPLICATIONTABLE = 10;
  MAX_MULTIPLICATIONTABLE_TOTAL = MAX_MULTIPLICATIONTABLE * MAX_MULTIPLICATIONTABLE;

type
  TProblemTypeOperators = record
    Add: string;
    Subtract: string;
    Multiply: string;
    MultiplyPercentage: string;
    Divide: string;
  end;

  TGetProblemTypeOperatorsEvent = function(): TProblemTypeOperators of object;

const
  DEFAULT_PROBLEMTYPEOPERATORS: TProblemTypeOperators = (
    Add: '+';
    Subtract: '-';
    Multiply: 'x';
    MultiplyPercentage: 'x';
    Divide: ':';
    );

type
  TProblemOperatorsValidation = (
    povOk,
    povEqual,
    povReservedForOtherProblemType,
    povEmpty,
    povTooLong,
    povContainsInvalidChars
    );

type
  TProblemOperatorEnum = (
    ptoAdd,
    ptoSubtract,
    ptoMultiply,
    ptoMultiplyPercentage,
    ptoDivide
    );

type
  TProblemOperatorCommonValue = record
    PrOperator: TProblemOperatorEnum;
    Value: string;
  end;

  TProblemOperatorCommonValues = array[0..8] of TProblemOperatorCommonValue;

{NO_FORMATTING>}
const
  PROBLEM_OPERATORS_COMMON_VALUES: TProblemOperatorCommonValues = (
    (PrOperator: ptoAdd; Value: '+'),
    (PrOperator: ptoSubtract; Value: '-'),
    (PrOperator: ptoMultiply; Value: 'x'),
    (PrOperator: ptoMultiply; Value: '*'),
    (PrOperator: ptoMultiplyPercentage; Value: 'x'),
    (PrOperator: ptoMultiplyPercentage; Value: '*'),
    (PrOperator: ptoDivide; Value: ':'),
    (PrOperator: ptoDivide; Value: '/'),
    (PrOperator: ptoDivide; Value: '÷')
    );
{<NO_FORMATTING}

function FormatCaptionForProblemOperator(const ACaption: string;
  const AOperators: TProblemTypeOperators): string;
function StringReplaceHardcodedOperators(const ACaption: string;
  const ANewOperators: TProblemTypeOperators; const AEscapeInsertedAmpersands: Boolean): string;

{NO_FORMATTING>}
{$IF NOT DECLARED(SysUtils)}
  {$MESSAGE ERROR 'Unit SysUtils must be declared in uses in this unit to check define FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS correctly'}
{$IFEND}

{$IF DECLARED(FormatSettings)}
  // var SysUtils.FormatSettings exists
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
    {$MESSAGE ERROR 'SysUtils.FormatSettings exists, so FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS should be UNdefined'}
  {$ENDIF}
{$ELSE}
  // var SysUtils.FormatSettings does not exist
  {$IFNDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
    {$MESSAGE ERROR 'SysUtils.FormatSettings does not exist, so FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS should be defined'}
  {$ENDIF}
{$IFEND}

{$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  {$IFDEF FPC}
    {$MESSAGE ERROR 'FreePascal/Lazarus already declares a global var FormatSettings. Do not declare this var twice'}
  {$ENDIF}
  {$IFDEF DELPHIXE_UP}
    {$MESSAGE ERROR 'Delphi XE (and higher) already declares a global var FormatSettings. Do not declare this var twice'}
  {$ENDIF}
{$ELSE}
  {$IFDEF BELOW_DELPHIXE}
    {$MESSAGE ERROR 'This Delphi version is <XE (like D7, D2006, D2010 etc) and needs a global var FormatSettings'}
  {$ENDIF}
{$ENDIF}
{<NO_FORMATTING}

{$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
var
  FormatSettings: TFormatSettings;
  {$ENDIF}

function GetShowThousandSeparator: Boolean;

procedure ValidatePvDefinesAndConstants;

procedure SetGlobalVarsFromFormatSettingsWithoutNames(const ASource: TFormatSettings);
procedure SetFormatSettingsToSysLocale;

const
  // Positive currency symbol position format (CurrencyFormat)
  CURRENCYSYMBOL_BEFORE_NOSPACE = 0;
  CURRENCYSYMBOL_BEHIND_NOSPACE = 1;
  CURRENCYSYMBOL_BEFORE_SPACE = 2;
  CURRENCYSYMBOL_BEHIND_SPACE = 3;

const
  DEFAULT_CURRENCYSTRING = '$';
  DEFAULT_CURRENCYDECIMALS = 2;
  DEFAULT_DECIMALSEPARATOR = '.';
  ALTERNATE_DECIMALSEPARATOR = ',';
  DEFAULT_CURRENCYFORMAT = CURRENCYSYMBOL_BEFORE_SPACE;
  DEFAULT_THOUSAND_SEPARATOR = ' ';
  DO_NOT_SHOW_THOUSANDSEPARATOR_VALUE = #0;

const
  // Application consts
  INCLUDE_THOUSAND_SEPARATORS = True;
  INCLUDE_UNITS = False;
  INCLUDE_UNITS_REMEDIAL = False;
  INCLUDE_PDCONTROL_SHOWEDITCURSOR = False;
  INCLUDE_FRACTIONS = True;
  INCLUDE_FRACTIONS_REMEDIAL = True;
  INCLUDE_REMEDIAL_PROBLEMS_BFH = True;
  INCLUDE_EXTRA_REMEDIAL_PROBLEMS = False;
  ENABLE_PDCONTROLS_GROWONLY = True; // this flag only exists to check its avlue automatically in release
  INCLUDE_IMPROPER_FRACTIONS = True;

function CurrencyString: string;
procedure SetCurrencyString(const AValue: string);
function CurrencyDecimals: Byte;
procedure SetCurrencyDecimals(const AValue: Byte);
function CurrencyFormat: Byte;
procedure SetCurrencyFormat(const AValue: Byte);
function DecimalSeparator: Char;
procedure SetDecimalSeparator(const AValue: Char);
function ThousandSeparator: Char;
procedure SetThousandSeparator(const AValue: Char);

implementation

function FormatCaptionForProblemOperator(const ACaption: string;
  const AOperators: TProblemTypeOperators): string;
begin
  try
    Result := Format(ACaption, [AOperators.Add, AOperators.Subtract, AOperators.Multiply,
      AOperators.Divide, AOperators.MultiplyPercentage]);
  except
    Result := ACaption;
  end;
end;

function StringReplaceHardcodedOperators(const ACaption: string;
  const ANewOperators: TProblemTypeOperators; const AEscapeInsertedAmpersands: Boolean): string;
var
  i: Integer;
  OperatorsToInsert: TProblemTypeOperators;
  OperatorDone: array[TProblemOperatorEnum] of boolean;
  j: TProblemOperatorEnum;
  PreviousResult: string;
begin
  Result := ACaption;

  if AEscapeInsertedAmpersands then
  begin
    OperatorsToInsert.Add := StringReplace(ANewOperators.Add, '&', '&&', [rfReplaceAll]);
    OperatorsToInsert.Subtract := StringReplace(ANewOperators.Subtract, '&', '&&', [rfReplaceAll]);
    OperatorsToInsert.Multiply := StringReplace(ANewOperators.Multiply, '&', '&&', [rfReplaceAll]);
    OperatorsToInsert.MultiplyPercentage := StringReplace(ANewOperators.MultiplyPercentage, '&', '&&', [rfReplaceAll]);
    OperatorsToInsert.Divide := StringReplace(ANewOperators.Divide, '&', '&&', [rfReplaceAll]);
  end
  else
    OperatorsToInsert := ANewOperators;

  for j := Low(TProblemOperatorEnum) to High(TProblemOperatorEnum) do
    OperatorDone[j] := False;

  {NO_FORMATTING>}
  for i := Low(PROBLEM_OPERATORS_COMMON_VALUES) to High(PROBLEM_OPERATORS_COMMON_VALUES) do
  begin
    if OperatorDone[PROBLEM_OPERATORS_COMMON_VALUES[i].PrOperator] then
      Continue;

    PreviousResult := Result;
    case PROBLEM_OPERATORS_COMMON_VALUES[i].PrOperator of
      ptoAdd:
        Result := StringReplace(Result, PROBLEM_OPERATORS_COMMON_VALUES[i].Value + ' ', OperatorsToInsert.Add + ' ', [rfReplaceAll]);
      ptoSubtract:
        Result := StringReplace(Result, PROBLEM_OPERATORS_COMMON_VALUES[i].Value + ' ', OperatorsToInsert.Subtract + ' ', [rfReplaceAll]);
      ptoMultiply:
        Result := StringReplace(Result, PROBLEM_OPERATORS_COMMON_VALUES[i].Value + ' ', OperatorsToInsert.Multiply + ' ', [rfReplaceAll]);
      ptoMultiplyPercentage:
        // TODO -cRefactoring: In reality, this code is never called, because the Multiply operator 'wins' - also, this code cannot distinguish between normal multiplication and percentages
        Result := StringReplace(Result, PROBLEM_OPERATORS_COMMON_VALUES[i].Value + ' ', OperatorsToInsert.MultiplyPercentage + ' ', [rfReplaceAll]);
      ptoDivide:
        Result := StringReplace(Result, PROBLEM_OPERATORS_COMMON_VALUES[i].Value + ' ', OperatorsToInsert.Divide + ' ', [rfReplaceAll]);
    else
      Assert(False);
    end;
    case PROBLEM_OPERATORS_COMMON_VALUES[i].PrOperator of
      ptoAdd:
        Result := StringReplace(Result, ' ' + PROBLEM_OPERATORS_COMMON_VALUES[i].Value, ' ' + OperatorsToInsert.Add, [rfReplaceAll]);
      ptoSubtract:
        Result := StringReplace(Result, ' ' + PROBLEM_OPERATORS_COMMON_VALUES[i].Value, ' ' + OperatorsToInsert.Subtract, [rfReplaceAll]);
      ptoMultiply:
        Result := StringReplace(Result, ' ' + PROBLEM_OPERATORS_COMMON_VALUES[i].Value, ' ' + OperatorsToInsert.Multiply, [rfReplaceAll]);
      ptoMultiplyPercentage:
        // TODO -cRefactoring: In reality, this code is never called, because the Multiply operator 'wins' - also, this code cannot distinguish between normal multiplication and percentages
        Result := StringReplace(Result, ' ' + PROBLEM_OPERATORS_COMMON_VALUES[i].Value, ' ' + OperatorsToInsert.MultiplyPercentage, [rfReplaceAll]);
      ptoDivide:
        Result := StringReplace(Result, ' ' + PROBLEM_OPERATORS_COMMON_VALUES[i].Value, ' ' + OperatorsToInsert.Divide, [rfReplaceAll]);
    else
      Assert(False);
    end;

    if not SameText(Result, PreviousResult) then
      OperatorDone[PROBLEM_OPERATORS_COMMON_VALUES[i].PrOperator] := True;
    if OperatorDone[ptoMultiply] then
      OperatorDone[ptoMultiplyPercentage] := True;
  end;
  {<NO_FORMATTING}
end;

function GetShowThousandSeparator: Boolean;
begin
  if INCLUDE_THOUSAND_SEPARATORS then
    Result := ThousandSeparator <> DO_NOT_SHOW_THOUSANDSEPARATOR_VALUE
  else
    Result := False;
end;

procedure ValidatePvDefinesAndConstants;
begin
  Assert(not INCLUDE_UNITS);
  Assert(not INCLUDE_UNITS_REMEDIAL);
  Assert(not INCLUDE_PDCONTROL_SHOWEDITCURSOR);
  Assert(not INCLUDE_EXTRA_REMEDIAL_PROBLEMS);

  Assert(INCLUDE_REMEDIAL_PROBLEMS_BFH);

  // enable in v4.0.0
  Assert(INCLUDE_FRACTIONS);
  Assert(INCLUDE_FRACTIONS_REMEDIAL);

  // enabled in v4.2.0
  Assert(ENABLE_PDCONTROLS_GROWONLY);
  Assert(INCLUDE_IMPROPER_FRACTIONS);

  // enabled in v4.4.0
  Assert(INCLUDE_THOUSAND_SEPARATORS);
end;

procedure SetGlobalVarsFromFormatSettingsWithoutNames(const ASource: TFormatSettings);
begin
  FormatSettings.CurrencyFormat := ASource.CurrencyFormat;
  FormatSettings.NegCurrFormat := ASource.NegCurrFormat;
  FormatSettings.ThousandSeparator := ASource.ThousandSeparator;
  FormatSettings.DecimalSeparator := ASource.DecimalSeparator;
  FormatSettings.CurrencyDecimals := ASource.CurrencyDecimals;
  FormatSettings.DateSeparator := ASource.DateSeparator;
  FormatSettings.TimeSeparator := ASource.TimeSeparator;
  FormatSettings.ListSeparator := ASource.ListSeparator;
  FormatSettings.CurrencyString := ASource.CurrencyString;
  FormatSettings.ShortDateFormat := ASource.ShortDateFormat;
  FormatSettings.LongDateFormat := ASource.LongDateFormat;
  FormatSettings.TimeAMString := ASource.TimeAMString;
  FormatSettings.TimePMString := ASource.TimePMString;
  FormatSettings.ShortTimeFormat := ASource.ShortTimeFormat;
  FormatSettings.LongTimeFormat := ASource.LongTimeFormat;

  FormatSettings.TwoDigitYearCenturyWindow := ASource.TwoDigitYearCenturyWindow;

  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  SysUtils.CurrencyFormat := ASource.CurrencyFormat;
  SysUtils.NegCurrFormat := ASource.NegCurrFormat;
  SysUtils.ThousandSeparator := ASource.ThousandSeparator;
  SysUtils.DecimalSeparator := ASource.DecimalSeparator;
  SysUtils.CurrencyDecimals := ASource.CurrencyDecimals;
  SysUtils.DateSeparator := ASource.DateSeparator;
  SysUtils.TimeSeparator := ASource.TimeSeparator;
  SysUtils.ListSeparator := ASource.ListSeparator;
  SysUtils.CurrencyString := ASource.CurrencyString;
  SysUtils.ShortDateFormat := ASource.ShortDateFormat;
  SysUtils.LongDateFormat := ASource.LongDateFormat;
  SysUtils.TimeAMString := ASource.TimeAMString;
  SysUtils.TimePMString := ASource.TimePMString;
  SysUtils.ShortTimeFormat := ASource.ShortTimeFormat;
  SysUtils.LongTimeFormat := ASource.LongTimeFormat;

  SysUtils.TwoDigitYearCenturyWindow := ASource.TwoDigitYearCenturyWindow;
  {$ENDIF}
end;

procedure SetFormatSettingsToSysLocale;
{$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
var
  I: Integer;
{$ENDIF}
begin
  {$IFDEF WINDOWSCOMPATIBLE}
    {$IFNDEF FPC}
      SysUtils.GetFormatSettings;
    {$ENDIF}
  {$ENDIF}

  {$IFDEF FPC}
    FormatSettings := DefaultFormatSettings;
  {$ENDIF}

  {$IFDEF LINUXCOMPATIBLE}
    {$MESSAGE WARN '[Linux] Format settings use implicit defaults, nothing is updated here'}
  {$ENDIF}

  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
    FormatSettings.CurrencyFormat := SysUtils.CurrencyFormat;
    FormatSettings.NegCurrFormat := SysUtils.NegCurrFormat;
    FormatSettings.ThousandSeparator := SysUtils.ThousandSeparator;
    FormatSettings.DecimalSeparator := SysUtils.DecimalSeparator;
    FormatSettings.CurrencyDecimals := SysUtils.CurrencyDecimals;
    FormatSettings.DateSeparator := SysUtils.DateSeparator;
    FormatSettings.TimeSeparator := SysUtils.TimeSeparator;
    FormatSettings.ListSeparator := SysUtils.ListSeparator;
    FormatSettings.CurrencyString := SysUtils.CurrencyString;
    FormatSettings.ShortDateFormat := SysUtils.ShortDateFormat;
    FormatSettings.LongDateFormat := SysUtils.LongDateFormat;
    FormatSettings.TimeAMString := SysUtils.TimeAMString;
    FormatSettings.TimePMString := SysUtils.TimePMString;
    FormatSettings.ShortTimeFormat := SysUtils.ShortTimeFormat;
    FormatSettings.LongTimeFormat := SysUtils.LongTimeFormat;

    for I := 1 to 12 do
    begin
      FormatSettings.ShortMonthNames[I] := SysUtils.ShortMonthNames[I];
      FormatSettings.LongMonthNames[I] := SysUtils.LongMonthNames[I];
    end;

    for I := 1 to 7 do
    begin
      FormatSettings.ShortDayNames[I] := SysUtils.ShortDayNames[I];
      FormatSettings.LongDayNames[I] := SysUtils.LongDayNames[I];
    end;

    FormatSettings.TwoDigitYearCenturyWindow :=
      SysUtils.TwoDigitYearCenturyWindow;
  {$ENDIF}
end;


function CurrencyString: string;
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  Assert(SysUtils.CurrencyString = FormatSettings.CurrencyString);
  {$ENDIF}

  Result := FormatSettings.CurrencyString;
end;

procedure SetCurrencyString(const AValue: string);
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  SysUtils.CurrencyString := AValue;
  {$ENDIF}

  FormatSettings.CurrencyString := AValue;
end;

function CurrencyDecimals: Byte;
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  Assert(SysUtils.CurrencyDecimals = FormatSettings.CurrencyDecimals);
  {$ENDIF}

  Result := FormatSettings.CurrencyDecimals;
end;

procedure SetCurrencyDecimals(const AValue: Byte);
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  SysUtils.CurrencyDecimals := AValue;
  {$ENDIF}

  FormatSettings.CurrencyDecimals := AValue;
end;

function CurrencyFormat: Byte;
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  Assert(SysUtils.CurrencyFormat = FormatSettings.CurrencyFormat);
  {$ENDIF}

  Result := FormatSettings.CurrencyFormat;
end;

procedure SetCurrencyFormat(const AValue: Byte);
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  SysUtils.CurrencyFormat := AValue;
  {$ENDIF}

  FormatSettings.CurrencyFormat := AValue;
end;

function DecimalSeparator: Char;
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  Assert(SysUtils.DecimalSeparator = FormatSettings.DecimalSeparator);
  {$ENDIF}

  Result := FormatSettings.DecimalSeparator;
end;

procedure SetDecimalSeparator(const AValue: Char);
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  SysUtils.DecimalSeparator := AValue;
  {$ENDIF}

  FormatSettings.DecimalSeparator := AValue;
end;

function ThousandSeparator: Char;
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  Assert(SysUtils.ThousandSeparator = FormatSettings.ThousandSeparator);
  {$ENDIF}

  Result := FormatSettings.ThousandSeparator;
end;

procedure SetThousandSeparator(const AValue: Char);
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  SysUtils.ThousandSeparator := AValue;
  {$ENDIF}

  FormatSettings.ThousandSeparator := AValue;
end;

initialization
  SetFormatSettingsToSysLocale;

end.
