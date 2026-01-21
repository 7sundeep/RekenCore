unit ProblemDisplayControls_Tests;

{------------------------------------------------------------------------------+
+-< Original filename: ProblemDisplayControls_Tests.pas                        |
|   Original project: RekenTest 4.4                                            |
|   Release date: 22-Feb-2021                                                  |
|   (c) Copyright 2002-2016 by Hendrik Jan Runhaar. All rights reserved.     >-+
|                                                                              |
+-< This Source Code Form is subject to the terms of the                       |
|   Mozilla Public License, v. 2.0. If a copy of the MPL was not distributed   |
|   with this file, You can obtain one at https://mozilla.org/MPL/2.0/       >-+
+------------------------------------------------------------------------------}

{$I ..\RtDefines.inc}

{$IFNDEF IS_UNITTEST}{$MESSAGE ERROR 'Only for unittests'}{$ENDIF}

interface

uses
  Windows,
  SysUtils,
  Graphics,
  Forms,
  StdCtrls,
  TestFrameWork,
  ProblemValueClasses,
  ProblemDisplayControls,
  ProblemScenarioClasses,
  ProblemValueTypes;

type
  TDisplayProblemValueTests = class(TBaseProblemTestCase)
  private
    procedure ProcessSessionKeyLeftToRight_ShouldReturn_SameValue(const AAnswer: TProblemValue);
  published
    procedure Consts_Tests;
    procedure Test_ProcessSessionKeyLeftToRight;
    procedure Bugfix_ProcessSessionKeyLeftToRight_CurrencyString;
    procedure GetProblemValueTextEditorStyle_SmokeTest;

  end;

  TCustomDisplayControlCracker = class(TCustomDisplayControl)
  protected
    function GetDisplayTrailingDecimalSep: Boolean; override;
  end;

  TBaseDisplayControlsTests = class(TBaseProblemTestCase)
  protected
    FParentForm: TForm;
    FNormalFont: TFont;
    FSmallerFont: TFont;
  public
    procedure SetUp; override;
    procedure TearDown; override;
  end;

  TCustomDisplayControlTests = class(TBaseDisplayControlsTests)
  private
    FControlSUT: TCustomDisplayControlCracker;
  public
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure CalculateMinSizeForEditValue_BackwardCompatibility_SmokeTest;
    procedure SetLabelCaptionAndRefresh_ShouldSet_Caption;
  end;

  TProblemValueDispayControlCracker = class(TProblemValueDispayControl)
  end;

  TProblemValueDispayControlTests = class(TBaseDisplayControlsTests)
  private
    FControlSUT: TProblemValueDispayControlCracker;
  public
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure AssignDisplayValue_CodeRunner;
  end;

  TProblemValueDispayControlsTests = class(TBaseDisplayControlsTests)
  end;

const
  // Arial 10pts and Arial 8 pts
  EXPECTED_MINSIZEFOREDITVALUE_V430_SMALL: array[TProblemScenario] of Integer = (
    21,
    21,
    21,
    21,
    64,
    32,
    64,
    25,
    28,
    50,
    50,
    41,
    41,
    41,
    47,
    85,
    47,
    41,
    41,
    50,
    41
    );

  // Arial 48pts and Arial 36pts
  EXPECTED_MINSIZEFOREDITVALUE_V430_LARGE: array[TProblemScenario] of Integer = (
    108,
    108,
    108,
    108,
    324,
    162,
    324,
    126,
    144,
    252,
    252,
    197,
    197,
    197,
    224,
    413,
    224,
    197,
    197,
    252,
    197
    );

implementation

{ TCustomDisplayControlCracker }

function TCustomDisplayControlCracker.GetDisplayTrailingDecimalSep: Boolean;
begin
  Result := False;
end;

{ TDisplayProblemValueTests }

procedure TDisplayProblemValueTests.ProcessSessionKeyLeftToRight_ShouldReturn_SameValue(const AAnswer: TProblemValue);
var
  DisplayProblemValueSUT: TDisplayProblemValue;
  TypedAnswer: string;
  i: Integer;
begin
  DisplayProblemValueSUT := TDisplayProblemValue.Create;
  try
    TypedAnswer := AAnswer.GetProblemValueText([]);
    DisplayProblemValueSUT.eStyle := AAnswer.eStyle;
    if AAnswer.eStyle = vsMoney then
      DisplayProblemValueSUT.iDecimals := 0
    else
      Assert(DisplayProblemValueSUT.iDecimals = 0);

    Assert(TypedAnswer <> '');

    // simulate typing AAnswer into DisplayProblemValueSUT
    if (AAnswer.eStyle <> vsFraction) and (AAnswer.eStyle <> vsUnit) then
      for i := 1 to Length(TypedAnswer) do
        case TypedAnswer[i] of
          '0': DisplayProblemValueSUT.ProcessSessionKeyLeftToRight(VK_NUMPAD0, pneValue);
          '1': DisplayProblemValueSUT.ProcessSessionKeyLeftToRight(VK_NUMPAD1, pneValue);
          '2': DisplayProblemValueSUT.ProcessSessionKeyLeftToRight(VK_NUMPAD2, pneValue);
          '3': DisplayProblemValueSUT.ProcessSessionKeyLeftToRight(VK_NUMPAD3, pneValue);
          '4': DisplayProblemValueSUT.ProcessSessionKeyLeftToRight(VK_NUMPAD4, pneValue);
          '5': DisplayProblemValueSUT.ProcessSessionKeyLeftToRight(VK_NUMPAD5, pneValue);
          '6': DisplayProblemValueSUT.ProcessSessionKeyLeftToRight(VK_NUMPAD6, pneValue);
          '7': DisplayProblemValueSUT.ProcessSessionKeyLeftToRight(VK_NUMPAD7, pneValue);
          '8': DisplayProblemValueSUT.ProcessSessionKeyLeftToRight(VK_NUMPAD8, pneValue);
          '9': DisplayProblemValueSUT.ProcessSessionKeyLeftToRight(VK_NUMPAD9, pneValue);
          '.',
            ',': DisplayProblemValueSUT.ProcessSessionKeyLeftToRight(VK_DECIMAL, pneValue);
        else
          // do nothing
        end
    else
      DisplayProblemValueSUT.CopyValues(AAnswer);

    CheckTrue(DisplayProblemValueSUT.ValuesAreEqualBitwise(AAnswer), 'ExpectedValue=' + AAnswer.GetProblemValueText([])
      +
      ' DisplayProblemValueSUT=' + DisplayProblemValueSUT.GetProblemValueText([]));
    CheckTrue(AAnswer.ValuesAreEqualBitwise(DisplayProblemValueSUT), 'ExpectedValue=' + AAnswer.GetProblemValueText([])
      +
      ' DisplayProblemValueSUT=' + DisplayProblemValueSUT.GetProblemValueText([]));
  finally
    DisplayProblemValueSUT.Free;
  end;

end;

procedure TDisplayProblemValueTests.Consts_Tests;
begin
  {$IFDEF DELPHI7}
  CheckEquals(188, ProblemDisplayControls.VK_OEM_COMMA);
  CheckEquals(190, ProblemDisplayControls.VK_OEM_PERIOD);
  {$ELSE}
  // just as illustration
  CheckEquals(188, Windows.VK_OEM_COMMA);
  CheckEquals(190, Windows.VK_OEM_PERIOD);
  {$ENDIF}
end;

procedure TDisplayProblemValueTests.Test_ProcessSessionKeyLeftToRight;
var
  ProblemList: TProblemList;
  i: Integer;
begin
  ProblemList := TProblemScenarioUtils.CreateAndPopulateProblemListAll;
  try
    for i := 0 to ProblemList.Count - 1 do
      ProcessSessionKeyLeftToRight_ShouldReturn_SameValue(ProblemList[i].pvCorrectAnswer);
  finally
    FreeAndNil(ProblemList);
  end;
end;

procedure TDisplayProblemValueTests.Bugfix_ProcessSessionKeyLeftToRight_CurrencyString;
var
  ProblemValue: TProblemValue;
  DisplayProblemValueSUT: TDisplayProblemValue;
begin
  ProblemValue := TProblemValue.Create;
  try
    SetCurrencyDecimals(2);

    ProblemValue.ParseFromString('$1.25');
    Assert(ProblemValue.eStyle = vsMoney);
    Assert(ProblemValue.iDecimals = 2);

    ProcessSessionKeyLeftToRight_ShouldReturn_SameValue(ProblemValue);

    SetCurrencyDecimals(6);
    ProblemValue.ParseFromString('$2.123456');
    Assert(ProblemValue.eStyle = vsMoney);
    Assert(ProblemValue.iDecimals = 6);

    ProcessSessionKeyLeftToRight_ShouldReturn_SameValue(ProblemValue);

    // v4.4.0 fix: typing $2 without decimals failed in v4.3.0 and earlier
    SetCurrencyDecimals(0);
    ProblemValue.ParseFromString('$2');
    CheckTrue(ProblemValue.eStyle = vsMoney);
    CheckEquals(0, ProblemValue.iDecimals);

    ProcessSessionKeyLeftToRight_ShouldReturn_SameValue(ProblemValue);

    DisplayProblemValueSUT := TDisplayProblemValue.Create;
    try
      DisplayProblemValueSUT.eStyle := vsMoney;
      // when no decimals are accepted, decimal dot/comma hsould not be accepted either
      CheckFalse(DisplayProblemValueSUT.ProcessSessionKeyLeftToRight(VK_DECIMAL, pneValue),
        'Decimal should not be accepted when CurrencyDecimals=0');

      // it should, of course still work if CurrencyDecimals>0
      SetCurrencyDecimals(1);
      CheckTrue(DisplayProblemValueSUT.ProcessSessionKeyLeftToRight(VK_DECIMAL, pneValue));
    finally
      FreeAndNil(DisplayProblemValueSUT);
    end;

    Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');

  finally
    FreeAndNil(ProblemValue);
  end;
end;

procedure TDisplayProblemValueTests.GetProblemValueTextEditorStyle_SmokeTest;
var
  DisplayProblemValueSUT: TDisplayProblemValue;
  CurrentDecimals: TDecimalDigits;
  Expected: string;
begin
  DisplayProblemValueSUT := TDisplayProblemValue.Create;
  try
    DisplayProblemValueSUT.ParseFromString('1234567');
    SetDecimalSeparator('.');

    for CurrentDecimals := 0 to MAX_DECIMALS_LENGTH do
    begin
      DisplayProblemValueSUT.iDecimals := CurrentDecimals;
      case CurrentDecimals of
        0: Expected := '1234567';
        1: Expected := '123456.7';
        2: Expected := '12345.67';
        3: Expected := '1234.567';
        4: Expected := '123.4567';
        5: Expected := '12.34567';
        6: Expected := '1.234567';
      else
        Expected := 'error';
      end;

      CheckEquals(Expected, DisplayProblemValueSUT.GetProblemValueTextEditorStyle([],
        {IncludeDecimalSeparator}False, {ForceUnitAsNormal} False));
    end;

    DisplayProblemValueSUT.ParseFromString('1');
    // should add decimal dot
    CheckEquals('1.', DisplayProblemValueSUT.GetProblemValueTextEditorStyle([],
        {IncludeDecimalSeparator}True, {ForceUnitAsNormal} False));

    DisplayProblemValueSUT.ParseFromString('1000000');
    SetDecimalSeparator('.');

    for CurrentDecimals := 0 to MAX_DECIMALS_LENGTH do
    begin
      DisplayProblemValueSUT.iDecimals := CurrentDecimals;
      case CurrentDecimals of
        0: Expected := '1000000';
        1: Expected := '100000.0';
        2: Expected := '10000.00';
        3: Expected := '1000.000';
        4: Expected := '100.0000';
        5: Expected := '10.00000';
        6: Expected := '1.000000';
      else
        Expected := 'error';
      end;

      CheckEquals(Expected, DisplayProblemValueSUT.GetProblemValueTextEditorStyle([],
        {IncludeDecimalSeparator}False, {ForceUnitAsNormal} False));
    end;

    for CurrentDecimals := 0 to MAX_DECIMALS_LENGTH do
    begin
      SetCurrencyDecimals(CurrentDecimals);
      DisplayProblemValueSUT.ParseFromString('$1');
      DisplayProblemValueSUT.iDecimals := CurrentDecimals;

      case CurrentDecimals of
        0:
          begin
            DisplayProblemValueSUT.ParseFromString('$1');
            Expected := '1';
          end;
        1:
          begin
            DisplayProblemValueSUT.ParseFromString('$1.0');
            Expected := '1.0';
          end;
        2:
          begin
            DisplayProblemValueSUT.ParseFromString('$1.00');
            Expected := '1.00';
          end;
        3:
          begin
            DisplayProblemValueSUT.ParseFromString('$1.000');
            Expected := '1.000';
          end;
        4:
          begin
            DisplayProblemValueSUT.ParseFromString('$1.0000');
            Expected := '1.0000';
          end;
        5:
          begin
            DisplayProblemValueSUT.ParseFromString('$1.00000');
            Expected := '1.00000';
          end;
        6:
          begin
            DisplayProblemValueSUT.ParseFromString('$1.000000');
            Expected := '1.000000';
          end;
      else
        Expected := 'error';
      end;

      Assert(DisplayProblemValueSUT.eStyle = vsMoney);

      CheckEquals(Expected, DisplayProblemValueSUT.GetProblemValueTextEditorStyle([toDisplaySymbol],
        {IncludeDecimalSeparator}False, {ForceUnitAsNormal} False));

      case CurrentDecimals of
        0: Expected := '1.'; // <- note: added decimal dot
        1: Expected := '1.0';
        2: Expected := '1.00';
        3: Expected := '1.000';
        4: Expected := '1.0000';
        5: Expected := '1.00000';
        6: Expected := '1.000000';
      else
        Expected := 'error';
      end;

      CheckEquals(Expected, DisplayProblemValueSUT.GetProblemValueTextEditorStyle([toDisplaySymbol],
        {IncludeDecimalSeparator}True, {ForceUnitAsNormal} False));

    end;

  finally
    FreeAndNil(DisplayProblemValueSUT);
  end;

  Assert(Self is TBaseProblemTestCase, 'CurrencyDecimals must be restored by TestSuite');
end;

{ TBaseDisplayControlsTests }

procedure TBaseDisplayControlsTests.SetUp;
begin
  inherited;

  FParentForm := TForm.Create(nil);
  FNormalFont := TFont.Create;
  FNormalFont.Name := 'Arial';
  FNormalFont.Size := 10;
  FSmallerFont := TFont.Create;
  FSmallerFont.Name := 'Arial';
  FSmallerFont.Size := 8;
end;

procedure TBaseDisplayControlsTests.TearDown;
begin
  FreeAndNil(FNormalFont);
  FreeAndNil(FSmallerFont);
  FreeAndNil(FParentForm);

  inherited;
end;

{ TCustomDisplayControlTests }

procedure TCustomDisplayControlTests.SetUp;
begin
  inherited;

  FControlSUT := TCustomDisplayControlCracker.Create(FParentForm, FParentForm);
end;

procedure TCustomDisplayControlTests.TearDown;
begin
  FControlSUT := nil; // owned by FParentForm

  inherited;
end;

procedure TCustomDisplayControlTests.CalculateMinSizeForEditValue_BackwardCompatibility_SmokeTest;
var
  ps: TProblemScenario;
  pv: TProblemValue;
begin
  if not INCLUDE_THOUSAND_SEPARATORS then
  begin
    CheckTrue(True, 'This test only works with 1000 separators, so silently pass');
    Exit;
  end;

  pv := TProblemValue.Create;
  try
    for ps := Low(TProblemScenario) to High(TProblemScenario) do
    begin
      pv.ParseFromString(PROBLEM_SCENARIO_CORRECTANSWERS[ps]);

      CheckEquals(EXPECTED_MINSIZEFOREDITVALUE_V430_SMALL[ps], FControlSUT.CalculateMinSizeForEditValue(pv, FNormalFont,
        FSmallerFont), PROBLEM_SCENARIO_CORRECTANSWERS[ps]);
    end;

    FNormalFont.Size := 48;
    FSmallerFont.Size := 36;

    for ps := Low(TProblemScenario) to High(TProblemScenario) do
    begin
      pv.ParseFromString(PROBLEM_SCENARIO_CORRECTANSWERS[ps]);

      CheckEquals(EXPECTED_MINSIZEFOREDITVALUE_V430_LARGE[ps], FControlSUT.CalculateMinSizeForEditValue(pv, FNormalFont,
        FSmallerFont), PROBLEM_SCENARIO_CORRECTANSWERS[ps]);
    end;
  finally
    FreeAndNil(pv);
  end;
end;

procedure TCustomDisplayControlTests.SetLabelCaptionAndRefresh_ShouldSet_Caption;
var
  TestLabel: TLabel; 
begin
  TestLabel := TLabel.Create(nil);
  try
    Assert(TestLabel.Caption <> 'NewCaption');
    TCustomDisplayControl.SetLabelCaptionAndRefresh(TestLabel, 'NewCaption');

    // basic check to cover defines in this method
    CheckEquals('NewCaption', TestLabel.Caption);
  finally
    FreeAndNil(TestLabel);
  end; 
end;

{ TProblemValueDispayControlTests }

procedure TProblemValueDispayControlTests.SetUp;
begin
  inherited;

  FControlSUT := TProblemValueDispayControlCracker.Create(FParentForm, FParentForm);
end;

procedure TProblemValueDispayControlTests.TearDown;
begin
  FControlSUT := nil; // owned by FParentForm

  inherited;
end;

procedure TProblemValueDispayControlTests.AssignDisplayValue_CodeRunner;
var
  pv: TProblemValue;
begin
  if not INCLUDE_THOUSAND_SEPARATORS then
  begin
    CheckTrue(True, 'This test only works with 1000 separators, so silently pass');
    Exit;
  end;

  pv := TProblemValue.Create;
  try
    FControlSUT.AssignValueFont(FNormalFont);

    pv.ParseFromString('1234 999|1000');
    FControlSUT.AssignDisplayValue(pv);
    CheckEquals(86, FControlSUT.Width);

    pv.ParseFromString('1.234567');
    FControlSUT.AssignDisplayValue(pv);
    CheckEquals(73, FControlSUT.Width);

    pv.ParseFromString('12.3 %');
    FControlSUT.AssignDisplayValue(pv);
    CheckEquals(57, FControlSUT.Width);

    pv.ParseFromString('$ 123.45');
    FControlSUT.AssignDisplayValue(pv);
    CheckEquals(70, FControlSUT.Width);
  finally
    FreeAndNil(pv);
  end;

end;

initialization
  TestFrameWork.RegisterTest('Problems', TDisplayProblemValueTests.Suite);
  TestFrameWork.RegisterTest('Problems', TCustomDisplayControlTests.Suite);
  TestFrameWork.RegisterTest('Problems', TProblemValueDispayControlTests.Suite);
  TestFrameWork.RegisterTest('Problems', TProblemValueDispayControlsTests.Suite);

end.
