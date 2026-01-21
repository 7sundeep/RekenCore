unit ProblemRemedialClasses_Tests;

{------------------------------------------------------------------------------+
+-< Original filename: ProblemRemedialClasses_Tests.pas                        |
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
  TestFramework,
  ProblemRemedialClasses,
  ProblemValueClasses,
  ProblemValueTypes,
  ProblemScenarioClasses,
  ProblemRemedialTypes;

type
  TRemedialProblemsBuilderTests = class(TBaseProblemTestCase)
  private
    FBuilder: TRemedialProblemsBuilder;
  public
    procedure SetUp; override;
    procedure TearDown; override;

    procedure CreateRemedialProblems_ShouldCreateRemedialProblems_For(const AProblemAsString: string); overload;
    procedure CreateRemedialProblems_ShouldCreateRemedialProblems_For(const AProblem: TProblem); overload;

    // fails, known issue, it is not easy to create meaningful remedial problems for single fractions
    procedure CreateRemedialProblems_ShouldCreateRemedialProblems_ForSingleFractions;
  published
    procedure CreateRemedialProblems_ShouldCreateRemedialProblems_SmokeTest;
    procedure CreateRemedialProblems_ShouldLeaveReadOnly_AsItWas;
  end;

implementation

{ TRemedialProblemsBuilderTests }

procedure TRemedialProblemsBuilderTests.SetUp;
begin
  inherited;

  FBuilder := TRemedialProblemsBuilder.Create;
  FBuilder.oBuilderOptions.ResetOptions;
end;

procedure TRemedialProblemsBuilderTests.TearDown;
begin
  FreeAndNil(FBuilder);

  inherited;
end;

procedure TRemedialProblemsBuilderTests.CreateRemedialProblems_ShouldCreateRemedialProblems_For(const AProblemAsString: string);
var
  Problem: TProblem;
begin
  Problem := TProblem.Create;
  try
    Problem.ParseFromString(AProblemAsString, DEFAULT_PROBLEMTYPEOPERATORS);

    Problem.SetReadOnly;

    CreateRemedialProblems_ShouldCreateRemedialProblems_For(Problem);
  finally
    FreeAndNil(Problem);
  end;
end;

procedure TRemedialProblemsBuilderTests.CreateRemedialProblems_ShouldCreateRemedialProblems_For(const AProblem: TProblem);
var
  i: Integer;
begin
  FBuilder.Clear;
  CheckEquals(0, FBuilder.iItemCount, AProblem.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));
  Assert(FBuilder.oBuilderOptions.iOptionMaxNumber > 0);

  FBuilder.CreateRemedialProblems(AProblem, {AnswerUnitSize} 0);

  CheckNotEquals(0, FBuilder.iItemCount, AProblem.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS));

  for i := 0 to FBuilder.Count - 1 do
    CheckFalse(AProblem.ProblemsEqual(FBuilder.Items[i]), 'A problem identical to source problem was generated: '
      + AProblem.GetAsSimpleText(DEFAULT_PROBLEMTYPEOPERATORS) + ' List: ' + TProblemScenarioUtils.GetProblemListAsText(FBuilder));
end;

procedure TRemedialProblemsBuilderTests.CreateRemedialProblems_ShouldCreateRemedialProblems_SmokeTest;
var
  OldValue: Boolean;
begin
  OldValue := PROBLEMVALUE_DEBUGGING;
  PROBLEMVALUE_DEBUGGING := True;
  try
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('1234+1234');
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('5678-1234');
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('45*67');
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('12300/25');

    CreateRemedialProblems_ShouldCreateRemedialProblems_For('1.234+1.234');
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('5.678-1.234');
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('4.5*6.7');
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('12.5/2.5');

    CreateRemedialProblems_ShouldCreateRemedialProblems_For('9 1|10 + 12 2|5');
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('56 3|4 - 12 1|2');
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('4 1|5 * 67 1|2');
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('12 1|3 / 2 1|4');

    CreateRemedialProblems_ShouldCreateRemedialProblems_For('$25.25+$1.30');
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('$25.25-$1.30');
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('3 * $25.25');
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('$75.75 / 3');

    CreateRemedialProblems_ShouldCreateRemedialProblems_For('50%*67');
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('50%*$67.00');

    // large values
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('9990990+8008');
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('8999990+100008');
    CreateRemedialProblems_ShouldCreateRemedialProblems_For('8.999987+1.000011');
  finally
    PROBLEMVALUE_DEBUGGING := OldValue;
  end;
end;

procedure TRemedialProblemsBuilderTests.CreateRemedialProblems_ShouldCreateRemedialProblems_ForSingleFractions;
begin
  CreateRemedialProblems_ShouldCreateRemedialProblems_For('9 1|10 + 12');
  CreateRemedialProblems_ShouldCreateRemedialProblems_For('56 3|4 - 12');
  CreateRemedialProblems_ShouldCreateRemedialProblems_For('4 1|5 * 67');
  CreateRemedialProblems_ShouldCreateRemedialProblems_For('12 1|3 / 2');

  CreateRemedialProblems_ShouldCreateRemedialProblems_For('50%*6 1|7');

  CreateRemedialProblems_ShouldCreateRemedialProblems_For('1|2 * $67.00');
end;

procedure TRemedialProblemsBuilderTests.CreateRemedialProblems_ShouldLeaveReadOnly_AsItWas;
var
  Problem: TProblem;
begin
  Problem := TProblem.Create;
  try
    Problem.ParseFromString('1234+1234', DEFAULT_PROBLEMTYPEOPERATORS);

    Assert(not Problem.bReadOnly, 'pre-requisite');
    FBuilder.CreateRemedialProblems(Problem, {AnswerUnitSize} 0);
    // test
    CheckFalse(Problem.bReadOnly);

    FBuilder.Clear;
    Problem.SetReadOnly;
    Assert(Problem.bReadOnly, 'pre-requisite');
    FBuilder.CreateRemedialProblems(Problem, {AnswerUnitSize} 0);
    // test
    CheckTrue(Problem.bReadOnly);

  finally
    FreeAndNil(Problem);
  end;
end;

initialization
  TestFramework.RegisterTest('Problems', TRemedialProblemsBuilderTests.Suite);

end.
