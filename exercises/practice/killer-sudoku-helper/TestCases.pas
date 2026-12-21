unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses Classes, SysUtils, FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  KillerSudokuHelperTest = class(TTestCase)
  published
    procedure _1;
    procedure _2;
    procedure _3;
    procedure _4;
    procedure _5;
    procedure _6;
    procedure _7;
    procedure _8;
    procedure _9;
    procedure cage_with_sum_45_contains_all_digits_1_9;
    procedure cage_with_only_1_possible_combination;
    procedure cage_with_several_combinations;
    procedure cage_with_several_combinations_that_is_restricted;
  end;

implementation

uses KillerSudokuHelper;

// 2aaa8f13-11b5-4054-b95c-a906e4d79fb6
procedure KillerSudokuHelperTest._1;
begin
  TapAssertTrue(Self, '1', [[1]], KillerSudokuHelper.combinations(1, 1, []));
end;

// 4645da19-9fdd-4087-a910-a6ed66823563
procedure KillerSudokuHelperTest._2;
begin
  TapAssertTrue(Self, '2', [[2]], KillerSudokuHelper.combinations(2, 1, []));
end;

// 07cfc704-f8aa-41b2-8f9a-cbefb674cb48
procedure KillerSudokuHelperTest._3;
begin
  TapAssertTrue(Self, '3', [[3]], KillerSudokuHelper.combinations(3, 1, []));
end;

// 22b8b2ba-c4fd-40b3-b1bf-40aa5e7b5f24
procedure KillerSudokuHelperTest._4;
begin
  TapAssertTrue(Self, '4', [[4]], KillerSudokuHelper.combinations(4, 1, []));
end;

// b75d16e2-ff9b-464d-8578-71f73094cea7
procedure KillerSudokuHelperTest._5;
begin
  TapAssertTrue(Self, '5', [[5]], KillerSudokuHelper.combinations(5, 1, []));
end;

// bcbf5afc-4c89-4ff6-9357-07ab4d42788f
procedure KillerSudokuHelperTest._6;
begin
  TapAssertTrue(Self, '6', [[6]], KillerSudokuHelper.combinations(6, 1, []));
end;

// 511b3bf8-186f-4e35-844f-c804d86f4a7a
procedure KillerSudokuHelperTest._7;
begin
  TapAssertTrue(Self, '7', [[7]], KillerSudokuHelper.combinations(7, 1, []));
end;

// bd09a60d-3aca-43bd-b6aa-6ccad01bedda
procedure KillerSudokuHelperTest._8;
begin
  TapAssertTrue(Self, '8', [[8]], KillerSudokuHelper.combinations(8, 1, []));
end;

// 9b539f27-44ea-4ff8-bd3d-c7e136bee677
procedure KillerSudokuHelperTest._9;
begin
  TapAssertTrue(Self, '9', [[9]], KillerSudokuHelper.combinations(9, 1, []));
end;

// 0a8b2078-b3a4-4dbd-be0d-b180f503d5c3
procedure KillerSudokuHelperTest.cage_with_sum_45_contains_all_digits_1_9;
begin
  TapAssertTrue(Self, 'Cage with sum 45 contains all digits 1:9', [[1, 2, 3, 4, 5, 6, 7, 8, 9]], KillerSudokuHelper.combinations(45, 9, []));
end;

// 2635d7c9-c716-4da1-84f1-c96e03900142
procedure KillerSudokuHelperTest.cage_with_only_1_possible_combination;
begin
  TapAssertTrue(Self, 'Cage with only 1 possible combination', [[1, 2, 4]], KillerSudokuHelper.combinations(7, 3, []));
end;

// a5bde743-e3a2-4a0c-8aac-e64fceea4228
procedure KillerSudokuHelperTest.cage_with_several_combinations;
begin
  TapAssertTrue(Self, 'Cage with several combinations', [[1, 9], [2, 8], [3, 7], [4, 6]], KillerSudokuHelper.combinations(10, 2, []));
end;

// dfbf411c-737d-465a-a873-ca556360c274
procedure KillerSudokuHelperTest.cage_with_several_combinations_that_is_restricted;
begin
  TapAssertTrue(Self, 'Cage with several combinations that is restricted', [[2, 8], [3, 7]], KillerSudokuHelper.combinations(10, 2, [1, 4]));
end;

initialization
RegisterTest(KillerSudokuHelperTest);

end.
