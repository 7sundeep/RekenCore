unit ProblemValueTypes_Tests;

{------------------------------------------------------------------------------+
+-< Original filename: ProblemValueTypes_Tests.pas                             |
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
  Windows,
  SysUtils,
  TestFramework,
  ProblemValueTypes,
  ProblemScenarioClasses;

type
  TProblemValueTypesTests = class(TBaseProblemTestCase)
  private
  published
    procedure FormatCaptionForProblemOperator_ShouldFormatWith_CorrectOperatorArguments;
    procedure FormatCaptionForProblemOperator_ShouldIgnore_BadFormatting;

    procedure StringReplaceHardcodedOperators_ShouldReplace_UsingCustomOperators_1;
    procedure StringReplaceHardcodedOperators_ShouldReplace_UsingCustomOperators_2;
    procedure StringReplaceHardcodedOperators_ShouldReplace_MultipleOperators;
    procedure StringReplaceHardcodedOperators_ShouldHandle_AmpersandsProperly;
    procedure StringReplaceHardcodedOperators_BugFix;
    procedure StringReplaceHardcodedOperators_CannotReplace_MultipleOperatorsOfTheSameProblemType;

    procedure Const_DefaultFormatSettings_Constants;

    procedure SetFormatSettingsToSysLocale_SmokeTest;
    procedure SetGlobalVarsFromFormatSettingsWithoutNames_SmokeTest;

    procedure ProblemValueTypes_GetShowThousandSeparator_ShouldReturnCorrectValue;

    procedure CurrencyString_ShouldGet_Global;
    procedure SetCurrencyString_ShouldSet_Global;
    procedure CurrencyDecimals_ShouldGet_Global;
    procedure SetCurrencyDecimals_ShouldSet_Global;
    procedure CurrencyFormat_ShouldGet_Global;
    procedure SetCurrencyFormat_ShouldSet_Global;
    procedure DecimalSeparator_ShouldGet_Global;
    procedure SetDecimalSeparator_ShouldSet_Global;
    procedure ThousandSeparator_ShouldGet_Global;
    procedure SetThousandSeparator_ShouldSet_Global;
  end;

  TProblemValueTypesInitializationTests = class(TTestCase)
  published
    procedure FormatSettings_IsInitialized_And_IsPopulated;
  end;

implementation

procedure TProblemValueTypesTests.Const_DefaultFormatSettings_Constants;
begin
  // literals check
  CheckEquals(10, MAX_MULTIPLICATIONTABLE);
  CheckEquals(100, MAX_MULTIPLICATIONTABLE_TOTAL);

  CheckEquals(0, CURRENCYSYMBOL_BEFORE_NOSPACE);
  CheckEquals(1, CURRENCYSYMBOL_BEHIND_NOSPACE);
  CheckEquals(2, CURRENCYSYMBOL_BEFORE_SPACE);
  CheckEquals(3, CURRENCYSYMBOL_BEHIND_SPACE);

  CheckEquals('$', DEFAULT_CURRENCYSTRING);
  CheckEquals(2, DEFAULT_CURRENCYDECIMALS);
  CheckEquals('.', DEFAULT_DECIMALSEPARATOR);
  CheckEquals(',', ALTERNATE_DECIMALSEPARATOR);
  CheckNotEquals(DEFAULT_DECIMALSEPARATOR, ALTERNATE_DECIMALSEPARATOR);
  CheckEquals(CURRENCYSYMBOL_BEFORE_SPACE, DEFAULT_CURRENCYFORMAT);
  CheckEquals(#0, DO_NOT_SHOW_THOUSANDSEPARATOR_VALUE);
end;

procedure TProblemValueTypesTests.FormatCaptionForProblemOperator_ShouldFormatWith_CorrectOperatorArguments;
const
  NORMAL_OPERATORS: TProblemTypeOperators = (
    Add: '+';
    Subtract: '-';
    Multiply: '*';
    MultiplyPercentage: '*';
    Divide: '/';
  );
begin
  CheckEquals('1 + 1 =', FormatCaptionForProblemOperator('1 %0:s 1 =', NORMAL_OPERATORS));
  CheckEquals('2 - 1 =', FormatCaptionForProblemOperator('2 %1:s 1 =', NORMAL_OPERATORS));
  CheckEquals('2 * 1 =', FormatCaptionForProblemOperator('2 %2:s 1 =', NORMAL_OPERATORS));
  CheckEquals('2 / 1 =', FormatCaptionForProblemOperator('2 %3:s 1 =', NORMAL_OPERATORS));
  // 2%% escapes percentage-symbol (%) because Format does not like single %
  CheckEquals('2% * 1 =', FormatCaptionForProblemOperator('2%% %4:s 1 =', NORMAL_OPERATORS));

  CheckEquals('+ - * / *', FormatCaptionForProblemOperator('%0:s %1:s %2:s %3:s %4:s', NORMAL_OPERATORS));
end;

procedure TProblemValueTypesTests.FormatCaptionForProblemOperator_ShouldIgnore_BadFormatting;
const
  NORMAL_OPERATORS: TProblemTypeOperators = (
    Add: '+';
    Subtract: '-';
    Multiply: '*';
    MultiplyPercentage: '*';
    Divide: '/';
  );
const
  BAD_STRING = ' %0:s Format() function cannot % parse this string % so correct arguments are not parsed %1:s';
  // Format: %[Index:][-][Width][.Precision]Type
  TYPO_IN_ARGUMENT = 'Correct index argument: %1:s Bad index but correct as width argument: %:0s Bad argument (out-of-bound): %6:s';
  LOTS_OF_ARGUMENTS = '%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s';
  GARBAGE_TOTALE = '%d1:0%d%1:0%d1:3d%d3:2:%4s:%d%s6:%7s';
begin
  // double percentages should be parsed to single percentage by Format() function
  CheckEquals('% % %', FormatCaptionForProblemOperator('%% %% %%', NORMAL_OPERATORS));

  {$IFDEF BELOW_DELPHIXE}
  // single percentages fail, but no exception should be raised
  ExpectedException := nil;
  CheckEquals(BAD_STRING, FormatCaptionForProblemOperator(BAD_STRING, NORMAL_OPERATORS));
  {$ELSE}
  // Newer versions of Delphi can parse BAD_STRING
  // So call the function, but dont compare outcome, no exception should be raised
  FormatCaptionForProblemOperator(BAD_STRING, NORMAL_OPERATORS);
  {$ENDIF}

  // typo: nothing will be parsed, but still no exception
  CheckEquals(TYPO_IN_ARGUMENT, FormatCaptionForProblemOperator(TYPO_IN_ARGUMENT, NORMAL_OPERATORS));
  CheckEquals(LOTS_OF_ARGUMENTS, FormatCaptionForProblemOperator(LOTS_OF_ARGUMENTS, NORMAL_OPERATORS));
  CheckEquals(GARBAGE_TOTALE, FormatCaptionForProblemOperator(GARBAGE_TOTALE, NORMAL_OPERATORS));
end;

procedure TProblemValueTypesTests.SetFormatSettingsToSysLocale_SmokeTest;
begin
  // pre-requisite
  Assert(FormatSettings.CurrencyString <> 'A');
  Assert(FormatSettings.DecimalSeparator <> 'B');
  Assert(FormatSettings.ThousandSeparator <> 'C');
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  Assert(SysUtils.CurrencyString <> 'A');
  Assert(SysUtils.DecimalSeparator <> 'B');
  Assert(SysUtils.ThousandSeparator <> 'C');
  {$ENDIF}

  FormatSettings.CurrencyString := 'A';
  FormatSettings.DecimalSeparator := 'B';
  FormatSettings.ThousandSeparator := 'C';
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  SysUtils.CurrencyString := 'A';
  SysUtils.DecimalSeparator := 'B';
  SysUtils.ThousandSeparator := 'C';
  {$ENDIF}

  CheckEquals('A', FormatSettings.CurrencyString);
  CheckEquals('B', FormatSettings.DecimalSeparator);
  CheckEquals('C', FormatSettings.ThousandSeparator);
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  CheckEquals('A', SysUtils.CurrencyString);
  CheckEquals('B', SysUtils.DecimalSeparator);
  CheckEquals('C', SysUtils.ThousandSeparator);
  {$ENDIF}

  // test
  SetFormatSettingsToSysLocale;

  CheckNotEquals('A', FormatSettings.CurrencyString);
  CheckNotEquals('B', FormatSettings.DecimalSeparator);
  CheckNotEquals('C', FormatSettings.ThousandSeparator);

  CheckFalse(FormatSettings.DecimalSeparator = FormatSettings.ThousandSeparator);

  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  CheckNotEquals('A', SysUtils.CurrencyString);
  CheckNotEquals('B', SysUtils.DecimalSeparator);
  CheckNotEquals('C', SysUtils.ThousandSeparator);

  CheckFalse(SysUtils.DecimalSeparator = SysUtils.ThousandSeparator);
  {$ENDIF}
end;

procedure TProblemValueTypesTests.SetGlobalVarsFromFormatSettingsWithoutNames_SmokeTest;
var
  NewFormatSettings: TFormatSettings;
begin
  NewFormatSettings := FormatSettings;
  Assert(@NewFormatSettings <> @FormatSettings);
  
  NewFormatSettings.ShortDateFormat := 'xyzstub';
  NewFormatSettings.LongDayNames[1] := 'OtherLongNameForMondayxzy';
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  CheckEquals(FormatSettings.LongDayNames[1], SysUtils.LongDayNames[1]);
  {$ENDIF}

  CheckNotEquals('xyzstub', FormatSettings.ShortDateFormat);
  CheckNotEquals('OtherLongNameForMondayxzy', FormatSettings.LongDayNames[1]);
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  CheckNotEquals('xyzstub', SysUtils.ShortDateFormat);
  CheckNotEquals('OtherLongNameForMondayxzy', SysUtils.LongDayNames[1]);
  {$ENDIF}

  SetGlobalVarsFromFormatSettingsWithoutNames(NewFormatSettings);

  // should be changed
  CheckEquals('xyzstub', FormatSettings.ShortDateFormat);
  // should not be changed
  CheckNotEquals('OtherLongNameForMondayxzy', FormatSettings.LongDayNames[1]);

  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  CheckEquals('xyzstub', SysUtils.ShortDateFormat);
  CheckNotEquals('OtherLongNameForMondayxzy', SysUtils.LongDayNames[1]);

  CheckEquals(FormatSettings.LongDayNames[1], SysUtils.LongDayNames[1]);
  {$ENDIF}

  Assert(Self is TBaseProblemTestCase, 'FormatSettings must be restored by TestSuite');
end;

procedure TProblemValueTypesTests.ProblemValueTypes_GetShowThousandSeparator_ShouldReturnCorrectValue;
begin
  Assert(DO_NOT_SHOW_THOUSANDSEPARATOR_VALUE = #0);

  Assert(ThousandSeparator <> DO_NOT_SHOW_THOUSANDSEPARATOR_VALUE);
  if INCLUDE_THOUSAND_SEPARATORS then
    CheckTrue(GetShowThousandSeparator)
  else
    CheckFalse(GetShowThousandSeparator);

  SetThousandSeparator('.');
  if INCLUDE_THOUSAND_SEPARATORS then
    CheckTrue(GetShowThousandSeparator)
  else
    CheckFalse(GetShowThousandSeparator);

  SetThousandSeparator(',');
  if INCLUDE_THOUSAND_SEPARATORS then
    CheckTrue(GetShowThousandSeparator)
  else
    CheckFalse(GetShowThousandSeparator);

  SetThousandSeparator(' ');
  if INCLUDE_THOUSAND_SEPARATORS then
    CheckTrue(GetShowThousandSeparator)
  else
    CheckFalse(GetShowThousandSeparator);

  SetThousandSeparator(DO_NOT_SHOW_THOUSANDSEPARATOR_VALUE);
  if INCLUDE_THOUSAND_SEPARATORS then
    CheckFalse(GetShowThousandSeparator)
  else
    CheckFalse(GetShowThousandSeparator);

  Assert(Self is TBaseProblemTestCase, 'ThousandSeparator must be restored by TestSuite');
end;

procedure TProblemValueTypesTests.CurrencyString_ShouldGet_Global;
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  SysUtils.CurrencyString := 'xyz';
  {$ENDIF}
  FormatSettings.CurrencyString := 'xyz';

  CheckEquals('xyz', ProblemValueTypes.CurrencyString);

  Assert(Self is TBaseProblemTestCase, 'CurrencyString must be restored by TestSuite');

  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  // check error situation
  FormatSettings.CurrencyString := 'abc';
  CheckEquals('xyz', SysUtils.CurrencyString);

  CheckEquals('abc', FormatSettings.CurrencyString);

  ExpectedException := EAssertionFailed;
  CheckNotEquals('expectedtofail', ProblemValueTypes.CurrencyString);

  CheckTrue(False, 'Expected exception not raised');
  {$ENDIF}
end;

procedure TProblemValueTypesTests.SetCurrencyString_ShouldSet_Global;
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  Assert(SysUtils.CurrencyString <> 'xyz');
  {$ENDIF}
  Assert(FormatSettings.CurrencyString <> 'xyz');

  ProblemValueTypes.SetCurrencyString('xyz');

  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  CheckEquals('xyz', SysUtils.CurrencyString);
  {$ENDIF}

  CheckEquals('xyz', FormatSettings.CurrencyString);

  Assert(Self is TBaseProblemTestCase, 'CurrencyString must be restored by TestSuite');
end;

procedure TProblemValueTypesTests.CurrencyDecimals_ShouldGet_Global;
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  SysUtils.CurrencyDecimals := 5;
  {$ENDIF}
  FormatSettings.CurrencyDecimals := 5;

  CheckEquals(5, ProblemValueTypes.CurrencyDecimals);

  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');

  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  // check error situation
  FormatSettings.CurrencyDecimals := 3;
  CheckEquals(5, SysUtils.CurrencyDecimals);
  CheckEquals(3, FormatSettings.CurrencyDecimals);

  ExpectedException := EAssertionFailed;
  CheckNotEquals(123, ProblemValueTypes.CurrencyDecimals);

  CheckTrue(False, 'Expected exception not raised');
  {$ENDIF}
end;

procedure TProblemValueTypesTests.SetCurrencyDecimals_ShouldSet_Global;
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  SysUtils.CurrencyDecimals := 3;
  {$ENDIF}
  FormatSettings.CurrencyDecimals := 3;

  // test
  ProblemValueTypes.SetCurrencyDecimals(5);

  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  CheckEquals(5, SysUtils.CurrencyDecimals);
  {$ENDIF}

  CheckEquals(5, FormatSettings.CurrencyDecimals);

  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
end;

procedure TProblemValueTypesTests.CurrencyFormat_ShouldGet_Global;
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  SysUtils.CurrencyFormat := 5;
  {$ENDIF}
  FormatSettings.CurrencyFormat := 5;

  CheckEquals(5, ProblemValueTypes.CurrencyFormat);

  Assert(Self is TBaseProblemTestCase, 'CurrencyFormat must be restored by TestSuite');

  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  // check error situation
  FormatSettings.CurrencyFormat := 3;
  CheckEquals(5, SysUtils.CurrencyFormat);
  CheckEquals(3, FormatSettings.CurrencyFormat);

  ExpectedException := EAssertionFailed;
  CheckNotEquals(123, ProblemValueTypes.CurrencyFormat);

  CheckTrue(False, 'Expected exception not raised');
  {$ENDIF}
end;

procedure TProblemValueTypesTests.SetCurrencyFormat_ShouldSet_Global;
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  SysUtils.CurrencyFormat := 3;
  {$ENDIF}
  FormatSettings.CurrencyFormat := 3;

  // test
  ProblemValueTypes.SetCurrencyFormat(5);

  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  CheckEquals(5, SysUtils.CurrencyFormat);
  {$ENDIF}

  CheckEquals(5, FormatSettings.CurrencyFormat);

  Assert(Self is TBaseProblemTestCase, 'CurrencyFormat must be restored by TestSuite');
end;

procedure TProblemValueTypesTests.DecimalSeparator_ShouldGet_Global;
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  SysUtils.DecimalSeparator := 'x';
  {$ENDIF}
  FormatSettings.DecimalSeparator := 'x';

  CheckEquals('x', ProblemValueTypes.DecimalSeparator);

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');

  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  // check error situation
  FormatSettings.DecimalSeparator := 'z';
  CheckEquals('x', SysUtils.DecimalSeparator);

  CheckEquals('z', FormatSettings.DecimalSeparator);

  ExpectedException := EAssertionFailed;
  CheckNotEquals('expectedtofail', ProblemValueTypes.DecimalSeparator);

  CheckTrue(False, 'Expected exception not raised');
  {$ENDIF}
end;

procedure TProblemValueTypesTests.SetDecimalSeparator_ShouldSet_Global;
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  Assert(SysUtils.DecimalSeparator <> 'x');
  {$ENDIF}
  Assert(FormatSettings.DecimalSeparator <> 'x');

  ProblemValueTypes.SetDecimalSeparator('x');

  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  CheckEquals('x', SysUtils.DecimalSeparator);
  {$ENDIF}

  CheckEquals('x', FormatSettings.DecimalSeparator);

  Assert(Self is TBaseProblemTestCase, 'DecimalSeparator must be restored by TestSuite');
end;

procedure TProblemValueTypesTests.ThousandSeparator_ShouldGet_Global;
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  SysUtils.ThousandSeparator := 'x';
  {$ENDIF}
  FormatSettings.ThousandSeparator := 'x';

  CheckEquals('x', ProblemValueTypes.ThousandSeparator);

  Assert(Self is TBaseProblemTestCase, 'ThousandSeparator must be restored by TestSuite');

  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  // check error situation
  FormatSettings.ThousandSeparator := 'z';
  CheckEquals('x', SysUtils.ThousandSeparator);

  CheckEquals('z', FormatSettings.ThousandSeparator);

  ExpectedException := EAssertionFailed;
  CheckNotEquals('expectedtofail', ProblemValueTypes.ThousandSeparator);

  CheckTrue(False, 'Expected exception not raised');
  {$ENDIF}
end;

procedure TProblemValueTypesTests.SetThousandSeparator_ShouldSet_Global;
begin
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  Assert(SysUtils.ThousandSeparator <> 'x');
  {$ENDIF}
  Assert(FormatSettings.ThousandSeparator <> 'x');

  ProblemValueTypes.SetThousandSeparator('x');

  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  CheckEquals('x', SysUtils.ThousandSeparator);
  {$ENDIF}

  CheckEquals('x', FormatSettings.ThousandSeparator);

  Assert(Self is TBaseProblemTestCase, 'ThousandSeparator must be restored by TestSuite');
end;

procedure TProblemValueTypesTests.StringReplaceHardcodedOperators_ShouldReplace_UsingCustomOperators_1;
const
  TEXT_OPERATORS: TProblemTypeOperators = (
    Add: 'plus';
    Subtract: 'minus';
    Multiply: 'times';
    MultiplyPercentage: 'coveredbymultiiply'; // typo on purpose
    Divide: 'division';
  );
  STUB_BASIC_CAPTIONS: array[0..8] of string = (
    'Add +',
    'Subtract -',
    'Multiply x',
    'Multiply *',
    'MultiplyPerc x',
    'MultiplyPerc *',
    'Divide :',
    'Divide /',
    'Divide ÷'
  );
  EXPECTED_CONVERTED_CAPTIONS: array[0..8] of string = (
    'Add plus',
    'Subtract minus',
    'Multiply times',
    'Multiply times',
    'MultiplyPerc times',
    'MultiplyPerc times',
    'Divide division',
    'Divide division',
    'Divide division'
  );
var
  i: Integer;
begin
  for i := Low(STUB_BASIC_CAPTIONS) to High(STUB_BASIC_CAPTIONS) do
  begin
    CheckEquals(EXPECTED_CONVERTED_CAPTIONS[i], StringReplaceHardcodedOperators(STUB_BASIC_CAPTIONS[i], TEXT_OPERATORS, {AEscapeInsertedAmpersands=}False), STUB_BASIC_CAPTIONS[i]);
    CheckEquals(EXPECTED_CONVERTED_CAPTIONS[i], StringReplaceHardcodedOperators(STUB_BASIC_CAPTIONS[i], TEXT_OPERATORS, {AEscapeInsertedAmpersands=}True), STUB_BASIC_CAPTIONS[i]);
  end;
end;

procedure TProblemValueTypesTests.StringReplaceHardcodedOperators_ShouldReplace_UsingCustomOperators_2;
const
  ALTERNATIVE_OPERATORS: TProblemTypeOperators = (
    Add: '&';
    Subtract: '_';
    Multiply: '*';
    MultiplyPercentage: '*';
    Divide: '/';
  );
  STUB_BASIC_CAPTIONS: array[0..8] of string = (
    'Add +',
    'Sub&tract -',
    '&Multiply x',
    'Multiply *',
    'MultiplyPerc x',
    'MultiplyPerc *',
    'Divide :',
    'Divide /',
    'Divide ÷'
  );
  EXPECTED_CONVERTED_CAPTIONS: array[0..8] of string = (
    'Add &',
    'Sub&tract _',
    '&Multiply *',
    'Multiply *',
    'MultiplyPerc *',
    'MultiplyPerc *',
    'Divide /',
    'Divide /',
    'Divide /'
  );
  EXPECTED_CONVERTED_CAPTIONS_AMPERSANDPROTECT: array[0..8] of string = (
    'Add &&',
    'Sub&tract _',  // <- Ampersand in caption should not be escaped, only ampersands in inserted operators should be escaped
    '&Multiply *',
    'Multiply *',
    'MultiplyPerc *',
    'MultiplyPerc *',
    'Divide /',
    'Divide /',
    'Divide /'
  );
var
  i: Integer;
begin
  for i := Low(STUB_BASIC_CAPTIONS) to High(STUB_BASIC_CAPTIONS) do
  begin
    CheckEquals(EXPECTED_CONVERTED_CAPTIONS[i], StringReplaceHardcodedOperators(STUB_BASIC_CAPTIONS[i], ALTERNATIVE_OPERATORS, {AEscapeInsertedAmpersands=}False), STUB_BASIC_CAPTIONS[i]);

    CheckEquals(EXPECTED_CONVERTED_CAPTIONS_AMPERSANDPROTECT[i], StringReplaceHardcodedOperators(STUB_BASIC_CAPTIONS[i], ALTERNATIVE_OPERATORS, {AEscapeInsertedAmpersands=}True), STUB_BASIC_CAPTIONS[i]);
  end;
end;

procedure TProblemValueTypesTests.StringReplaceHardcodedOperators_ShouldHandle_AmpersandsProperly;
const
  ALTERNATIVE_OPERATORS: TProblemTypeOperators = (
    Add: '&ab&cd&';
    Subtract: '&_';
    Multiply: '&*';
    MultiplyPercentage: '&*';
    Divide: '&/';
  );
  STUB_BASIC_CAPTIONS: array[0..8] of string = (
    '&Add +',
    'Sub&tract -',
    'Multiply x',
    'Multiply *',
    'MultiplyPerc x',
    'MultiplyPerc *',
    'Divide :',
    'Divide /',
    'Divide ÷'
  );
  EXPECTED_CONVERTED_CAPTIONS: array[0..8] of string = (
    '&Add &ab&cd&',
    'Sub&tract &_',
    'Multiply &*',
    'Multiply &*',
    'MultiplyPerc &*',
    'MultiplyPerc &*',
    'Divide &/',
    'Divide &/',
    'Divide &/'
  );
  EXPECTED_CONVERTED_CAPTIONS_AMPERSANDPROTECT: array[0..8] of string = (
    '&Add &&ab&&cd&&',
    'Sub&tract &&_',
    'Multiply &&*',
    'Multiply &&*',
    'MultiplyPerc &&*',
    'MultiplyPerc &&*',
    'Divide &&/',
    'Divide &&/',
    'Divide &&/'
  );
var
  i: Integer;
begin
  for i := Low(STUB_BASIC_CAPTIONS) to High(STUB_BASIC_CAPTIONS) do
  begin
    CheckEquals(EXPECTED_CONVERTED_CAPTIONS[i], StringReplaceHardcodedOperators(STUB_BASIC_CAPTIONS[i], ALTERNATIVE_OPERATORS, {AEscapeInsertedAmpersands=}False), STUB_BASIC_CAPTIONS[i]);
    CheckEquals(EXPECTED_CONVERTED_CAPTIONS_AMPERSANDPROTECT[i], StringReplaceHardcodedOperators(STUB_BASIC_CAPTIONS[i], ALTERNATIVE_OPERATORS, {AEscapeInsertedAmpersands=}True), STUB_BASIC_CAPTIONS[i]);
  end;
end;

procedure TProblemValueTypesTests.StringReplaceHardcodedOperators_ShouldReplace_MultipleOperators;
const
  TEXT_OPERATORS: TProblemTypeOperators = (
    Add: 'plus';
    Subtract: 'minus';
    Multiply: 'times';
    MultiplyPercentage: 'coveredbymultiiply'; // typo on purpose
    Divide: 'division';
  );
begin
  // operators without separating spaces are not converted
  CheckEquals(
    'plusminustimesdivision',
    StringReplaceHardcodedOperators('plusminustimesdivision', TEXT_OPERATORS, {AEscapeInsertedAmpersands=}False)
    );
  CheckEquals(
    'timesminusdivisionplus',
    StringReplaceHardcodedOperators('timesminusdivisionplus', TEXT_OPERATORS, {AEscapeInsertedAmpersands=}False)
    );

  // operators with separating spaces are converted
  CheckEquals(
    'plus minus times division',
    StringReplaceHardcodedOperators('+ - * ÷', TEXT_OPERATORS, {AEscapeInsertedAmpersands=}False)
    );
  CheckEquals(
    'minus times division plus',
    StringReplaceHardcodedOperators('- x ÷ +', TEXT_OPERATORS, {AEscapeInsertedAmpersands=}False)
    );
  CheckEquals(
    'plus plus plus plus',
    StringReplaceHardcodedOperators('+ + + +', TEXT_OPERATORS, {AEscapeInsertedAmpersands=}False)
    );

  // Text should not be converted
  CheckEquals(
    'An extra check to show that text is not converted, but operators plus minus times division are.',
    StringReplaceHardcodedOperators('An extra check to show that text is not converted, but operators + - x : are.', TEXT_OPERATORS, {AEscapeInsertedAmpersands=}False)
    );

  // too bad about the semicolon, it is in reality not needed to convert this correctly
  CheckEquals(
    'Text is as followsdivision plus minus times division.',
    StringReplaceHardcodedOperators('Text is as follows: + - x :.', TEXT_OPERATORS, {AEscapeInsertedAmpersands=}False)
    );
end;

procedure TProblemValueTypesTests.StringReplaceHardcodedOperators_BugFix;
const
  ALTERNATIVE_OPERATORS: TProblemTypeOperators = (
    Add: '+++';
    Subtract: '---';
    Multiply: '***';
    MultiplyPercentage: '***';
    Divide: '///';
  );
begin
  CheckEquals(
    '*** &Multiplication',
    StringReplaceHardcodedOperators('x &Multiplication', ALTERNATIVE_OPERATORS, {AEscapeInsertedAmpersands=}False)
    );
end;

procedure TProblemValueTypesTests.StringReplaceHardcodedOperators_CannotReplace_MultipleOperatorsOfTheSameProblemType;
const
  TEXT_OPERATORS: TProblemTypeOperators = (
    Add: 'plus';
    Subtract: 'minus';
    Multiply: 'times';
    MultiplyPercentage: 'coveredbymultiiply'; // typo on purpose
    Divide: 'division';
  );
begin
  // not necessarily a bug if this test fails
  CheckEquals(
    'plus minus times * division / ÷',
    StringReplaceHardcodedOperators('+ - x * : / ÷', TEXT_OPERATORS, {AEscapeInsertedAmpersands=}False),
    'Only one operator of a particular problemtype can be converted now. This test catches if this behaviour was changed. Not necessarily a bug'
    );
end;

{ TProblemValueTypesInitializationTests }

procedure TProblemValueTypesInitializationTests.FormatSettings_IsInitialized_And_IsPopulated;
var
  DefaultLCID: Integer;
begin
  // do NOT change FormatSettings here!

  // basic check to see if FormatSettings uses sensible values
  CheckNotEquals('', FormatSettings.CurrencyString);
  CheckNotEquals('', FormatSettings.DecimalSeparator);
  CheckNotEquals('', FormatSettings.ThousandSeparator);
  CheckFalse(FormatSettings.DecimalSeparator = FormatSettings.ThousandSeparator);

  CheckNotEquals('', FormatSettings.ThousandSeparator);

  // These chack are not waterproof, but better than nothing
  DefaultLCID := GetThreadLocale;
  CheckEquals(GetLocaleStr(DefaultLCID, LOCALE_SCURRENCY, ''), FormatSettings.CurrencyString);
  CheckEquals(GetLocaleChar(DefaultLCID, LOCALE_STHOUSAND, ','), FormatSettings.ThousandSeparator);
  CheckEquals(GetLocaleChar(DefaultLCID, LOCALE_SDECIMAL, '.'), FormatSettings.DecimalSeparator);

  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  CheckEquals(SysUtils.CurrencyString, FormatSettings.CurrencyString);
  CheckEquals(SysUtils.DecimalSeparator, FormatSettings.DecimalSeparator);
  CheckEquals(SysUtils.ThousandSeparator, FormatSettings.ThousandSeparator);
  {$ENDIF}
  
  // compile-check only: the lines below should compile
  {$IFDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
  CheckNotEquals('', ProblemValueTypes.FormatSettings.CurrencyString);
  CheckNotEquals('', SysUtils.CurrencyString);
  {$ELSE}
  CheckNotEquals('', SysUtils.FormatSettings.CurrencyString);
  {$ENDIF}

  Assert(not (TTestCase(Self) is TBaseProblemTestCase), 'Test original FormatSettings');
end;

initialization
  TestFramework.RegisterTest('Problems', TProblemValueTypesTests.Suite);
  TestFramework.RegisterTest('Problems', TProblemValueTypesInitializationTests.Suite);

end.
