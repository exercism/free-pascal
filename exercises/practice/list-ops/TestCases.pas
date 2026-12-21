unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses Classes, SysUtils, FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  ListOpsTest = class(TTestCase)
  published
    procedure empty_lists;
    procedure list_to_empty_list;
    procedure empty_list_to_list;
    procedure non_empty_lists;
    procedure concatenate_a_list_of_lists_empty_list;
    procedure list_of_lists;
    procedure filter_list_returning_only_values_that_satisfy_the_filter_function_empty_list;
    procedure filter_list_returning_only_values_that_satisfy_the_filter_function_non_empty_list;
    procedure returns_the_length_of_a_list_empty_list;
    procedure returns_the_length_of_a_list_non_empty_list;
    procedure return_a_list_of_elements_whose_values_equal_the_list_value_transformed_by_the_mapping_function_empty_list;
    procedure return_a_list_of_elements_whose_values_equal_the_list_value_transformed_by_the_mapping_function_non_empty_list;
    procedure folds_reduces_the_given_list_from_the_left_with_a_function_empty_list;
    procedure folds_reduces_the_given_list_from_the_left_with_a_function_direction_independent_function_applied_to_non_empty_list;
    procedure folds_reduces_the_given_list_from_the_right_with_a_function_empty_list;
    procedure folds_reduces_the_given_list_from_the_right_with_a_function_direction_independent_function_applied_to_non_empty_list;
    procedure reverse_the_elements_of_the_list_empty_list;
    procedure non_empty_even_length_list;
    procedure non_empty_odd_length_list;
    procedure list_of_lists_is_not_flattened;
    procedure folds_reduces_the_given_list_from_the_left_with_a_function_direction_dependent_function_applied_to_non_empty_list;
    procedure folds_reduces_the_given_list_from_the_right_with_a_function_direction_dependent_function_applied_to_non_empty_list;
    procedure strings_to_upper_case;
    procedure non_upper_case_strings;
    procedure strings;
  end;

implementation

uses ListOps;

type
  TIntListOps    = specialize TListOps<integer>;
  TIntArrListOps = specialize TListOps<TIntArray>;
  TStrListOps    = specialize TListOps<string>;

function IsOdd(const el: integer): boolean;
begin
  result := (el mod 2) = 1;
end;

function PlusOne(const el: integer): integer;
begin
  result := el + 1;
end;

function Add(const acc, el: integer): integer;
begin
  result := acc + el;
end;

function Multiply(const acc, el: integer): integer;
begin
  result := acc * el;
end;

function Divide(const acc, el: integer): integer;
begin
  result := el div acc;
end;

function ToUpper(const el: string): string;
begin
  result := UpperCase(el);
end;

function IsNotAllUpper(const el: string): boolean;
begin
  result := UpperCase(el) <> el;
end;

// 485b9452-bf94-40f7-a3db-c3cf4850066a
procedure ListOpsTest.empty_lists;
var
  expect : TIntArray;
begin
  expect := [];
  TapAssertTrue(Self, 'empty lists', expect, TIntListOps.append(nil, nil));
end;

// 2c894696-b609-4569-b149-8672134d340a
procedure ListOpsTest.list_to_empty_list;
var
  list2 : TIntArray;
  expect : TIntArray;
begin
  list2 := [1, 2, 3, 4];
  expect := [1, 2, 3, 4];
  TapAssertTrue(Self, 'list to empty list', expect, TIntListOps.append(nil, list2));
end;

// e842efed-3bf6-4295-b371-4d67a4fdf19c
procedure ListOpsTest.empty_list_to_list;
var
  list1 : TIntArray;
  expect : TIntArray;
begin
  list1 := [1, 2, 3, 4];
  expect := [1, 2, 3, 4];
  TapAssertTrue(Self, 'empty list to list', expect, TIntListOps.append(list1, nil));
end;

// 71dcf5eb-73ae-4a0e-b744-a52ee387922f
procedure ListOpsTest.non_empty_lists;
var
  list1 : TIntArray;
  list2 : TIntArray;
  expect : TIntArray;
begin
  list1 := [1, 2];
  list2 := [2, 3, 4, 5];
  expect := [1, 2, 2, 3, 4, 5];
  TapAssertTrue(Self, 'non-empty lists', expect, TIntListOps.append(list1, list2));
end;

// 28444355-201b-4af2-a2f6-5550227bde21
procedure ListOpsTest.concatenate_a_list_of_lists_empty_list;
var
  expect : TIntArray;
begin
  expect := [];
  TapAssertTrue(Self, 'empty list', expect, TIntListOps.concat(nil));
end;

// 331451c1-9573-42a1-9869-2d06e3b389a9
procedure ListOpsTest.list_of_lists;
var
  lists : TIntArray2D;
  expect : TIntArray;
begin
  lists := [[1, 2], [3], [], [4, 5, 6]];
  expect := [1, 2, 3, 4, 5, 6];
  TapAssertTrue(Self, 'list of lists', expect, TIntListOps.concat(lists));
end;

// 0524fba8-3e0f-4531-ad2b-f7a43da86a16
procedure ListOpsTest.filter_list_returning_only_values_that_satisfy_the_filter_function_empty_list;
var
  expect : TIntArray;
begin
  expect := [];
  TapAssertTrue(Self, 'empty list', expect, TIntListOps.filter(nil, @IsOdd));
end;

// 88494bd5-f520-4edb-8631-88e415b62d24
procedure ListOpsTest.filter_list_returning_only_values_that_satisfy_the_filter_function_non_empty_list;
var
  list : TIntArray;
  expect : TIntArray;
begin
  list := [1, 2, 3, 5];
  expect := [1, 3, 5];
  TapAssertTrue(Self, 'non-empty list', expect, TIntListOps.filter(list, @IsOdd));
end;

// 1cf0b92d-8d96-41d5-9c21-7b3c37cb6aad
procedure ListOpsTest.returns_the_length_of_a_list_empty_list;
begin
  TapAssertTrue(Self, 'empty list', 0, TIntListOps.len(nil));
end;

// d7b8d2d9-2d16-44c4-9a19-6e5f237cb71e
procedure ListOpsTest.returns_the_length_of_a_list_non_empty_list;
var
  list : TIntArray;
begin
  list := [1, 2, 3, 4];
  TapAssertTrue(Self, 'non-empty list', 4, TIntListOps.len(list));
end;

// c0bc8962-30e2-4bec-9ae4-668b8ecd75aa
procedure ListOpsTest.return_a_list_of_elements_whose_values_equal_the_list_value_transformed_by_the_mapping_function_empty_list;
var
  expect : TIntArray;
begin
  expect := [];
  TapAssertTrue(Self, 'empty list', expect, TIntListOps.map(nil, @PlusOne));
end;

// 11e71a95-e78b-4909-b8e4-60cdcaec0e91
procedure ListOpsTest.return_a_list_of_elements_whose_values_equal_the_list_value_transformed_by_the_mapping_function_non_empty_list;
var
  list : TIntArray;
  expect : TIntArray;
begin
  list := [1, 3, 5, 7];
  expect := [2, 4, 6, 8];
  TapAssertTrue(Self, 'non-empty list', expect, TIntListOps.map(list, @PlusOne));
end;

// 36549237-f765-4a4c-bfd9-5d3a8f7b07d2
procedure ListOpsTest.folds_reduces_the_given_list_from_the_left_with_a_function_empty_list;
begin
  TapAssertTrue(Self, 'empty list', 2, TIntListOps.foldl(nil, 2, @Multiply));
end;

// 7a626a3c-03ec-42bc-9840-53f280e13067
procedure ListOpsTest.folds_reduces_the_given_list_from_the_left_with_a_function_direction_independent_function_applied_to_non_empty_list;
var
  list : TIntArray;
begin
  list := [1, 2, 3, 4];
  TapAssertTrue(Self, 'direction independent function applied to non-empty list', 15, TIntListOps.foldl(list, 5, @Add));
end;

// 17214edb-20ba-42fc-bda8-000a5ab525b0
procedure ListOpsTest.folds_reduces_the_given_list_from_the_right_with_a_function_empty_list;
begin
  TapAssertTrue(Self, 'empty list', 2, TIntListOps.foldr(nil, 2, @Multiply));
end;

// e1c64db7-9253-4a3d-a7c4-5273b9e2a1bd
procedure ListOpsTest.folds_reduces_the_given_list_from_the_right_with_a_function_direction_independent_function_applied_to_non_empty_list;
var
  list : TIntArray;
begin
  list := [1, 2, 3, 4];
  TapAssertTrue(Self, 'direction independent function applied to non-empty list', 15, TIntListOps.foldr(list, 5, @Add));
end;

// 94231515-050e-4841-943d-d4488ab4ee30
procedure ListOpsTest.reverse_the_elements_of_the_list_empty_list;
var
  expect : TIntArray;
begin
  expect := [];
  TapAssertTrue(Self, 'empty list', expect, TIntListOps.reverse(nil));
end;

// fcc03d1e-42e0-4712-b689-d54ad761f360
procedure ListOpsTest.non_empty_even_length_list;
var
  list : TIntArray;
  expect : TIntArray;
begin
  list := [1, 3, 5, 7];
  expect := [7, 5, 3, 1];
  TapAssertTrue(Self, 'non-empty even-length list', expect, TIntListOps.reverse(list));
end;

// 64d77184-5f74-4845-b158-545d2dd2df98
procedure ListOpsTest.non_empty_odd_length_list;
var
  list : TIntArray;
  expect : TIntArray;
begin
  list := [1, 3, 5, 7, 9, 11, 13];
  expect := [13, 11, 9, 7, 5, 3, 1];
  TapAssertTrue(Self, 'non-empty odd-length list', expect, TIntListOps.reverse(list));
end;

// 40872990-b5b8-4cb8-9085-d91fc0d05d26
procedure ListOpsTest.list_of_lists_is_not_flattened;
var
  list : TIntArray2D;
  expect : TIntArray2D;
begin
  list := [[1, 2], [3], [], [4, 5, 6]];
  expect := [[4, 5, 6], [], [3], [1, 2]];
  TapAssertTrue(Self, 'list of lists is not flattened', expect, TIntArrListOps.reverse(list));
end;

procedure ListOpsTest.folds_reduces_the_given_list_from_the_left_with_a_function_direction_dependent_function_applied_to_non_empty_list;
var
  list : TIntArray;
begin
  list := [25, 20, 39, 41];
  TapAssertTrue(Self, 'direction dependent function applied to non-empty list', 4, TIntListOps.foldl(list, 5, @Divide));
end;

procedure ListOpsTest.folds_reduces_the_given_list_from_the_right_with_a_function_direction_dependent_function_applied_to_non_empty_list;
var
  list : TIntArray;
begin
  list := [25, 20, 39, 41];
  TapAssertTrue(Self, 'direction dependent function applied to non-empty list', 5, TIntListOps.foldr(list, 5, @Divide));
end;

procedure ListOpsTest.strings_to_upper_case;
var
  list : TStrArray;
  expect : TStrArray;
begin
  list := ['The', 'heart', 'has', 'its', 'reasons', 'which', 'reason', 'knows', 'not'];
  expect := ['THE', 'HEART', 'HAS', 'ITS', 'REASONS', 'WHICH', 'REASON', 'KNOWS', 'NOT'];
  TapAssertTrue(Self, 'strings to upper case', expect, TStrListOps.map(list, @ToUpper));
end;

procedure ListOpsTest.non_upper_case_strings;
var
  list : TStrArray;
  expect : TStrArray;
begin
  list := ['Kind', 'words', 'DO', 'not', 'cost', 'MUCH', 'Yet', 'THEY', 'accomplish', 'MUCH'];
  expect := ['Kind', 'words', 'not', 'cost', 'Yet', 'accomplish'];
  TapAssertTrue(Self, 'non upper case strings', expect, TStrListOps.filter(list, @IsNotAllUpper));
end;

procedure ListOpsTest.strings;
var
  list : TStrArray;
  expect : TStrArray;
begin
  list := ['when', 'intuition', 'and', 'logic', 'agree', 'you', 'are', 'always', 'right'];
  expect := ['right', 'always', 'are', 'you', 'agree', 'logic', 'and', 'intuition', 'when'];
  TapAssertTrue(Self, 'strings', expect, TStrListOps.reverse(list));
end;

initialization
RegisterTest(ListOpsTest);

end.
