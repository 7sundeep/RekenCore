unit ProblemDisplayControls;

{------------------------------------------------------------------------------+
+-< Original filename: ProblemDisplayControls.pas                              |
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
  {$IFDEF WINDOWSCOMPATIBLE}
  Windows,
  {$ENDIF}
  {$IFDEF COMPONENT_SET_LCL}
  LCLType,
  {$ENDIF}
  Messages,
  Graphics,
  Controls,
  StdCtrls,
  ExtCtrls,
  Forms,
  SysUtils,
  Classes,
  BcConstants,
  BcScreenUtils,
  ProblemValueTypes,
  ProblemValueClasses,
  RtConstants;

type
  TDisplayProblemValue = class(TProblemValue)
  private
    FTypedText: string;
    FPlaceDecimalDot: Boolean;
    FShowZeroValue: Boolean;

    pvHelper: TProblemValue;

    procedure Update;
  public
    procedure AfterConstruction; override;
    procedure BeforeDestruction; override;

    procedure Clear; override;
    procedure CopyValues(pvSource: TProblemValue);
    function GetProblemValueTextEditorStyle(
      const Options: TProblemTextOptions;
      const IncludeDecimalSeparator, ForceUnitAsNormal: Boolean): string;

    function ProcessSessionKeyLeftToRight(const Key: Word; const Mode: TProblemNumberEditStyle): Boolean;

    function ProcessSessionKeyRightToLeft(
      const Key: Word; const Mode: TProblemNumberEditStyle): Boolean;

    property sTypedText: string read FTypedText;
    property bPlaceDecimalDot: boolean read FPlaceDecimalDot;
    property bShowZeroValue: boolean read FShowZeroValue;
  end;

  TProblemDisplayCountourShape = class(TShape)
  protected
    procedure Paint; override;
  end;

  TPvdFadeStep = (pfsNormal, pfsDarker, pfsDarkest, pfsHidden);

  TCustomDisplayControl = class(TWinControl)
  protected
    FUpdating: Boolean;

    lblHelper: TLabel;

    procedure DoCreateLabel(var lbl: TLabel);
    procedure DoCreateShape(var shp: TShape);

  public
    class procedure SetLabelCaptionAndRefresh(const ALabel: TLabel; const ANewCaption: string);
  protected
    procedure FadeLabelCaption(const AControl: TControl; const AFadeLabelStep: TPvdFadeStep;
      const ANormalColor: TColor);

    function CalculateMinSizeForEditValue(pvValue: TProblemValue; NormalFont, SmallerFont: TFont): Integer;
    function GetDisplayTrailingDecimalSep: Boolean; virtual; abstract;
  public
    procedure BeginUpdate; virtual;
    procedure EndUpdate; virtual;

    constructor Create(AOwner, AParent: TWinControl); reintroduce; virtual;
    procedure AfterConstruction; override;

    function GetTextHeight(const AFont: TFont; const AText: string): Integer;
    function GetTextWidth(const AFont: TFont; const AText: string): Integer;
    function GetSpaceWidth(const AFont: TFont): Integer;

    function GetLabelHeight(const ALabel: TLabel): Integer;
    function GetLabelWidth(const ALabel: TLabel): Integer;
  end;

  TPdControlColorStyle = (
    pccsNormal,
    pccsProblemA,
    pccsProblemB,
    pccsAnswer
    );

  TProblemValueDispayControl = class(TCustomDisplayControl)
  private
    FAlternativeText: string;

    lblProblemValue: TLabel;
    lblProblemNumerator: TLabel;
    lblProblemDenominator: TLabel;
    lblProblemUnit: TLabel;
    lblDebug: TLabel;
    shpFrLineProblem: TShape;

    bvlAnswer: TProblemDisplayCountourShape;
    shpEditingContour: TProblemDisplayCountourShape;

    FValueFont: TFont;
    FValueSmallerFont: TFont;
    FDisplayTrailingDecimalSep: Boolean;
    FShowAnswerZero: Boolean;
    FLastEditStyle: TProblemNumberEditStyle;

    FMaxControlWidth: Integer;
    FFixedWidthValue: Integer;
    FBorderWidth: Integer;

    FDisplayValue: TDisplayProblemValue;
    FOverrideDisplayValueUnitSize: TPvUnitRange;
    FOverrideDisplayValueUnitStyle: TPvUnitStyle;

    FFractionExtraSpace: Integer;

    FMakeHeightForFraction: Boolean;

    FFractionColor: TPdControlColorStyle;
    FUnitColor: TPdControlColorStyle;

  protected
    function GetDisplayTrailingDecimalSep: Boolean; override;
  private
    procedure SetDisplayTrailingDecimalSep(const AValue: Boolean);
    function GetMakeHeightForFraction: Boolean;
    procedure SetMakeHeightForFraction(const AValue: Boolean);
    function GetMakeWidthForFraction: Boolean;
    procedure SetMaxControlWidth(const AValue: Integer);
    procedure SetFixedWidthValue(const AValue: Integer);
    procedure SetFractionColor(const AValue: TPdControlColorStyle);
    procedure SetUnitColor(const AValue: TPdControlColorStyle);

    procedure FadeLabelCaptions(const AFadeLabelStep: TPvdFadeStep);

    procedure UpdateLabels;
    procedure UpdateSize;
  public
    constructor Create(AOwner, AParent: TWinControl); override;

    procedure AfterConstruction; override;
    procedure BeforeDestruction; override;

    procedure Init;

    procedure AssignValueFont(const AValueFont: TFont);
    procedure AssignDisplayValue(const ADisplayProblemValue: TProblemValue);
    procedure ForceDisplayUnit(UnitStyle: TPvUnitStyle; UnitSize: TPvUnitRange);
    procedure AssignDisplayText(const ANormalText, AShortText: string);
  protected
    function ChangeEditStyle(const AEditStyle: TProblemNumberEditStyle): Boolean;
  public
    procedure ShowAnswerCorrectOrNot(pvCorrectAnswer: TProblemValue;
      const AAnswerIsCorrect, AStrikeOut, ARevealCorrectAnswer, AOverrideValueColor, AOverrideDenColor: Boolean);
    procedure FlashInvalidValue;
    procedure UpdateEditContourPosition;

    property bDisplayTrailingDecimalSep: boolean read FDisplayTrailingDecimalSep write SetDisplayTrailingDecimalSep;
    property bShowAnswerZero: boolean read FShowAnswerZero write FShowAnswerZero;
    property bMakeHeightForFraction: boolean read GetMakeHeightForFraction write SetMakeHeightForFraction;
    property bMakeWidthForFraction: boolean read GetMakeWidthForFraction;

    property iMaxControlWidth: integer read FMaxControlWidth write SetMaxControlWidth;
  private
    property iFixedWidth: integer read FFixedWidthValue write SetFixedWidthValue;
  public
    property bOverrideDisplayValueUnitSize: TPvUnitRange read FOverrideDisplayValueUnitSize;
    property bOverrideDisplayValueUnitStyle: TPvUnitStyle read FOverrideDisplayValueUnitStyle;

    property eFractionColor: TPdControlColorStyle read FFractionColor write SetFractionColor;
    property eUnitColor: TPdControlColorStyle read FUnitColor write SetUnitColor;
  end;

type
  TProblemDisplayControls = class(TCustomDisplayControl)
  private
    FFixedWidthProblemA: Integer;
    FFixedWidthProblemB: Integer;
    FFixedWidthAnswer: Integer;

    FMaxWidth: Integer;
    FMaxHeight: Integer;

    pvdProblemA: TProblemValueDispayControl;
    pvdProblemB: TProblemValueDispayControl;
    pvdAnswer: TProblemValueDispayControl;
    lblOperator: TLabel;
    lblEquals: TLabel;
    lblDebug: TLabel;

    FDisplayProblem: TProblem;
    FDisplayAnswer: TProblemValue;

    FProblemFont: TFont;
    FProblemSmallerFont: TFont;
    FAnswerFont: TFont;
    FAnswerSmallerFont: TFont;

    FLastEditStyle: TProblemNumberEditStyle;

    FShowAnswerZero: Boolean;
    FFadeInAfterNewProblem: Boolean;
    FGrowOnly: Boolean;
    FForceMakeHeightForFraction: Boolean;

    FProblemTypeOperators: TProblemTypeOperators;

    procedure UpdateAnswerLabelCaption(const AEditStyle: TProblemNumberEditStyle);
    procedure UpdateLabelCaptions;
    procedure UpdateLabelPositions;
    procedure UpdateSize;
    procedure UpdateFonts;

    procedure HideAllLabels;
    procedure ShowAllLabels;
    procedure UMShowLabelsAndB(var Message: TMessage); message UM_PDCONTROLS_SHOWLABELS;

  protected
    function GetDisplayTrailingDecimalSep: Boolean; override;
  private
    procedure SetDisplayTrailingDecimalSep(Value: Boolean);

    function GetShowAnswerZero: Boolean;
    procedure SetShowAnswerZero(Value: Boolean);

    function GetDebugAnswerValueText: string;
    function GetDebugDisplayAnswer: TProblemValue;

    procedure SetFixedWidthAnswer(const Value: Integer);
    procedure SetMaxWidth(const Value: Integer);
    procedure SetMaxHeight(const Value: Integer);

    function GetCurrentDisplayLeftOffset: Integer;
    function GetCurrentDisplayTopOffset: Integer;

    procedure SetGrowOnly(const AValue: Boolean);
    procedure SetProblemTypeOperators(const AProblemTypeOperators: TProblemTypeOperators);

    function CalculateMinAnswerSize(pvAnswer: TProblemValue): Integer;

    procedure UpdatePdControlsColors;
    procedure AssignColorStyle(ProblemAColor, ProblemBColor: TPdControlColorStyle);
  protected
    function GetMakeHeightForFraction: Boolean; virtual;
    procedure Refresh;
  public
    constructor Create(AOwner, AParent: TWinControl); override;

    procedure AfterConstruction; override;
    procedure BeforeDestruction; override;

    procedure BeginUpdate; override;
    procedure EndUpdate; override;

    procedure Init;
    procedure ShrinkToMinimumSize;

    procedure AssignDisplayProblem(const prProblem: TProblem; const pvDisplayAnswer: TProblemValue;
      const pvCorrectAnswerToResizeOn: TProblemValue);
    procedure AssignEditedAnswer(const pvDisplayAnswer: TProblemValue; const EditStyle: TProblemNumberEditStyle);
    procedure AssignDisplayText(const NormalText, ShortText: string);

    procedure AssignProblemFont(AProblemFont: TFont);
    procedure DimFontColorsAnswerCorrect;
    procedure ShowAnswerCorrectOrNot(const AAnswerIsCorrect, AStrikeOut, ARevealCorrectAnswer,
      AOverrideValueColor, AOverrideDenColor: Boolean);
    procedure FlashInvalidValue;

    // deze properties moeten verdwijnen...
    property ProblemFont: TFont read FProblemFont;
    property AnswerFont: TFont read FAnswerFont;

    property iFixedWidthAnswer: integer read FFixedWidthAnswer write SetFixedWidthAnswer;
    property iMaxWidth: integer read FMaxWidth write SetMaxWidth;
    property iMaxHeight: integer read FMaxHeight write SetMaxHeight;
    property bDisplayTrailingDecimalSep: boolean read GetDisplayTrailingDecimalSep write SetDisplayTrailingDecimalSep;
    property bShowAnswerZero: boolean read GetShowAnswerZero write SetShowAnswerZero;
    property iCurrentDisplayLeftOffset: integer read GetCurrentDisplayLeftOffset;
    property iCurrentDisplayTopOffset: integer read GetCurrentDisplayTopOffset;

    property sDebugAnswerValueText: string read GetDebugAnswerValueText;
    property pvDebugDisplayAnswer: TProblemValue read GetDebugDisplayAnswer;

    // v4.2.0
    property bFadeInAfterNewProblem: boolean read FFadeInAfterNewProblem write FFadeInAfterNewProblem;
    property bGrowOnly: boolean read FGrowOnly write SetGrowOnly;
    property rProblemTypeOperators: TProblemTypeOperators read FProblemTypeOperators write SetProblemTypeOperators;
  end;

  TSessionScreenLayoutRecord = record
    iResponseTop: Integer;
    iResponseLeft: Integer;
    iResponseMinHeight: Integer;
    iResponseMaxHeight: Integer;
    iResponseWidth: Integer;
    iPdControlsLeft: Integer;
    iPdControlsLeftLabelOffset: Integer;
    iPdControlsWidth: Integer;
    iPdControlsFWidthAnswer: Integer;
    clrAnswerFont: TColor;
  end;

function BuildScreenLayoutRecord(const AMainForm: TForm; const APdControls: TProblemDisplayControls;
  const ABottomSideTop: Integer): TSessionScreenLayoutRecord;

const
  PDCONTROLS_BORDER_OFFSET = 26;

  PD_MAXWIDTH_MARGIN = 75;
  PD_MAXWIDTH_MARGIN_CLIPARTSMALL = 160;
  PD_MAXWIDTH_MARGIN_CLIPARTLARGE = 220;

  MAXSIZE_PERC_ON_SCREEN = 0.35; // v4.0.0.1: 0.3 -> 0.35

const
  RESPONSEFORM_CLIPART_LEFT = 24;
  RESPONSEFORM_OFFSET_RIGHT = 10;

  {$IFDEF DELPHI7}
  // D7 does not declare these consts in Windows.pas
  VK_OEM_COMMA = 188;
  VK_OEM_PERIOD = 190;
  {$ENDIF}

implementation

const
  FRACTION_FONT_PERC = 0.85;
  PDCONTROL_BORDERWIDTH = 12;
  FRACTION_LINE_EXTRAWIDTH = 4;

  COLOR_NORMAL = clWhite;
  COLOR_UNIT = clWhite;
  COLOR_FOCUS = clAqua;
  COLOR_INVALIDVALUE = clYellow;
  COLOR_INVALIDVALUE_FLASH = clRed;

  COLOR_PROBLEMA = clYellow;
  COLOR_PROBLEMB = clFuchsia;
  COLOR_ANSWER = clAqua;

const
  BEVEL_OFFSET = PDCONTROL_BORDERWIDTH;
  SHAPE_OFFSET = PDCONTROL_BORDERWIDTH;
  PDCONTROLS_EDITCURSOR = '';

  { TDisplayProblemValue }

procedure TDisplayProblemValue.AfterConstruction;
begin
  pvHelper := TProblemValue.Create;

  inherited;
end;

procedure TDisplayProblemValue.BeforeDestruction;
begin
  pvHelper.Free;

  inherited;
end;

procedure TDisplayProblemValue.Clear;
begin
  inherited Clear;

  FTypedText := '';
  FPlaceDecimalDot := False;
  FShowZeroValue := False;
  Update;
end;

procedure TDisplayProblemValue.Update;
begin
  FTypedText := GetProblemValueTextEditorStyle(
    [toExcludeFraction, toExcludeUnit],
    FPlaceDecimalDot, {ForceUnitAsNormal} True);
end;

procedure TDisplayProblemValue.CopyValues(pvSource: TProblemValue);
begin
  inherited CopyValues(pvSource);

  Update;
end;

function TDisplayProblemValue.GetProblemValueTextEditorStyle(
  const Options: TProblemTextOptions;
  const IncludeDecimalSeparator, ForceUnitAsNormal: Boolean): string;
var
  bAddSeparator: Boolean;
  pvSelfTest: TProblemValue;
  sDebug: string;
begin
  Assert(Assigned(pvHelper));

  pvHelper.Clear;
  pvHelper.CopyValues(Self);

  if pvHelper.eStyle = vsMoney then
    pvHelper.eStyle := vsNormal;

  if (pvHelper.eStyle = vsUnit) and ForceUnitAsNormal then
    pvHelper.eStyle := vsNormal;

  Result := pvHelper.GetProblemValueText(Options, False);

  if (iValue = 0) and (iDecimals = 0) then
    Result := '0';

  // ignore separator for money display (money always has separator)
  bAddSeparator := IncludeDecimalSeparator and (iDecimals = 0);

  if bAddSeparator then
    Result := Result + DecimalSeparator;

  // hack to display trailing zeros
  if (pvHelper.iDecimals <> 0) then
    if Pos(DecimalSeparator, Result) = 0 then
      Result := Result + DecimalSeparator;

  if (pvHelper.iDecimals <> 0) and (pvHelper.eStyle <> vsMoney) then
  begin
    // catch program changes
    Assert(MAX_DECIMALS_LENGTH = 6);

    // v4.0.0 bugfix >= instead of = for decimals=4, 5 and 6
    if (pvHelper.iValue mod 1000000 = 0) and (pvHelper.iDecimals >= 6) then
      Result := Result + '000000'
    else
      if (pvHelper.iValue mod 100000 = 0) and (pvHelper.iDecimals >= 5) then
        Result := Result + '00000'
      else
        if (pvHelper.iValue mod 10000 = 0) and (pvHelper.iDecimals >= 4) then
          Result := Result + '0000'
        else
          if (pvHelper.iValue mod 1000 = 0) and (pvHelper.iDecimals >= 3) then
            Result := Result + '000'
          else
            if (pvHelper.iValue mod 100 = 0) and (pvHelper.iDecimals >= 2) then
              Result := Result + '00'
            else
              if (pvHelper.iValue mod 10 = 0) and (pvHelper.iDecimals >= 1) then
                Result := Result + '0';
  end;

  if DEBUG_PERFORM_SELFTEST and (Self.eStyle = vsNormal)
    // skip invalid values ending with decimal dot/comma
  and ((not IncludeDecimalSeparator) or (Self.iDecimals > 0)) then
  begin
    pvSelfTest := TProblemValue.Create;
    try
      sDebug := Result;
      sDebug := StringReplace(sDebug, ThousandSeparator, '', [rfReplaceAll]);
      pvSelfTest.ParseFromString(sDebug);

      try
        Assert(pvSelfTest.ValuesAreEqualAsAnswer(Self, True),
          Format('Result=%s [Self=%s] [pvHelper=%s] [pvSelfTest=%s]',
          [Result, Self.sAsDebugText, pvHelper.sAsDebugText, pvSelfTest.sAsDebugText]));
        Assert(Self.ValuesAreEqualAsAnswer(pvSelfTest, True),
          Format('Result=%s [Self=%s] [pvHelper=%s] [pvSelfTest=%s]',
          [Result, Self.sAsDebugText, pvHelper.sAsDebugText, pvSelfTest.sAsDebugText]));
        Assert(pvHelper.ValuesAreEqualAsAnswer(Self, True),
          Format('Result=%s [Self=%s] [pvHelper=%s] [pvSelfTest=%s]',
          [Result, Self.sAsDebugText, pvHelper.sAsDebugText, pvSelfTest.sAsDebugText]));
        Assert(Self.ValuesAreEqualAsAnswer(pvHelper, True),
          Format('Result=%s [Self=%s] [pvHelper=%s] [pvSelfTest=%s]',
          [Result, Self.sAsDebugText, pvHelper.sAsDebugText, pvSelfTest.sAsDebugText]));
        Assert(pvHelper.ValuesAreEqualAsAnswer(pvSelfTest, True),
          Format('Result=%s [Self=%s] [pvHelper=%s] [pvSelfTest=%s]',
          [Result, Self.sAsDebugText, pvHelper.sAsDebugText, pvSelfTest.sAsDebugText]));
        Assert(pvSelfTest.ValuesAreEqualAsAnswer(pvHelper, True),
          Format('Result=%s [Self=%s] [pvHelper=%s] [pvSelfTest=%s]',
          [Result, Self.sAsDebugText, pvHelper.sAsDebugText, pvSelfTest.sAsDebugText]));
      except
        // halt in IDE
      end;
    finally
      pvSelfTest.Free;
    end;
  end;
end;

{$IF NOT DECLARED(VK_NUMPAD0)}
{$MESSAGE WARN '[Linux] These conts are declared here only to make this code compilable, not yet tested'}
{$IFNDEF LINUXCOMPATIBLE}
  {$MESSAGE ERROR 'Only for Linux'}
{$ENDIF}
const
  VK_BACK = 8;
  VK_NUMPAD0 = 96;
  VK_NUMPAD1 = 97;
  VK_NUMPAD2 = 98;
  VK_NUMPAD3 = 99;
  VK_NUMPAD4 = 100;
  VK_NUMPAD5 = 101;
  VK_NUMPAD6 = 102;
  VK_NUMPAD7 = 103;
  VK_NUMPAD8 = 104;
  VK_NUMPAD9 = 105;
  VK_DECIMAL = 110;
  {$IFNDEF DELPHI7}
  VK_OEM_COMMA = 188;
  VK_OEM_PERIOD = 190;
  {$ENDIF}
{$IFEND}

function TDisplayProblemValue.ProcessSessionKeyLeftToRight(
  const Key: Word; const Mode: TProblemNumberEditStyle): Boolean;
var
  i, iNumberPressed: Integer;
  bCommaPressed, bCommaPresent: Boolean;
begin
  Result := False;

  bCommaPressed := False;
  bCommaPresent := False;
  iNumberPressed := -1;

  if (Chr(Key) = '0') or (Key = VK_NUMPAD0) then
  begin
    iNumberPressed := 0;
    FShowZeroValue := True;
  end;
  if (Chr(Key) = '1') or (Key = VK_NUMPAD1) then
    iNumberPressed := 1;
  if (Chr(Key) = '2') or (Key = VK_NUMPAD2) then
    iNumberPressed := 2;
  if (Chr(Key) = '3') or (Key = VK_NUMPAD3) then
    iNumberPressed := 3;
  if (Chr(Key) = '4') or (Key = VK_NUMPAD4) then
    iNumberPressed := 4;
  if (Chr(Key) = '5') or (Key = VK_NUMPAD5) then
    iNumberPressed := 5;
  if (Chr(Key) = '6') or (Key = VK_NUMPAD6) then
    iNumberPressed := 6;
  if (Chr(Key) = '7') or (Key = VK_NUMPAD7) then
    iNumberPressed := 7;
  if (Chr(Key) = '8') or (Key = VK_NUMPAD8) then
    iNumberPressed := 8;
  if (Chr(Key) = '9') or (Key = VK_NUMPAD9) then
    iNumberPressed := 9;

  if (Key = Ord(',')) or (Key = Ord('.')) or (Key = VK_DECIMAL)
    or (Key = VK_OEM_COMMA) {','} or (Key = VK_OEM_PERIOD) {'.'} then
    bCommaPressed := True;

  // search decimal separator position in already entered text
  for i := 1 to Length(FTypedText) do
    if Copy(FTypedText, i, 1) = DecimalSeparator then
    begin
      bCommaPressed := False;
      bCommaPresent := True;
    end;

  // ignore comma with fractions
  if eStyle = vsFraction then
  begin
    bCommaPressed := False;

    Assert(not bCommaPresent);
  end;

  // v4.4.0 fix: no decimal dot/comma when currencydecimals=0
  if (eStyle = vsMoney) and (CurrencyDecimals = 0) then
  begin
    bCommaPressed := False;

    Assert(not bCommaPresent);
  end;

  case Mode of
    pneNone:
      // swallow key if not editing
      begin
        try
          // halt in IDE
          if DEVELOP_VERSION then
            Assert(SHOULD_NOT_HAPPEN);
        except
        end;

        Exit;
      end;

    pneValue, pneUnit:
      begin
        // check answer size
        if iValue * 10 > MAX_PROBLEMVALUE_VALUE then
          iNumberPressed := -1;
        if iDecimals + 1 > MAX_DECIMALS_LENGTH then
          iNumberPressed := -1;

        // money: not more decimals than currencydecimals
        if (eStyle = vsMoney) and (iDecimals + 1 > CurrencyDecimals) and bCommaPresent then
          iNumberPressed := -1;

        // unit: not too many decimals
        if (eStyle = vsUnit) and (iDecimals + 1 - iUnitSize > MAX_DECIMALS_LENGTH) then
          iNumberPressed := -1;

        if ((iNumberPressed >= 0) and (iNumberPressed <= 9)) then
        begin
          iValue := iValue * 10;
          iValue := iValue + iNumberPressed;

          if bCommaPresent then
            iDecimals := iDecimals + 1;
        end;

        if (Key = VK_BACK) then
        begin
          if bCommaPresent and (iDecimals = 0) then
            bCommaPresent := False
          else
          begin
            // a zero was removed
            if ((iValue = 0) and (iDecimals = 0)) or (iValue mod 10 <> 0) then
              FShowZeroValue := False;

            iValue := iValue div 10;

            if iDecimals > 0 then
              iDecimals := iDecimals - 1;
          end;

          Result := True;
        end;
      end;

    pneNumerator:
      begin
        // check answer size
        if iNumerator * 10 > MAX_FRACTION_VALUE then
          iNumberPressed := -1;

        if ((iNumberPressed >= 0) and (iNumberPressed <= 9)) then
        begin
          if iNumerator * 10 + iNumberPressed <= MAX_FRACTION_VALUE then
          begin
            iNumerator := iNumerator * 10;
            iNumerator := iNumerator + iNumberPressed;
          end
          else
            iNumberPressed := -1;
        end;

        if (Key = VK_BACK) then
        begin
          iNumerator := iNumerator div 10;
          Result := True;
        end;
      end;

    pneDenominator:
      begin
        // check answer size
        if iDenominator * 10 > MAX_FRACTION_VALUE then
          iNumberPressed := -1;

        if ((iNumberPressed >= 0) and (iNumberPressed <= 9)) then
        begin
          if iDenominator * 10 + iNumberPressed <= MAX_FRACTION_VALUE then
          begin
            iDenominator := iDenominator * 10;
            iDenominator := iDenominator + iNumberPressed;
          end
          else
            iNumberPressed := -1;
        end;

        if (Key = VK_BACK) then
        begin
          iDenominator := iDenominator div 10;
          Result := True;
        end;
      end;

  else
    Assert(False);
  end;

  FPlaceDecimalDot := bCommaPresent or bCommaPressed;

  // valid key pressed?
  if not Result then
    Result := (iNumberPressed in [0..9]) or bCommaPressed;

  if Result then
    Update;
end;

function TDisplayProblemValue.ProcessSessionKeyRightToLeft(
  const Key: Word; const Mode: TProblemNumberEditStyle): Boolean;
begin
  Assert(False, 'not implemented');
  Result := False;
end;

{ TProblemDisplayCountourShape }

procedure TProblemDisplayCountourShape.Paint;
var
  X, Y, W, H, S: Integer;
begin
  Canvas.Pen := Pen;
  Canvas.Brush := Brush;
  X := Canvas.Pen.Width div 2;
  Y := X;
  W := Width - Canvas.Pen.Width + 1;
  H := Height - Canvas.Pen.Width + 1;

  if Canvas.Pen.Width = 0 then
  begin
    Dec(W);
    Dec(H);
  end;

  if W < H then
    S := W
  else
    S := H;

  if Shape in [stSquare, stRoundSquare, stCircle] then
  begin
    Inc(X, (W - S) div 2);
    Inc(Y, (H - S) div 2);
    W := S;
    H := S;
  end;

  S := S div 6;
  if S < PDCONTROL_BORDERWIDTH * 2 then
    S := PDCONTROL_BORDERWIDTH * 2;

  case Shape of
    stRectangle, stSquare:
      Canvas.Rectangle(X, Y, X + W, Y + H);
    stRoundRect, stRoundSquare:
      Canvas.RoundRect(X, Y, X + W, Y + H, S, S);
    stCircle, stEllipse:
      Canvas.Ellipse(X, Y, X + W, Y + H);
  end;
end;

{ TCustomDisplayControl}

constructor TCustomDisplayControl.Create(AOwner, AParent: TWinControl);
begin
  inherited Create(AOwner);

  Parent := AParent;
end;

procedure TCustomDisplayControl.AfterConstruction;
begin
  inherited;

  // for XP
  {$IFDEF PARENTBACKGROUNDTOFALSE}
  ParentBackGround := False;
  {$ENDIF}

  lblHelper := TLabel.Create(Self);
  lblHelper.Visible := False;
  lblHelper.Parent := Self;

  if DEBUG_ENABLE_STEALTHMODE then
    Color := clBtnFace
  else
    Color := DEFAULT_COLORS[clBackGround];

  FUpdating := False;
end;

function TCustomDisplayControl.GetTextHeight(const AFont: TFont; const AText: string): Integer;
begin
  lblHelper.Canvas.Font.Assign(AFont);
  Result := lblHelper.Canvas.TextHeight(AText);
end;

function TCustomDisplayControl.GetTextWidth(const AFont: TFont; const AText: string): Integer;
begin
  lblHelper.Canvas.Font.Assign(AFont);
  Result := lblHelper.Canvas.TextWidth(AText);
end;

function TCustomDisplayControl.GetLabelHeight(const ALabel: TLabel): Integer;
begin
  if (ALabel.Canvas.Font.Size <> ALabel.Font.Size)
    or (ALabel.Canvas.Font.Name <> ALabel.Font.Name)
    or (ALabel.Canvas.Font.Color <> ALabel.Font.Color) then
    ALabel.Canvas.Font.Assign(ALabel.Font);

  Result := ALabel.Canvas.TextHeight('abc');
end;

function TCustomDisplayControl.GetLabelWidth(const ALabel: TLabel): Integer;
begin
  if ALabel.Caption <> '' then
  begin
    if (ALabel.Canvas.Font.Size <> ALabel.Font.Size)
      or (ALabel.Canvas.Font.Name <> ALabel.Font.Name)
      or (ALabel.Canvas.Font.Color <> ALabel.Font.Color) then
      ALabel.Canvas.Font.Assign(ALabel.Font);

    Result := ALabel.Canvas.TextWidth(ALabel.Caption);

    if DEVELOP_VERSION and False then
      Assert(Result = ALabel.Width, Format('%s.Width=%d Caption=%s <> Canvas.TextWidth=%d',
        [ALabel.Name, ALabel.Width, ALabel.Caption, Result]));
  end
  else
    Result := 0;
end;

function TCustomDisplayControl.GetSpaceWidth(const AFont: TFont): Integer;
begin
  Result := GetTextWidth(AFont, ' ');
end;

procedure TCustomDisplayControl.BeginUpdate;
begin
  FUpdating := True;
end;

procedure TCustomDisplayControl.EndUpdate;
begin
  FUpdating := False;
end;

procedure TCustomDisplayControl.DoCreateLabel(var lbl: TLabel);
begin
  lbl := TLabel.Create(Owner);
  lbl.Parent := Self;
  if DEBUG_ENABLE_STEALTHMODE then
    lbl.Color := clBtnFace
  else
    lbl.Color := DEFAULT_COLORS[clBackGround];

  lbl.Transparent := False;
  // v4.3 for operators with ampersands
  lbl.ShowAccelChar := False;

  lbl.AutoSize := True;
  lbl.Alignment := taCenter;
end;

procedure TCustomDisplayControl.DoCreateShape(var shp: TShape);
begin
  shp := TShape.Create(Owner);
  shp.Parent := Self;
  shp.Shape := stRectangle;
  shp.Pen.Style := psSolid;
  shp.Brush.Style := bsSolid;
end;

class procedure TCustomDisplayControl.SetLabelCaptionAndRefresh(const ALabel: TLabel; const ANewCaption: string);
begin
  Assert(Assigned(ALabel));

  {$IFDEF WINDOWSCOMPATIBLE}
  ALabel.Caption := ANewCaption;
  {$ENDIF}

  {$IFDEF LINUXCOMPATIBLE)}
  if not SameText(ALabel.Caption, ANewCaption) then
  begin
    ALabel.Caption := ANewCaption;

    {$MESSAGE hint '[Linux] Research if explicit Update is really needed here, this depends on TControl.SetText implementation'}
    ALabel.Update;
    if Assigned(ALabel.Parent) then
      TControl(ALabel.Parent).Update;
  end;
  {$ENDIF}
end;

procedure TCustomDisplayControl.FadeLabelCaption(const AControl: TControl; const AFadeLabelStep: TPvdFadeStep;
  const ANormalColor: TColor);
var
  NewColor: TColor;
begin
  case AFadeLabelStep of
    pfsNormal: NewColor := ANormalColor;
    pfsDarker: NewColor := clSilver;
    pfsDarkest: NewColor := clGray;
    pfsHidden: NewColor := Color; // black
  else
    Assert(SHOULD_NOT_HAPPEN);
    NewColor := ANormalColor;
  end;

  if AControl is TLabel then
    TLabel(AControl).Font.Color := NewColor;

  if AControl is TShape then
  begin
    TShape(AControl).Pen.Color := NewColor;
    TShape(AControl).Brush.Color := NewColor;
  end;

  AControl.Update;
end;

function TCustomDisplayControl.CalculateMinSizeForEditValue(
  pvValue: TProblemValue; NormalFont, SmallerFont: TFont): Integer;
var
  iSize: Integer;
  pvTemp: TProblemValue;
  sText: string;
begin
  pvTemp := TProblemValue.Create;
  try
    pvTemp.CopyValues(pvValue);

    if pvTemp.iValue = 0 then
      pvTemp.iValue := 1;

    if pvTemp.iValue * 10 < MAX_PROBLEMVALUE_VALUE then
      pvTemp.iValue := pvTemp.iValue * 10;

    // v4.0.0.1 removed extra space for decimal here

    if pvTemp.eStyle = vsNormal then // means: no money-style
      // catch trailing zeros
      pvTemp.iDecimals := 0;

    if GetShowThousandSeparator then
      sText := pvTemp.GetProblemValueText([toThousandSeparator, toExcludeFraction, toExcludeUnit], True)
    else
      sText := pvTemp.GetProblemValueText([toExcludeFraction, toExcludeUnit], True);

    // v4.0.0.1 original has a decimal dot
    if (pvValue.iDecimals > 0)
      // no incorrect thousand separator present
// TODO -cRefactoring: Get this working correctly in combination with thousandseparator, perhaps use function GetDisplayTrailingDecimalSep
//    and (Pos(DecimalSeparator, sText) = 0) then
    and (pvTemp.iValue < 1000) then
      sText := sText + DecimalSeparator;

    if pvTemp.eStyle = vsFraction then
    begin
      if pvTemp.iDenominator < 1 then
        pvTemp.iDenominator := 1;

      if pvTemp.iDenominator * 10 <= MAX_FRACTION_VALUE then
        pvTemp.iDenominator := pvTemp.iDenominator * 10;
    end;

    if pvTemp.iValue < MAX_PROBLEMVALUE_VALUE then
      // can add extra char, 1 digit longer
      sText := sText + '0';

    // enforce minimum size bvlAnswer
    while Length(sText) < MIN_ANSWER_TEXTSIZE do
      sText := sText + '0';

    iSize := GetTextWidth(NormalFont, sText);

    if pvTemp.eStyle = vsFraction then
    begin
      if pvTemp.iNumerator > pvTemp.iDenominator then
        iSize := iSize + GetTextWidth(SmallerFont, IntToStr(pvTemp.iNumerator) + ' ')
          + Abs(Round(SmallerFont.Size * 0.6))
      else
        iSize := iSize + GetTextWidth(SmallerFont, IntToStr(pvTemp.iDenominator) + ' ')
          + Abs(Round(SmallerFont.Size * 0.6));
    end;

    if pvTemp.eStyle = vsUnit then
      iSize := iSize + GetTextWidth(SmallerFont, pvTemp.sUnitText);

    Result := iSize;
  finally
    pvTemp.Free;
  end;
end;

{ TProblemValueDispayControl }

constructor TProblemValueDispayControl.Create(AOwner, AParent: TWinControl);
begin
  inherited;

  // reduces flicker
  ParentColor := True;

  // other properties are set in TCustomDisplayControl
end;

procedure TProblemValueDispayControl.AfterConstruction;
begin
  inherited;

  Anchors := [akLeft, akTop];

  DoCreateLabel(lblProblemValue);
  DoCreateLabel(lblProblemNumerator);
  DoCreateLabel(lblProblemDenominator);
  DoCreateLabel(lblProblemUnit);
  DoCreateLabel(lblDebug);
  lblDebug.Font.Size := 8;

  if DEVELOP_VERSION and (not DEBUG_ENABLE_STEALTHMODE) then
  begin
    lblProblemNumerator.Color := clNavy;
    lblProblemDenominator.Color := clNavy;
  end;

  DoCreateShape(shpFrLineProblem);

  FValueFont := TFont.Create;
  FValueSmallerFont := TFont.Create;

  FDisplayValue := TDisplayProblemValue.Create;

  bvlAnswer := TProblemDisplayCountourShape.Create(Self);
  bvlAnswer.Parent := Self;
  bvlAnswer.Shape := stRoundRect;
  bvlAnswer.Pen.Style := psSolid;
  bvlAnswer.Brush.Style := bsClear;
  bvlAnswer.Pen.Width := 2;
  bvlAnswer.Visible := False;

  shpEditingContour := TProblemDisplayCountourShape.Create(Self);
  shpEditingContour.Parent := Self;
  shpEditingContour.Shape := stRoundRect;
  shpEditingContour.Pen.Style := psSolid;
  shpEditingContour.Brush.Style := bsClear;
  shpEditingContour.Pen.Width := 4;
  shpEditingContour.Pen.Color := COLOR_FOCUS;
  shpEditingContour.Visible := False;

  FFractionExtraSpace := 0;

  Init;
end;

procedure TProblemValueDispayControl.BeforeDestruction;
begin
  FValueFont.Free;
  FValueSmallerFont.Free;

  FDisplayValue.Free;

  inherited;
end;

function TProblemValueDispayControl.GetDisplayTrailingDecimalSep: Boolean;
begin
  Result := FDisplayTrailingDecimalSep;
end;

procedure TProblemValueDispayControl.SetDisplayTrailingDecimalSep(const AValue: Boolean);
begin
  // avoid unnecesary screen updates
  if AValue <> FDisplayTrailingDecimalSep then
  begin
    FDisplayTrailingDecimalSep := AValue;

    UpdateSize;
  end;
end;

function TProblemValueDispayControl.GetMakeHeightForFraction: Boolean;
begin
  Result := (FDisplayValue.eStyle = vsFraction) or FMakeHeightForFraction;
end;

procedure TProblemValueDispayControl.SetMakeHeightForFraction(const AValue: Boolean);
begin
  if AValue <> FMakeHeightForFraction then
  begin
    FMakeHeightForFraction := AValue;

    UpdateLabels;
    UpdateSize;
  end;
end;

function TProblemValueDispayControl.GetMakeWidthForFraction: Boolean;
begin
  Result := FDisplayValue.eStyle = vsFraction;
end;

procedure TProblemValueDispayControl.SetMaxControlWidth(const AValue: Integer);
begin
  if AValue <> FMaxControlWidth then
  begin
    FMaxControlWidth := AValue;
    UpdateSize;
  end;
end;

procedure TProblemValueDispayControl.SetFixedWidthValue(const AValue: Integer);
begin
  if AValue <> FFixedWidthValue then
  begin
    FFixedWidthValue := AValue;
    UpdateSize;
  end;
end;

procedure TProblemValueDispayControl.SetFractionColor(const AValue: TPdControlColorStyle);
begin
  if FFractionColor <> AValue then
  begin
    FFractionColor := AValue;

    UpdateLabels;
  end;
end;

procedure TProblemValueDispayControl.SetUnitColor(const AValue: TPdControlColorStyle);
begin
  if FUnitColor <> AValue then
  begin
    FUnitColor := AValue;

    UpdateLabels;
  end;
end;

procedure TProblemValueDispayControl.Init;
begin
  FDisplayValue.Clear;
  FAlternativeText := '';
  FOverrideDisplayValueUnitSize := 0;
  FOverrideDisplayValueUnitStyle := usNone;

  FLastEditStyle := pneNone;

  FDisplayTrailingDecimalSep := False;
  FShowAnswerZero := False;

  FValueFont.Style := [];
  FValueSmallerFont.Style := [];

  AssignValueFont(FValueFont);
  AssignDisplayValue(FDisplayValue);

  FFixedWidthValue := -1;
  FMaxControlWidth := GetAppWorkAreaWidth;
  FBorderWidth := 10;

  FMakeHeightForFraction := False;

  FFractionColor := pccsNormal;
  FUnitColor := pccsNormal;

  bvlAnswer.Pen.Color := COLOR_NORMAL;

  UpdateLabels;
  UpdateSize;
end;

procedure TProblemValueDispayControl.AssignValueFont(const AValueFont: TFont);
begin
  if (AValueFont.Size <> FValueFont.Size)
    or (AValueFont.Name <> FValueFont.Name)
    or (AValueFont.Color <> FValueFont.Color) then
  begin
    FValueFont.Assign(AValueFont);
    FValueSmallerFont.Assign(AValueFont);

    if FValueSmallerFont.Size > 12 then
      FValueSmallerFont.Size := Round(FRACTION_FONT_PERC * FValueSmallerFont.Size);

    lblProblemValue.Font.Assign(FValueFont);

    lblProblemNumerator.Font.Assign(FValueSmallerFont);
    lblProblemDenominator.Font.Assign(FValueSmallerFont);
    lblProblemUnit.Font.Assign(FValueSmallerFont);

    shpFrLineProblem.Pen.Color := FValueFont.Color;
    shpFrLineProblem.Brush.Color := FValueFont.Color;
    shpFrLineProblem.Refresh;

    shpFrLineProblem.Height := 2;
    if FValueFont.Size div 8 > 2 then
      shpFrLineProblem.Height := FValueFont.Size div 8;

    FFractionExtraSpace := GetTextWidth(FValueSmallerFont, '0'); //  Abs(Round(FValueSmallerFont.Size * 0.6));

    UpdateSize;
  end;
end;

procedure TProblemValueDispayControl.AssignDisplayValue(const ADisplayProblemValue: TProblemValue);
begin
  Assert(Assigned(ADisplayProblemValue));
  FAlternativeText := '';

  // TODO -cRefactoring: assign color somewhere else
  bvlAnswer.Pen.Color := COLOR_NORMAL;

  // value was changed
  // compare with decimals, because editing value can be 0.#### etc.
  if (not ADisplayProblemValue.ValuesAreEqualBitwise(FDisplayValue))
    or (ADisplayProblemValue.iDecimals <> FDisplayValue.iDecimals)
    or (FDisplayValue.eStyle <> ADisplayProblemValue.eStyle) then
  begin
    FDisplayValue.CopyValues(ADisplayProblemValue);

    UpdateLabels;
    UpdateSize;
  end;
end;

procedure TProblemValueDispayControl.ForceDisplayUnit(UnitStyle: TPvUnitStyle; UnitSize: TPvUnitRange);
begin
  if (FOverrideDisplayValueUnitSize <> UnitSize) or
    (FOverrideDisplayValueUnitStyle <> UnitStyle) then
  begin
    FOverrideDisplayValueUnitSize := UnitSize;
    FOverrideDisplayValueUnitStyle := UnitStyle;
  end;
end;

procedure TProblemValueDispayControl.AssignDisplayText(const ANormalText, AShortText: string);
begin
  // clear to remove fractions and units
  FDisplayValue.Clear;

  if GetTextWidth(FValueFont, ANormalText) > lblProblemValue.Width then
    FAlternativeText := AShortText
  else
    FAlternativeText := ANormalText;

  // v4.2.0 fix: fit alternative text
  if FFixedWidthValue > 0 then
    if GetTextWidth(FValueFont, FAlternativeText) > FFixedWidthValue then
      FFixedWidthValue := GetTextWidth(FValueFont, FAlternativeText);

  UpdateLabels;
  UpdateSize;
end;

function TProblemValueDispayControl.ChangeEditStyle(const AEditStyle: TProblemNumberEditStyle): Boolean;
begin
  lblProblemValue.Font.Assign(FValueFont);

  lblProblemNumerator.Font.Assign(FValueSmallerFont);
  lblProblemDenominator.Font.Assign(FValueSmallerFont);
  lblProblemUnit.Font.Assign(FValueSmallerFont);

  shpFrLineProblem.Pen.Color := FValueFont.Color;
  shpFrLineProblem.Brush.Color := FValueFont.Color;

  Result := FLastEditStyle <> AEditStyle;

  FLastEditStyle := AEditStyle;
  case FLastEditStyle of
    pneNone:
      begin

      end;

    pneValue:
      begin
        lblProblemValue.Font.Color := COLOR_FOCUS;
      end;

    pneNumerator:
      begin
        if DEBUG_PERFORM_SELFTEST then
          Assert(FDisplayValue.eStyle = vsFraction);

        lblProblemNumerator.Font.Color := COLOR_FOCUS;
      end;

    pneDenominator:
      begin
        if DEBUG_PERFORM_SELFTEST then
          Assert(FDisplayValue.eStyle = vsFraction);

        lblProblemDenominator.Font.Color := COLOR_FOCUS;
      end;

    pneUnit:
      begin
        if DEBUG_PERFORM_SELFTEST then
          Assert(FDisplayValue.eStyle = vsUnit);

        lblProblemUnit.Font.Color := COLOR_FOCUS;
      end;

  else
    Assert(False);
  end;

  bvlAnswer.Visible := AEditStyle <> pneNone;

  UpdateLabels;
  UpdateSize;

  UpdateEditContourPosition;

  if (AEditStyle <> pneNumerator) and (not FDisplayValue.NumeratorIsValid) then
    lblProblemNumerator.Font.Color := COLOR_INVALIDVALUE;
  if (AEditStyle <> pneDenominator) and (not FDisplayValue.DenominatorIsvalid) then
    lblProblemDenominator.Font.Color := COLOR_INVALIDVALUE;
end;

procedure TProblemValueDispayControl.ShowAnswerCorrectOrNot(pvCorrectAnswer: TProblemValue;
  const AAnswerIsCorrect, AStrikeOut, ARevealCorrectAnswer, AOverrideValueColor, AOverrideDenColor: Boolean);
begin
  if ENABLE_FRACTION_UNIT_COLORS then
  begin
    FFractionColor := pccsNormal;
    FUnitColor := pccsNormal;
  end;

  if AAnswerIsCorrect then
  begin
    bvlAnswer.Pen.Color := DEFAULT_COLORS[clGoodAnswer];

    lblProblemValue.Font.Color := DEFAULT_COLORS[clGoodAnswer];
    lblProblemNumerator.Font.Color := DEFAULT_COLORS[clGoodAnswer];
    lblProblemDenominator.Font.Color := DEFAULT_COLORS[clGoodAnswer];
    lblProblemUnit.Font.Color := DEFAULT_COLORS[clGoodAnswer];

    shpFrLineProblem.Brush.Color := DEFAULT_COLORS[clGoodAnswer];
    shpFrLineProblem.Pen.Color := DEFAULT_COLORS[clGoodAnswer];
  end
  else
  begin
    if ARevealCorrectAnswer and (not AAnswerIsCorrect) then
      AssignDisplayValue(pvCorrectAnswer);

    bvlAnswer.Pen.Color := DEFAULT_COLORS[clWrongAnswer];

    if
      // non-fraction
    (FDisplayValue.eStyle <> vsFraction)
      // fraction
    or ((FDisplayValue.eStyle = vsFraction) and (pvCorrectAnswer.iValue <> FDisplayValue.iValue))
      // reveal the correct answer in red/strikeout
    or (ARevealCorrectAnswer and (not AAnswerIsCorrect)) then
    begin
      lblProblemValue.Font.Color := DEFAULT_COLORS[clWrongAnswer];
      lblProblemUnit.Font.Color := DEFAULT_COLORS[clWrongAnswer];

      if AStrikeOut then
        // dont't strikeout a zero value (=empty)
        if (FDisplayValue.iValue <> 0) then
          lblProblemValue.Font.Style := [fsStrikeOut];
    end
    else
    begin
      lblProblemValue.Font.Color := COLOR_NORMAL;
      lblProblemUnit.Font.Color := COLOR_UNIT;
    end;

    shpFrLineProblem.Brush.Color := COLOR_NORMAL;
    shpFrLineProblem.Pen.Color := COLOR_NORMAL;

    if pvCorrectAnswer.iNumerator <> FDisplayValue.iNumerator then
    begin
      lblProblemNumerator.Font.Color := DEFAULT_COLORS[clWrongAnswer];
      shpFrLineProblem.Brush.Color := DEFAULT_COLORS[clWrongAnswer];
      shpFrLineProblem.Pen.Color := DEFAULT_COLORS[clWrongAnswer];

      if AStrikeOut then
        lblProblemNumerator.Font.Style := [fsStrikeOut];
    end
    else
      lblProblemNumerator.Font.Color := COLOR_NORMAL;

    if pvCorrectAnswer.iDenominator <> FDisplayValue.iDenominator then
    begin
      lblProblemDenominator.Font.Color := DEFAULT_COLORS[clWrongAnswer];
      shpFrLineProblem.Brush.Color := DEFAULT_COLORS[clWrongAnswer];
      shpFrLineProblem.Pen.Color := DEFAULT_COLORS[clWrongAnswer];

      if AStrikeOut then
        lblProblemDenominator.Font.Style := [fsStrikeOut];
    end
    else
      lblProblemDenominator.Font.Color := COLOR_NORMAL;

  end;

  if AOverrideValueColor and (pvCorrectAnswer.iValue = FDisplayValue.iValue) then
  begin
    lblProblemValue.Font.Color := COLOR_NORMAL;
    lblProblemUnit.Font.Color := COLOR_UNIT;
  end;

  if AOverrideDenColor and (pvCorrectAnswer.iDenominator = FDisplayValue.iDenominator) then
    lblProblemDenominator.Font.Color := COLOR_NORMAL;

  // needed to paint the newly assigned color
  Refresh;
end;

procedure TProblemValueDispayControl.FlashInvalidValue;
begin
  bvlAnswer.Pen.Color := COLOR_INVALIDVALUE_FLASH;
  bvlAnswer.Refresh;

  if (not FDisplayValue.NumeratorIsValid) then
  begin
    lblProblemNumerator.Font.Color := COLOR_INVALIDVALUE_FLASH;
    lblProblemNumerator.Refresh;
  end;

  if (not FDisplayValue.DenominatorIsvalid) then
  begin
    lblProblemDenominator.Font.Color := COLOR_INVALIDVALUE_FLASH;
    lblProblemDenominator.Refresh;
  end;

  Sleep(250);

  if ChangeEditStyle(FLastEditStyle) then
    Refresh;

  bvlAnswer.Pen.Color := COLOR_NORMAL;
end;

procedure TProblemValueDispayControl.FadeLabelCaptions(const AFadeLabelStep: TPvdFadeStep);
begin
  FadeLabelCaption(lblProblemValue, AFadeLabelStep, FValueFont.Color);
  FadeLabelCaption(lblProblemUnit, AFadeLabelStep, FValueFont.Color);
  FadeLabelCaption(lblProblemNumerator, AFadeLabelStep, FValueFont.Color);
  FadeLabelCaption(lblProblemDenominator, AFadeLabelStep, FValueFont.Color);
  FadeLabelCaption(shpFrLineProblem, AFadeLabelStep, FValueFont.Color);
end;

procedure TProblemValueDispayControl.UpdateLabels;
var
  iNumLabelTop, iDenLabelTop, iSpace: Integer;
  iOffset: Integer;
  sProblemValueCaption: string;
  sProblemUnitCaption: string;
  sProblemNumeratorCaption: string;
  sProblemDenominatorCaption: string;
begin
  sProblemValueCaption := lblProblemValue.Caption;
  sProblemUnitCaption := lblProblemUnit.Caption;
  sProblemNumeratorCaption := lblProblemNumerator.Caption;
  sProblemDenominatorCaption := lblProblemDenominator.Caption;

  if FLastEditStyle = pneNone then
  begin
    if GetShowThousandSeparator then
      sProblemValueCaption := FDisplayValue.GetProblemValueText([toThousandSeparator, toExcludeFraction, toExcludeUnit])
    else
      sProblemValueCaption := FDisplayValue.GetProblemValueText([toExcludeFraction, toExcludeUnit]);
  end
  else
  begin
    if GetShowThousandSeparator then
      sProblemValueCaption := FDisplayValue.GetProblemValueTextEditorStyle(
        [toThousandSeparator, toExcludeFraction, toExcludeUnit],
        FDisplayTrailingDecimalSep, {ForceUnitAsNormal} True)
    else
      sProblemValueCaption := FDisplayValue.GetProblemValueTextEditorStyle(
        [toExcludeFraction, toExcludeUnit],
        FDisplayTrailingDecimalSep, {ForceUnitAsNormal} True);

    if FDisplayValue.iValue = 0 then
    begin
      // dont't display a zero value when editing fraction
      if (FLastEditStyle = pneNumerator) or (FLastEditStyle = pneDenominator) then
        sProblemValueCaption := '';
    end;

    if FDisplayValue.iValue = 0 then
      if (not FDisplayTrailingDecimalSep) and (not FShowAnswerZero) then
        // v3.0.5 v4.0.0 dont't display an initial zero value for money
        if (FDisplayValue.eStyle = vsMoney) then
          sProblemValueCaption := '';

    if (FDisplayValue.eStyle = vsMoney) then
      sProblemValueCaption := FDisplayValue.AddCurrencySymbol(sProblemValueCaption, False);
  end;

  if FAlternativeText <> '' then
    sProblemValueCaption := FAlternativeText;

  if FDisplayValue.eStyle = vsUnit then
    sProblemUnitCaption := FDisplayValue.sUnitText
  else
    sProblemUnitCaption := '';

  // unit override
  case FOverrideDisplayValueUnitStyle of
    usNone: ; // no override, do nothing
    usLength: sProblemUnitCaption := UNIT_DISTANCE_TEXT[FOverrideDisplayValueUnitSize];
    usWeight: sProblemUnitCaption := UNIT_WEIGHT_TEXT[FOverrideDisplayValueUnitSize];
    usVolume: sProblemUnitCaption := UNIT_VOLUME_TEXT[FOverrideDisplayValueUnitSize];
  else
    Assert(False);
  end;

  if FDisplayValue.eStyle <> vsFraction then
  begin
    sProblemNumeratorCaption := '';
    sProblemDenominatorCaption := '';
  end
  else
  begin
    sProblemNumeratorCaption := IntToStr(FDisplayValue.iNumerator);
    sProblemDenominatorCaption := IntToStr(FDisplayValue.iDenominator);
  end;

  // only when editing
  if FLastEditStyle <> pneNone then
  begin
    // remove 0, answer is empty
    if not FShowAnswerZero then
      if sProblemValueCaption = '0' then
        sProblemValueCaption := '';

    if INCLUDE_PDCONTROL_SHOWEDITCURSOR then
      if FLastEditStyle = pneValue then
        sProblemValueCaption := sProblemValueCaption + PDCONTROLS_EDITCURSOR;

    SetLabelCaptionAndRefresh(lblProblemValue, sProblemValueCaption);

    if FFixedWidthValue > 0 then
      if FFixedWidthValue < lblProblemValue.Width then
        FFixedWidthValue := lblProblemValue.Width;

    // TODO -cBug: Numerator value can be >MAX_FRACTION_VALUE, so allow these higher values to be entered and displayed
    if (FDisplayValue.iNumerator > MAX_FRACTION_VALUE) or (FDisplayValue.iNumerator = 0) then
      sProblemNumeratorCaption := '';

    if (FDisplayValue.iDenominator > MAX_FRACTION_VALUE) or (FDisplayValue.iDenominator = 0) then
      sProblemDenominatorCaption := '';

    if INCLUDE_PDCONTROL_SHOWEDITCURSOR then
    begin
      if FLastEditStyle = pneNumerator then
        sProblemNumeratorCaption := sProblemNumeratorCaption + PDCONTROLS_EDITCURSOR;
      if FLastEditStyle = pneDenominator then
        sProblemDenominatorCaption := sProblemDenominatorCaption + PDCONTROLS_EDITCURSOR;
    end
    else
    begin
      sProblemNumeratorCaption := ' ' + sProblemNumeratorCaption;
      sProblemDenominatorCaption := ' ' + sProblemDenominatorCaption;
    end
  end;

  iSpace := GetSpaceWidth(FValueFont);

  if ENABLE_FRACTION_UNIT_COLORS then
    case FFractionColor of
      pccsNormal:
        lblProblemDenominator.Font.Color := COLOR_NORMAL;
      pccsProblemA:
        lblProblemDenominator.Font.Color := COLOR_PROBLEMA;
      pccsProblemB:
        lblProblemDenominator.Font.Color := COLOR_PROBLEMB;
      pccsAnswer:
        lblProblemDenominator.Font.Color := COLOR_ANSWER;
    else
      Assert(False);
    end;

  if ENABLE_FRACTION_UNIT_COLORS then
    case FUnitColor of
      pccsNormal:
        lblProblemUnit.Font.Color := COLOR_UNIT;
      pccsProblemA:
        lblProblemUnit.Font.Color := COLOR_PROBLEMA;
      pccsProblemB:
        lblProblemUnit.Font.Color := COLOR_PROBLEMB;
      pccsAnswer:
        lblProblemUnit.Font.Color := COLOR_ANSWER;
    else
      Assert(False);
    end;

  // v4.2.0 only set caption and refresh when changed, to avoid flicker
  SetLabelCaptionAndRefresh(lblProblemValue, sProblemValueCaption);
  SetLabelCaptionAndRefresh(lblProblemUnit, sProblemUnitCaption);
  SetLabelCaptionAndRefresh(lblProblemNumerator, sProblemNumeratorCaption);
  SetLabelCaptionAndRefresh(lblProblemDenominator, sProblemDenominatorCaption);

  iNumLabelTop := FBorderWidth;
  iDenLabelTop := iNumLabelTop + GetLabelHeight(lblProblemNumerator) + 3 * (shpFrLineProblem.Height);

  if bMakeHeightForFraction then
    // ( num + offset + line + offset + den ) - problem
    lblProblemValue.Top := FBorderWidth
      + (((2 * GetLabelHeight(lblProblemNumerator))
      + (3 * shpFrLineProblem.Height)
      - GetLabelHeight(lblProblemValue)) div 2)
  else
    lblProblemValue.Top := FBorderWidth;

  // lblProblemUnit aligns with bottom of lblProblemValue
  lblProblemUnit.AutoSize := True;
  lblProblemUnit.Top := lblProblemValue.Top + GetLabelHeight(lblProblemValue) - GetLabelHeight(lblProblemUnit)
    // a small correction for aligning with lblProblemValue, since font sizes differ
  - 2 - ((Abs(lblProblemValue.Font.Size) - Abs(lblProblemUnit.Font.Size)) div 6);

  lblProblemNumerator.Top := iNumLabelTop;
  lblProblemDenominator.Top := iDenLabelTop;

  shpFrLineProblem.Top := iNumLabelTop + GetLabelHeight(lblProblemNumerator) + shpFrLineProblem.Height;

  // calculate width fraction
  if FLastEditStyle = pneNone then
  begin
    if GetLabelWidth(lblProblemDenominator) > GetLabelWidth(lblProblemNumerator) then
      shpFrLineProblem.Width := GetLabelWidth(lblProblemDenominator) + FRACTION_LINE_EXTRAWIDTH
    else
      shpFrLineProblem.Width := GetLabelWidth(lblProblemNumerator) + FRACTION_LINE_EXTRAWIDTH;
  end
  else
  begin
    if GetLabelWidth(lblProblemDenominator) > GetLabelWidth(lblProblemNumerator) then
      shpFrLineProblem.Width := GetLabelWidth(lblProblemDenominator) + FRACTION_LINE_EXTRAWIDTH + FFractionExtraSpace
    else
      shpFrLineProblem.Width := GetLabelWidth(lblProblemNumerator) + FRACTION_LINE_EXTRAWIDTH + FFractionExtraSpace;

    if shpFrLineProblem.Width < FFractionExtraSpace + FRACTION_LINE_EXTRAWIDTH + FFractionExtraSpace then
      // minimum width for empty captions
      shpFrLineProblem.Width := FFractionExtraSpace + FRACTION_LINE_EXTRAWIDTH + FFractionExtraSpace;
  end;

  iOffset := 0;
  if FFixedWidthValue > 0 then
  begin
    iOffset := FFixedWidthValue - GetLabelWidth(lblProblemValue) - FBorderWidth;

    if FLastEditStyle <> pneNone then
      iOffset := iOffset - BEVEL_OFFSET;

    if (FDisplayValue.eStyle = vsFraction) or bMakeWidthForFraction then
    begin
      iOffset := iOffset - shpFrLineProblem.Width - iSpace;

      if FLastEditStyle <> pneNone then
        iOffset := iOffset - FFractionExtraSpace;
    end;

    if lblProblemUnit.Caption <> '' then
      iOffset := iOffset - GetLabelWidth(lblProblemUnit) - iSpace;

    // v4.4.0 fix: with non-proportional fonts and fractions problemvalue.left could become negative
    if iOffset < 0 then
      iOffset := 0;
  end;

  // Left properties are used for size calculation in UpdateSize
  lblProblemValue.Left := FBorderWidth + iOffset;

  lblProblemUnit.Left := lblProblemValue.Left + GetLabelWidth(lblProblemValue) + iSpace;

  shpFrLineProblem.Left := lblProblemValue.Left + GetLabelWidth(lblProblemValue) + iSpace - 2;

  lblProblemNumerator.Left := shpFrLineProblem.Left
    + (shpFrLineProblem.Width - GetLabelWidth(lblProblemNumerator)) div 2;

  lblProblemDenominator.Left := shpFrLineProblem.Left
    + (shpFrLineProblem.Width - GetLabelWidth(lblProblemDenominator)) div 2;

  shpFrLineProblem.Visible := FDisplayValue.eStyle = vsFraction;

  if INCLUDE_UNITS then
  begin
    // TODO -cUnits: lblProblemUnit is on top of other labels
    if DEVELOP_VERSION then
      // make sure this label is clearly visible, because its position is probably incorrect
      lblProblemUnit.Color := clNavy;
  end
  else
    lblProblemUnit.Visible := False;
end;

procedure TProblemValueDispayControl.UpdateEditContourPosition;
var
  iLabelTop: Integer;
begin
  case FLastEditStyle of
    pneNone:
      begin
        shpEditingContour.Visible := False;
      end;

    pneValue:
      begin
        shpEditingContour.SetBounds(
          bvlAnswer.Left + SHAPE_OFFSET,
          lblProblemValue.Top - (SHAPE_OFFSET div 2),
          lblProblemValue.Left + GetLabelWidth(lblProblemValue) - bvlAnswer.Left,
          GetLabelHeight(lblProblemValue) + (SHAPE_OFFSET)
          );

        // value-contour only visible for fraction
        shpEditingContour.Visible := FDisplayValue.eStyle = vsFraction;
      end;

    pneNumerator, pneDenominator:
      begin
        if FLastEditStyle = pneNumerator then
          iLabelTop := lblProblemNumerator.Top
        else
          iLabelTop := lblProblemDenominator.Top;

        Assert(lblProblemNumerator.Height = lblProblemDenominator.Height);

        shpEditingContour.SetBounds(
          shpFrLineProblem.Left - shpEditingContour.Pen.Width,
          iLabelTop - (SHAPE_OFFSET div 2),
          shpFrLineProblem.Width + (2 * shpEditingContour.Pen.Width),
          GetLabelHeight(lblProblemNumerator) + (SHAPE_OFFSET)
          );

        shpEditingContour.Visible := True;
      end;

    pneUnit:
      begin
        shpEditingContour.Visible := False;

        (*
        shpEditingContour.SetBounds(
           lblProblemUnit.Left - SHAPE_OFFSET,
           lblProblemUnit.Top   - ( SHAPE_OFFSET div 2 ),
           lblProblemUnit.Left + lblProblemUnit.Width,
           lblProblemUnit.Height+(  SHAPE_OFFSET )
        );
        *)
      end;

  else
    Assert(False);
  end;
end;

procedure TProblemValueDispayControl.UpdateSize;

  function _CalculateWidthAndHeight: Boolean;
  var
    iNewHeight, iNewWidth: Integer;
  begin
    if FFixedWidthValue < 0 then
    begin
      if bMakeWidthForFraction then
        iNewWidth := shpFrLineProblem.Left + shpFrLineProblem.Width + FBorderWidth
      else
      begin
        iNewWidth := lblProblemValue.Left + lblProblemValue.Width + FBorderWidth;

        if INCLUDE_UNITS and (lblProblemUnit.Caption <> '') then
          iNewWidth := lblProblemUnit.Left + lblProblemUnit.Width + FBorderWidth;
      end;
    end
    else
      iNewWidth := FFixedWidthValue;

    if bMakeHeightForFraction then
      iNewHeight := lblProblemDenominator.Top
        + GetTextHeight(FValueSmallerFont, '123qW =lblProblemDenominator.Height') + FBorderWidth
    else
      iNewHeight := lblProblemValue.Top + GetTextHeight(FValueFont, '123qW =lblProblemValue.Height') + FBorderWidth;

    Result := False;
    if Width <> iNewWidth then
    begin
      Width := iNewWidth;
      Result := True;
    end;
    if Height <> iNewHeight then
    begin
      Height := iNewHeight;
      Result := True;
    end;
  end;

begin
  if FUpdating then
    Exit;

  try
    if _CalculateWidthAndHeight then
      UpdateLabels;

    bvlAnswer.Left := 0;
    bvlAnswer.Top := 0;
    bvlAnswer.Width := Width;
    bvlAnswer.Height := Height;
  finally
    if DEVELOP_VERSION then
      lblDebug.Caption := Format(
        'FValueFont.Size=%d Left=%d Parent.ClassName=%s FFixedWidthValue=%d Width=%d Height=%d',
        [FValueFont.Size, Left, Parent.ClassName, FFixedWidthValue, Width, Height]);

    lblDebug.Font.Color := COLOR_NORMAL;
  end;
end;

{ TProblemDisplayControls }

constructor TProblemDisplayControls.Create(AOwner, AParent: TWinControl);
begin
  inherited;

  // reduces flicker
  ParentColor := True;

  // other properties are set in TCustomDisplayControl
end;

procedure TProblemDisplayControls.AfterConstruction;
begin
  inherited;

  Anchors := [akRight, akTop];

  pvdProblemA := TProblemValueDispayControl.Create(Self, Self);
  pvdProblemB := TProblemValueDispayControl.Create(Self, Self);
  pvdAnswer := TProblemValueDispayControl.Create(Self, Self);

  DoCreateLabel(lblOperator);
  DoCreateLabel(lblEquals);
  DoCreateLabel(lblDebug);
  lblDebug.Font.Size := 6;

  lblDebug.Visible := DEVELOP_VERSION;

  FDisplayProblem := TProblem.Create;
  FDisplayAnswer := TProblemValue.Create;

  FProblemFont := TFont.Create;
  FProblemSmallerFont := TFont.Create;
  FAnswerFont := TFont.Create;
  FAnswerSmallerFont := TFont.Create;

  FFixedWidthAnswer := 10;

  FMaxWidth := GetAppWorkAreaWidth - PD_MAXWIDTH_MARGIN;
  iMaxHeight := Round(GetAppWorkAreaHeight * MAXSIZE_PERC_ON_SCREEN);

  FFadeInAfterNewProblem := True;
  FGrowOnly := False;

  FProblemTypeOperators := DEFAULT_PROBLEMTYPEOPERATORS;

  Init;
end;

procedure TProblemDisplayControls.BeforeDestruction;
begin
  FDisplayProblem.Free;
  FDisplayAnswer.Free;

  FProblemFont.Free;
  FProblemSmallerFont.Free;
  FAnswerFont.Free;
  FAnswerSmallerFont.Free;

  inherited;
end;

procedure TProblemDisplayControls.BeginUpdate;
begin
  inherited;
end;

procedure TProblemDisplayControls.EndUpdate;
begin
  inherited;
end;

procedure TProblemDisplayControls.Init;
begin
  FFixedWidthProblemA := -1;
  FFixedWidthProblemB := -1;

  FShowAnswerZero := False;

  FDisplayProblem.Clear;
  FDisplayAnswer.Clear;

  pvdProblemA.Init;
  pvdProblemB.Init;
  pvdAnswer.Init;

  FProblemFont.Style := [];
  FProblemSmallerFont.Style := [];
  FAnswerFont.Style := [];
  FAnswerSmallerFont.Style := [];

  AssignProblemFont(FProblemFont);

  AssignDisplayProblem(FDisplayProblem, FDisplayAnswer, FDisplayAnswer);
  AssignEditedAnswer(FDisplayAnswer, pneNone);

  ShrinkToMinimumSize;
end;

procedure TProblemDisplayControls.ShrinkToMinimumSize;
begin
  FForceMakeHeightForFraction := False;
  pvdProblemA.bMakeHeightForFraction := GetMakeHeightForFraction;
  pvdProblemB.bMakeHeightForFraction := GetMakeHeightForFraction;
  pvdAnswer.bMakeHeightForFraction := GetMakeHeightForFraction;

  Width :=
    // right edge
  pvdAnswer.Left + pvdAnswer.Width + PDCONTROLS_BORDER_OFFSET
    // left edge
  - pvdProblemA.Left
    // borders on both sides
  + PDCONTROL_BORDERWIDTH + PDCONTROL_BORDERWIDTH;

  Height := pvdAnswer.Height;
  if pvdProblemA.Height > pvdAnswer.Height then
    Height := pvdProblemA.Height;
  if pvdProblemB.Height > pvdAnswer.Height then
    Height := pvdProblemB.Height;

  UpdateLabelPositions;
end;

procedure TProblemDisplayControls.Refresh;
begin
  inherited;

  UpdateSize;
end;

function TProblemDisplayControls.GetDisplayTrailingDecimalSep: Boolean;
begin
  Result := pvdAnswer.bDisplayTrailingDecimalSep;
end;

procedure TProblemDisplayControls.SetDisplayTrailingDecimalSep(Value: Boolean);
begin
  // avoid unnecesary screen updates
  if pvdAnswer.bDisplayTrailingDecimalSep <> Value then
  begin
    pvdAnswer.bDisplayTrailingDecimalSep := Value;

    // assuming it's pneValue, since this modifies the Value-part
    UpdateAnswerLabelCaption(pneValue);
    UpdateSize;
  end;
end;

function TProblemDisplayControls.GetShowAnswerZero: Boolean;
begin
  Result := pvdAnswer.bShowAnswerZero;
end;

procedure TProblemDisplayControls.SetShowAnswerZero(Value: Boolean);
begin
  // avoid unnecesary screen updates
  if pvdAnswer.bShowAnswerZero <> Value then
  begin
    pvdAnswer.bShowAnswerZero := Value;

    // assuming it's pneValue, since this modifies the Value-part
    UpdateAnswerLabelCaption(pneValue);
    UpdateSize;
  end;
end;

function TProblemDisplayControls.GetDebugAnswerValueText: string;
begin
  Assert(DEVELOP_VERSION, 'only for debugging');

  Result := pvdAnswer.lblProblemValue.Caption;
end;

function TProblemDisplayControls.GetDebugDisplayAnswer: TProblemValue;
begin
  Assert(DEVELOP_VERSION, 'only for debugging');

  Result := FDisplayAnswer;
end;

procedure TProblemDisplayControls.SetFixedWidthAnswer(const Value: Integer);
begin
  if Value <> FFixedWidthAnswer then
  begin
    FFixedWidthAnswer := Value;
    UpdateLabelPositions;
  end;
end;

// v4.0.0.1
procedure TProblemDisplayControls.SetMaxWidth(const Value: Integer);
begin
  Assert(Value > 0);

  if Value <> FMaxWidth then
  begin
    FMaxWidth := Value;

    UpdateSize;
  end;
end;

// v4.2.0
procedure TProblemDisplayControls.SetMaxHeight(const Value: Integer);
const
  MIN_CONTROLHEIGHT_IN_PIXELS = 150; // v4.0.0.1: 100 -> 150
begin
  Assert(Value > 0);

  if Value <> FMaxHeight then
  begin
    if Value > MIN_CONTROLHEIGHT_IN_PIXELS then
      FMaxHeight := Value
    else
      FMaxHeight := MIN_CONTROLHEIGHT_IN_PIXELS;

    UpdateSize;
  end;
end;

function TProblemDisplayControls.GetCurrentDisplayLeftOffset: Integer;
begin
  Result := pvdProblemA.Left - PDCONTROL_BORDERWIDTH
end;

function TProblemDisplayControls.GetCurrentDisplayTopOffset: Integer;
begin
  Result := pvdAnswer.Top
end;

procedure TProblemDisplayControls.SetGrowOnly(const AValue: Boolean);
begin
  if FGrowOnly <> AValue then
  begin
    FGrowOnly := AValue;

    if not FGrowOnly then
      ShrinkToMinimumSize;
  end;
end;

procedure TProblemDisplayControls.SetProblemTypeOperators(const AProblemTypeOperators: TProblemTypeOperators);
begin
  FProblemTypeOperators := AProblemTypeOperators;

  UpdateLabelCaptions;
end;

function TProblemDisplayControls.GetMakeHeightForFraction: Boolean;
begin
  Result :=
    pvdProblemA.bMakeHeightForFraction or
    pvdProblemB.bMakeHeightForFraction or
    pvdAnswer.bMakeHeightForFraction or
    FForceMakeHeightForFraction;

  if Result and FGrowOnly then
    // once a fraction is used, always return True
    // -> keep aligning top of the problem like there is a fraction
    FForceMakeHeightForFraction := True;
end;

procedure TProblemDisplayControls.UpdateAnswerLabelCaption(const AEditStyle: TProblemNumberEditStyle);
begin
  pvdAnswer.AssignValueFont(FAnswerFont);

  FLastEditStyle := AEditStyle;

  pvdAnswer.ChangeEditStyle(AEditStyle);
end;

procedure TProblemDisplayControls.HideAllLabels;
begin
  pvdProblemA.FadeLabelCaptions(pfsHidden);
  pvdProblemB.FadeLabelCaptions(pfsHidden);
  pvdAnswer.FadeLabelCaptions(pfsHidden);
  FadeLabelCaption(lblOperator, pfsHidden, FProblemFont.Color);
  FadeLabelCaption(lblEquals, pfsHidden, FProblemFont.Color);
end;

procedure TProblemDisplayControls.ShowAllLabels;
begin
  if FFadeInAfterNewProblem then
  begin
    // first pfsHidden to draw size and position changes without
    // showing this on screen (avoids flicker)
    pvdProblemA.FadeLabelCaptions(pfsHidden);
    pvdProblemB.FadeLabelCaptions(pfsHidden);
    pvdAnswer.FadeLabelCaptions(pfsHidden);

    Update;
    if Assigned(Parent) then
      Parent.Update;

    Sleep(10);

    FadeLabelCaption(lblOperator, pfsHidden, FProblemFont.Color);
    FadeLabelCaption(lblEquals, pfsHidden, FProblemFont.Color);

    Sleep(20);

    pvdProblemA.FadeLabelCaptions(pfsDarkest);
    pvdProblemB.FadeLabelCaptions(pfsDarkest);
    pvdAnswer.FadeLabelCaptions(pfsDarkest);

    FadeLabelCaption(lblOperator, pfsDarkest, FProblemFont.Color);
    FadeLabelCaption(lblEquals, pfsDarkest, FProblemFont.Color);

    Sleep(30);

    pvdProblemA.FadeLabelCaptions(pfsDarker);
    pvdProblemB.FadeLabelCaptions(pfsDarker);
    pvdAnswer.FadeLabelCaptions(pfsDarker);
    FadeLabelCaption(lblOperator, pfsDarker, FProblemFont.Color);
    FadeLabelCaption(lblEquals, pfsDarker, FProblemFont.Color);

    Sleep(30);

    pvdProblemA.FadeLabelCaptions(pfsNormal);
    pvdProblemB.FadeLabelCaptions(pfsNormal);
    pvdAnswer.FadeLabelCaptions(pfsNormal);

    Sleep(10);

    FadeLabelCaption(lblOperator, pfsNormal, FProblemFont.Color);
    FadeLabelCaption(lblEquals, pfsNormal, FProblemFont.Color);
  end
  else
  begin
    // show without fading
    pvdProblemA.FadeLabelCaptions(pfsNormal);
    pvdProblemB.FadeLabelCaptions(pfsNormal);
    pvdAnswer.FadeLabelCaptions(pfsNormal);
    FadeLabelCaption(lblOperator, pfsNormal, FProblemFont.Color);
    FadeLabelCaption(lblEquals, pfsNormal, FProblemFont.Color);
  end;
end;

procedure TProblemDisplayControls.UMShowLabelsAndB(var Message: TMessage);
begin
  ShowAllLabels;
end;

procedure TProblemDisplayControls.UpdateLabelCaptions;
begin
  pvdProblemA.UpdateLabels;

  case FDisplayProblem.iProblemType of
    PT_ADD:
      SetLabelCaptionAndRefresh(lblOperator, FProblemTypeOperators.Add);

    PT_SUBTRACT:
      SetLabelCaptionAndRefresh(lblOperator, FProblemTypeOperators.Subtract);

    PT_MULTIPLY:
      begin
        if DEBUG_PERFORM_SELFTEST then
          Assert(FDisplayProblem.pvValueB.eStyle <> vsPercentage);

        if FDisplayProblem.pvValueA.eStyle = vsPercentage then
          SetLabelCaptionAndRefresh(lblOperator, FProblemTypeOperators.MultiplyPercentage)
        else
          // normal
          SetLabelCaptionAndRefresh(lblOperator, FProblemTypeOperators.Multiply);
      end;

    PT_DIVIDE:
      SetLabelCaptionAndRefresh(lblOperator, FProblemTypeOperators.Divide);
  else
    Assert(False);
  end;

  pvdProblemB.UpdateLabels;

  SetLabelCaptionAndRefresh(lblEquals, '=');

  UpdateAnswerLabelCaption(FLastEditStyle);
end;

procedure TProblemDisplayControls.UpdateLabelPositions;
var
  iSpacing: Integer;
  iProblemTop: Integer;
begin
  iSpacing := GetSpaceWidth(FProblemFont);

  if not FGrowOnly then
  begin
    // init
    pvdProblemA.bMakeHeightForFraction := False;
    pvdProblemB.bMakeHeightForFraction := False;
    pvdAnswer.bMakeHeightForFraction := False;
  end;

  pvdProblemA.bMakeHeightForFraction := GetMakeHeightForFraction;
  pvdProblemA.Top := 0;
  pvdProblemB.bMakeHeightForFraction := GetMakeHeightForFraction;
  pvdProblemB.Top := 0;

  if GetMakeHeightForFraction then
    // ( num + offset + line + offset + den ) - problem
    iProblemTop := PDCONTROL_BORDERWIDTH + (
      (2 * GetLabelHeight(pvdProblemA.lblProblemNumerator))
      + (3 * pvdProblemA.shpFrLineProblem.Height)
      - GetLabelHeight(pvdProblemA.lblProblemValue)
      ) div 2
  else
    iProblemTop := PDCONTROL_BORDERWIDTH;

  lblOperator.Top := iProblemTop;
  lblEquals.Top := iProblemTop;

  pvdAnswer.iFixedWidth := FFixedWidthAnswer;
  pvdAnswer.Top := 0;
  pvdAnswer.bMakeHeightForFraction := GetMakeHeightForFraction;

  if True then
  begin
    // v4.2.0 needed for FGrowOnly
    // align right
    pvdAnswer.Left := Width - PDCONTROL_BORDERWIDTH - pvdAnswer.Width - PDCONTROLS_BORDER_OFFSET;

    lblEquals.Left := pvdAnswer.Left - GetSpaceWidth(FProblemFont) - GetLabelWidth(lblEquals);

    pvdProblemB.iFixedWidth := FFixedWidthProblemB;
    pvdProblemB.Left := lblEquals.Left - iSpacing - pvdProblemB.Width;

    lblOperator.Left := pvdProblemB.Left - iSpacing - GetLabelWidth(lblOperator);

    pvdProblemA.iFixedWidth := FFixedWidthProblemA;
    pvdProblemA.Left := lblOperator.Left - iSpacing - pvdProblemA.Width;
  end
  else
  begin
    // worked until v4.2.0 - code is kept here for (possible) future use
    // align left
    pvdProblemA.Left := PDCONTROL_BORDERWIDTH;
    pvdProblemA.iFixedWidth := FFixedWidthProblemA;

    lblOperator.Left := pvdProblemA.Left + pvdProblemA.Width + iSpacing;

    pvdProblemB.Left := lblOperator.Left + lblOperator.Width + iSpacing;
    pvdProblemB.iFixedWidth := FFixedWidthProblemB;

    lblEquals.Left := pvdProblemB.Left + pvdProblemB.Width + iSpacing;

    pvdAnswer.Left := GetSpaceWidth(FProblemFont) + lblEquals.Left + GetLabelWidth(lblEquals);
  end;
end;

procedure TProblemDisplayControls.UpdateSize;

  function _GetNewWidth: Integer;
  begin
    Result := Width - pvdProblemA.Left + PDCONTROL_BORDERWIDTH + PDCONTROL_BORDERWIDTH
      // this value ensures the control touches the right screen border, to avoid flicker
    + PDCONTROLS_BORDER_OFFSET
  end;

var
  iSpacing, iStep, iSize: Integer;
  iNewWidth, iNewHeight: Integer;
begin
  iSpacing := GetSpaceWidth(FProblemFont) div 2; // half a space

  BeginUpdate;
  try
    iNewHeight := pvdAnswer.Top + pvdAnswer.Height + 2;

    iNewWidth := _GetNewWidth;

    if FGrowOnly then
    begin
      if iNewWidth > Width then
        Width := iNewWidth;

      if iNewHeight > Height then
        Height := iNewHeight;

      if (Width > FMaxWidth) or (Height > FMaxHeight) then
        // before entering the while loop, shrink to the minimum size,
        // maybe/probably resizing isn't needed anymore
        ShrinkToMinimumSize;
    end
    else
    begin
      if iNewWidth <> Width then
        Width := iNewWidth;

      if iNewHeight <> Height then
        Height := iNewHeight;
    end;

    Assert(FMaxWidth > 0);

    while (
      // enforce max width
      (Width > FMaxWidth)
      // enforce max height
      or (Height > FMaxHeight)
      // until font is at smallest size possible
      ) and (FProblemFont.Size > 8) do
    begin
      iStep := 1;
      if FProblemFont.Size div 10 > 1 then
        iStep := FProblemFont.Size div 10;

      FProblemFont.Size := FProblemFont.Size - iStep;
      FAnswerFont.Size := FAnswerFont.Size - iStep;

      AssignProblemFont(FProblemFont);

      // gradually decrease extra space before the answer
      if FAnswerFont.Size + iStep > 0 then
        // relative to fontsize change%
        FFixedWidthAnswer := Trunc(FFixedWidthAnswer * FAnswerFont.Size / (FAnswerFont.Size + iStep)) - 1
      else
        FFixedWidthAnswer := Trunc(FFixedWidthAnswer * 0.9) - 1;

      iSize := CalculateMinAnswerSize(FDisplayAnswer);
      if FFixedWidthAnswer < iSize then
        FFixedWidthAnswer := iSize;

      UpdateLabelPositions;

      Width := _GetNewWidth;

      Height := pvdAnswer.Top + pvdAnswer.Height + 2;
    end;
  finally
    EndUpdate;

    if DEVELOP_VERSION then
      lblDebug.Caption := Format('%d=Left FProblemFont.Size=%d FixedW=%d iSpacing=%d lblEquals.Left=%d Width=%d',
        [Left, FProblemFont.Size, FFixedWidthAnswer, iSpacing, lblEquals.Left, Width]);

    lblDebug.Font.Color := COLOR_NORMAL;
  end;
end;

procedure TProblemDisplayControls.AssignDisplayProblem(const prProblem: TProblem;
  const pvDisplayAnswer: TProblemValue; const pvCorrectAnswerToResizeOn: TProblemValue);
var
  bValuesChanged: Boolean;
  OldDisplayAnswer: TProblemValue;
  OldAnswerStyle: TProblemNumberEditStyle;
begin
  Assert(Assigned(prProblem));

  if Assigned(pvDisplayAnswer) then
    bValuesChanged := not (FDisplayProblem.ProblemsEqual(prProblem)
      and pvDisplayAnswer.ValuesAreEqualBitwise(FDisplayAnswer))
  else
    bValuesChanged := not (FDisplayProblem.ProblemsEqual(prProblem)
      and prProblem.pvCorrectAnswer.ValuesAreEqualBitwise(FDisplayAnswer));

  if bValuesChanged or Assigned(pvCorrectAnswerToResizeOn) then
  begin
    HideAllLabels;
    try
      FDisplayProblem.CopyValues(prProblem);

      if Assigned(pvDisplayAnswer) then
        FDisplayAnswer.CopyValues(pvDisplayAnswer)
      else
        FDisplayAnswer.CopyValues(prProblem.pvCorrectAnswer);

      pvdProblemA.AssignDisplayValue(prProblem.pvValueA);
      pvdProblemB.AssignDisplayValue(prProblem.pvValueB);

      pvdAnswer.AssignDisplayValue(FDisplayAnswer);
      // reset override
      pvdAnswer.ForceDisplayUnit(usNone, 0);

      // this calcuates the initial size of control
      if Assigned(pvCorrectAnswerToResizeOn) then
      begin
        OldDisplayAnswer := TProblemValue.Create;
        OldAnswerStyle := FLastEditStyle;
        pvdAnswer.Visible := False;
        try
          // v4.2.0 pvdAnswer is not visible here, so correct answer remains hidden
          AssignEditedAnswer(pvCorrectAnswerToResizeOn, pneValue);

          // reset to empty value
          AssignEditedAnswer(OldDisplayAnswer, OldAnswerStyle);
        finally
          pvdAnswer.Visible := True;
          FreeAndNil(OldDisplayAnswer);
        end;
      end;

      UpdateLabelCaptions;
      UpdateLabelPositions;
      UpdateSize;
    finally
      // TODO -cRefactoring: Not nice, but this works for postmessage in frmMain and direct update in answerresponse
      {$IFDEF WINDOWSCOMPATIBLE}
      if FFadeInAfterNewProblem then
        PostMessage(Handle, UM_PDCONTROLS_SHOWLABELS, 0, 0)
      else
      {$ENDIF}
        ShowAllLabels;
    end;
  end;
end;

procedure TProblemDisplayControls.AssignEditedAnswer(const pvDisplayAnswer: TProblemValue;
  const EditStyle: TProblemNumberEditStyle);
var
  iSize: Integer;
begin
  Assert(FFixedWidthAnswer > 0);

  BeginUpdate;
  try
    if EditStyle = pneNone then
      if ENABLE_FRACTION_UNIT_COLORS then
        AssignColorStyle(pccsNormal, pccsNormal);

    FDisplayAnswer.CopyValues(pvDisplayAnswer);

    if (FDisplayAnswer.eStyle = vsUnit) then
    begin
      pvdAnswer.ForceDisplayUnit(FDisplayAnswer.eUnitStyle, FDisplayAnswer.iUnitSize);
      FDisplayAnswer.eStyle := vsNormal;
      FDisplayAnswer.iUnitSize := 0;
    end;

    iSize := CalculateMinAnswerSize(FDisplayAnswer);
    if (iSize > FFixedWidthAnswer) then
    begin
      // answersize way too big, resize
      FFixedWidthAnswer := iSize;
      UpdateLabelPositions;
      UpdateSize;
    end;

    pvdAnswer.AssignDisplayValue(FDisplayAnswer);
    if (not FGrowOnly) and (FLastEditStyle <> EditStyle) then
    begin
      // TODO -cRefactoring: Fix this workaround: UpdateSize is called here to make sure Left position is correct when switching to fractions
      UpdateLabelPositions;
      UpdateSize;
    end;

    FLastEditStyle := EditStyle;
    UpdateLabelCaptions;
    UpdateLabelPositions;
    // v4.2.0 the assigned answer may need the control size to grow
    UpdateSize;

    // update contour (again) after updating size
    // this fixes a misalignment of the contour shape
    pvdAnswer.UpdateEditContourPosition;

    if ENABLE_FRACTION_UNIT_COLORS then
      UpdatePdControlsColors;

    if DEVELOP_VERSION then
      lblDebug.Caption := Format('%d=Left FProblemFont.Size=%d FixedW=%d lblEquals.Left=%d Width=%d',
        [Left, FProblemFont.Size, FFixedWidthAnswer, lblEquals.Left, Width]);
  finally
    EndUpdate;
  end;
end;

procedure TProblemDisplayControls.AssignDisplayText(const NormalText, ShortText: string);
var
  OldFadeValue: Boolean;
begin
  OldFadeValue := FFadeInAfterNewProblem;
  FFadeInAfterNewProblem := False;
  try
    HideAllLabels;

    pvdAnswer.AssignDisplayText(NormalText, ShortText);

    if (pvdAnswer.Width > FFixedWidthAnswer) then
      FFixedWidthAnswer := pvdAnswer.Width;

    UpdateLabelPositions;
    UpdateSize;

    ShowAllLabels;
  finally
    FFadeInAfterNewProblem := OldFadeValue;
  end;
end;

procedure TProblemDisplayControls.UpdateFonts;
begin
  pvdProblemA.AssignValueFont(FProblemFont);
  pvdProblemB.AssignValueFont(FProblemFont);
  pvdAnswer.AssignValueFont(FAnswerFont);

  lblOperator.Font.Assign(FProblemFont);
  lblEquals.Font.Assign(FProblemFont);
end;

procedure TProblemDisplayControls.DimFontColorsAnswerCorrect;
begin
  FProblemFont.Color := clSilver;
  FProblemSmallerFont.Color := clSilver;
  FAnswerFont.Color := clGreen;
  FAnswerSmallerFont.Color := clGreen;

  UpdateFonts;
end;

procedure TProblemDisplayControls.AssignProblemFont(AProblemFont: TFont);
begin
  FProblemFont.Assign(AProblemFont);
  FProblemSmallerFont.Assign(AProblemFont);
  FAnswerFont.Assign(AProblemFont);
  FAnswerSmallerFont.Assign(AProblemFont);

  if FProblemSmallerFont.Size > 12 then
  begin
    FProblemSmallerFont.Size := Round(FRACTION_FONT_PERC * FProblemSmallerFont.Size);
    FAnswerSmallerFont.Size := Round(FRACTION_FONT_PERC * FAnswerSmallerFont.Size);
  end;

  UpdateFonts;
end;

procedure TProblemDisplayControls.UpdatePdControlsColors;
var
  ProblemAColor, ProblemBColor: TPdControlColorStyle;
begin
  if not ENABLE_FRACTION_UNIT_COLORS then
    Exit;

  // TODO -cRefactoring: Create unittest
  ProblemAColor := pccsNormal;
  ProblemBColor := pccsNormal;

  if FDisplayProblem.bContainsFractionValues then
  begin
    if (FDisplayProblem.pvValueA.eStyle = vsFraction) then
    begin
      ProblemAColor := pccsProblemA;
      if (FDisplayProblem.pvValueA.iDenominator = FDisplayAnswer.iDenominator) then
        ProblemAColor := pccsAnswer;
    end;
    if (FDisplayProblem.pvValueB.eStyle = vsFraction) then
    begin
      ProblemBColor := pccsProblemB;
      if (FDisplayProblem.pvValueB.iDenominator = FDisplayAnswer.iDenominator) then
        ProblemBColor := pccsAnswer;
    end;
    if (FDisplayProblem.pvValueA.eStyle = vsFraction) and
      (FDisplayProblem.pvValueB.eStyle = vsFraction) and
      (FDisplayProblem.pvValueA.iDenominator =
      FDisplayProblem.pvValueB.iDenominator) and
      (FDisplayProblem.pvValueA.iDenominator <> FDisplayAnswer.iDenominator) then
      // problemB.iUnitSize also <> sdSessiondata.iCurAnswerUnitSize
    begin
      // A+B same color, answer other color
      Assert(ProblemAColor = pccsProblemA);
      ProblemBColor := pccsProblemA;
    end;
  end;

  if FDisplayProblem.bContainsUnitValues then
  begin
    if (FDisplayProblem.pvValueA.eStyle = vsUnit) then
    begin
      ProblemAColor := pccsProblemA;
      if (FDisplayProblem.pvValueA.iUnitSize = FDisplayAnswer.iUnitSize) then
        ProblemAColor := pccsAnswer;
    end;
    if (FDisplayProblem.pvValueB.eStyle = vsUnit) then
    begin
      ProblemBColor := pccsProblemB;
      if (FDisplayProblem.pvValueB.iUnitSize = FDisplayAnswer.iUnitSize) then
        ProblemBColor := pccsAnswer;
    end;

    if (FDisplayProblem.pvValueA.eStyle = vsUnit) and
      (FDisplayProblem.pvValueB.eStyle = vsUnit) and
      (FDisplayProblem.pvValueA.iUnitSize =
      FDisplayProblem.pvValueB.iUnitSize) and
      (FDisplayProblem.pvValueA.iUnitSize <> FDisplayAnswer.iUnitSize) then
      // problemB.iUnitSize also <> FTypedAnswer.iUnitSize
    begin
      // A+B same color, answer other color
      Assert(ProblemAColor = pccsProblemA);
      ProblemBColor := pccsProblemA;
    end;
  end;

  AssignColorStyle(ProblemAColor, ProblemBColor);
end;

procedure TProblemDisplayControls.AssignColorStyle(ProblemAColor, ProblemBColor: TPdControlColorStyle);
begin
  if not ENABLE_FRACTION_UNIT_COLORS then
    Exit;

  pvdProblemA.eFractionColor := ProblemAColor;
  pvdProblemB.eFractionColor := ProblemBColor;
  pvdAnswer.eFractionColor := pccsAnswer;

  pvdProblemA.eUnitColor := ProblemAColor;
  pvdProblemB.eUnitColor := ProblemBColor;
  pvdAnswer.eUnitColor := pccsAnswer;
end;

procedure TProblemDisplayControls.ShowAnswerCorrectOrNot(const AAnswerIsCorrect, AStrikeOut,
  ARevealCorrectAnswer, AOverrideValueColor, AOverrideDenColor: Boolean);
begin
  pvdAnswer.ShowAnswerCorrectOrNot(FDisplayProblem.pvCorrectAnswer, AAnswerIsCorrect, AStrikeOut,
    ARevealCorrectAnswer, AOverrideValueColor, AOverrideDenColor);
end;

procedure TProblemDisplayControls.FlashInvalidValue;
begin
  pvdAnswer.FlashInvalidValue;
end;

function TProblemDisplayControls.CalculateMinAnswerSize(pvAnswer: TProblemValue): Integer;
begin
  Result := CalculateMinSizeForEditValue(pvAnswer, FAnswerFont, FAnswerSmallerFont);

  if pvdAnswer.bOverrideDisplayValueUnitStyle <> usNone then
  begin
    // unit override
    case pvdAnswer.bOverrideDisplayValueUnitStyle of
      usNone:
        Assert(False); // no override
      usLength:
        Result := Result + GetTextWidth(FAnswerSmallerFont,
          UNIT_DISTANCE_TEXT[pvdAnswer.bOverrideDisplayValueUnitSize]);
      usWeight:
        Result := Result + GetTextWidth(FAnswerSmallerFont,
          UNIT_WEIGHT_TEXT[pvdAnswer.bOverrideDisplayValueUnitSize]);
      usVolume:
        Result := Result + GetTextWidth(FAnswerSmallerFont,
          UNIT_VOLUME_TEXT[pvdAnswer.bOverrideDisplayValueUnitSize]);
    else
      Assert(False);
    end;
  end;

  if INCLUDE_PDCONTROL_SHOWEDITCURSOR and (FLastEditStyle <> pneNone) then
  begin
    Result := Result + GetTextWidth(FAnswerFont, PDCONTROLS_EDITCURSOR);
  end;
end;

function BuildScreenLayoutRecord(const AMainForm: TForm; const APdControls: TProblemDisplayControls;
  const ABottomSideTop: Integer): TSessionScreenLayoutRecord;
const
  MIN_RESPONSE_HEIGHT = 160;
  MIN_RESPONSE_WIDTH = 300;
  MIN_RESPONSE_CHANGEHEIGHTTO_HEIGHTWIDTH_SMALL_RATIO = 5.0; // minimal height:width ratio is 1:5
  MIN_RESPONSE_CHANGEHEIGHTTO_HEIGHTWIDTH_LARGE_RATIO = 6.0; // minimal height:width ratio is 1:6
  RESPONSE_CLIPART_MAXWIDTH = 220;
  PDCONTROLS_WIDTH_OFFSET = 10;
begin
  Result.iPdControlsLeft := GetAppWorkAreaWidth - APdControls.Width;

  Result.iPdControlsLeftLabelOffset := APdControls.iCurrentDisplayLeftOffset;

  Result.iPdControlsFWidthAnswer := APdControls.iFixedWidthAnswer;

  // TODO -cRefactoring: Use constant
  Result.iResponseTop :=
    // relative to problemtext
  APdControls.Top + APdControls.Height + (GetAppWorkAreaHeight div 20)
    // compensate for forms menubar
  + (AMainForm.Height - AMainForm.ClientHeight);

  Result.iResponseWidth := MIN_RESPONSE_WIDTH;

  // TODO -cRefactoring: move this calculation to a separate Get-method
  if Result.iResponseWidth < Trunc((APdControls.Width - APdControls.iCurrentDisplayLeftOffset) * 1.05)
    + PDCONTROLS_WIDTH_OFFSET + RESPONSE_CLIPART_MAXWIDTH then
    Result.iResponseWidth := Trunc((APdControls.Width - APdControls.iCurrentDisplayLeftOffset) * 1.05)
      + PDCONTROLS_WIDTH_OFFSET + RESPONSE_CLIPART_MAXWIDTH;

  if Result.iResponseWidth > GetAppWorkAreaWidth - (2 * RESPONSEFORM_OFFSET_RIGHT) then
    Result.iResponseWidth := GetAppWorkAreaWidth - (2 * RESPONSEFORM_OFFSET_RIGHT);

  Result.iResponseLeft := GetAppWorkAreaWidth - Result.iResponseWidth - RESPONSEFORM_OFFSET_RIGHT;

  Result.iResponseMaxHeight := ABottomSideTop - Result.iResponseTop;
  if Result.iResponseMaxHeight < MIN_RESPONSE_HEIGHT then
    Result.iResponseMaxHeight := MIN_RESPONSE_HEIGHT;

  Result.iResponseMinHeight := MIN_RESPONSE_HEIGHT;
  if (GetAppWorkAreaWidth <> 0)
    // response form is small: form width covers less than half of screen
  and (Result.iResponseWidth / GetAppWorkAreaWidth < 0.5) then
  begin
    if Result.iResponseWidth / MIN_RESPONSE_CHANGEHEIGHTTO_HEIGHTWIDTH_SMALL_RATIO > Result.iResponseMinHeight then
      Result.iResponseMinHeight := Trunc(Result.iResponseWidth / MIN_RESPONSE_CHANGEHEIGHTTO_HEIGHTWIDTH_SMALL_RATIO)
  end
  else
  begin
    // response form is large
    if Result.iResponseWidth / MIN_RESPONSE_CHANGEHEIGHTTO_HEIGHTWIDTH_LARGE_RATIO > Result.iResponseMinHeight then
      Result.iResponseMinHeight := Trunc(Result.iResponseWidth / MIN_RESPONSE_CHANGEHEIGHTTO_HEIGHTWIDTH_LARGE_RATIO);
  end;

  if Result.iResponseMinHeight > Result.iResponseMaxHeight then
    Result.iResponseMinHeight := Result.iResponseMaxHeight;

  Result.clrAnswerFont := DEFAULT_COLORS[clGoodAnswer];
end;

end.
