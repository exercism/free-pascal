unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses Classes, SysUtils, FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  BinarySearchTest = class(TTestCase)
  published
    procedure finds_a_value_in_an_array_with_one_element;
    procedure finds_a_value_in_the_middle_of_an_array;
    procedure finds_a_value_at_the_beginning_of_an_array;
    procedure finds_a_value_at_the_end_of_an_array;
    procedure finds_a_value_in_an_array_of_odd_length;
    procedure finds_a_value_in_an_array_of_even_length;
    procedure identifies_that_a_value_is_not_included_in_the_array;
    procedure a_value_smaller_than_the_arrays_smallest_value_is_not_found;
    procedure a_value_larger_than_the_arrays_largest_value_is_not_found;
    procedure nothing_is_found_in_an_empty_array;
    procedure nothing_is_found_when_the_left_and_right_bounds_cross;
  end;

implementation

uses BinarySearch;

procedure TapAssertExceptionMessage(
  ACase          : TTestCase;
  const AMessage : string;
  const Expected : string;
  const AArray : TExtendedArray;
  const AValue : Extended
);
var
  JsonMsg : string;
  Actual  : string;
begin
  Actual := '';
  try
    BinarySearch.find(AArray, AValue);
  except
    on E: Exception do Actual := E.Message;
  end;
  JsonMsg := EncodeJsonMessage(AMessage, Expected, Actual);
  ACase.AssertTrue(JsonMsg, Expected = Actual);
end;

// b55c24a9-a98d-4379-a08c-2adcf8ebeee8
procedure BinarySearchTest.finds_a_value_in_an_array_with_one_element;
var
  haystack : TExtendedArray;
  needle   : Extended;
begin
  haystack := [6];
  needle := 6;
  TapAssertTrue(Self, 'finds a value in an array with one element', 0, BinarySearch.find(haystack, needle));
end;

// 73469346-b0a0-4011-89bf-989e443d503d
procedure BinarySearchTest.finds_a_value_in_the_middle_of_an_array;
var
  haystack : TExtendedArray;
  needle   : Extended;
begin
  haystack := [1, 3, 4, 6, 8, 9, 11];
  needle := 6;
  TapAssertTrue(Self, 'finds a value in the middle of an array', 3, BinarySearch.find(haystack, needle));
end;

// 327bc482-ab85-424e-a724-fb4658e66ddb
procedure BinarySearchTest.finds_a_value_at_the_beginning_of_an_array;
var
  haystack : TExtendedArray;
  needle   : Extended;
begin
  haystack := [1, 3, 4, 6, 8, 9, 11];
  needle := 1;
  TapAssertTrue(Self, 'finds a value at the beginning of an array', 0, BinarySearch.find(haystack, needle));
end;

// f9f94b16-fe5e-472c-85ea-c513804c7d59
procedure BinarySearchTest.finds_a_value_at_the_end_of_an_array;
var
  haystack : TExtendedArray;
  needle   : Extended;
begin
  haystack := [1, 3, 4, 6, 8, 9, 11];
  needle := 11;
  TapAssertTrue(Self, 'finds a value at the end of an array', 6, BinarySearch.find(haystack, needle));
end;

// f0068905-26e3-4342-856d-ad153cadb338
procedure BinarySearchTest.finds_a_value_in_an_array_of_odd_length;
var
  haystack : TExtendedArray;
  needle   : Extended;
begin
  haystack := [1, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377, 634];
  needle := 144;
  TapAssertTrue(Self, 'finds a value in an array of odd length', 9, BinarySearch.find(haystack, needle));
end;

// fc316b12-c8b3-4f5e-9e89-532b3389de8c
procedure BinarySearchTest.finds_a_value_in_an_array_of_even_length;
var
  haystack : TExtendedArray;
  needle   : Extended;
begin
  haystack := [1, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377];
  needle := 21;
  TapAssertTrue(Self, 'finds a value in an array of even length', 5, BinarySearch.find(haystack, needle));
end;

// da7db20a-354f-49f7-a6a1-650a54998aa6
procedure BinarySearchTest.identifies_that_a_value_is_not_included_in_the_array;
var
  haystack : TExtendedArray;
  needle   : Extended;
begin
  haystack := [1, 3, 4, 6, 8, 9, 11];
  needle := 7;
  TapAssertExceptionMessage(Self, 'identifies that a value is not included in the array', 'value not in array', haystack, needle);
end;

// 95d869ff-3daf-4c79-b622-6e805c675f97
procedure BinarySearchTest.a_value_smaller_than_the_arrays_smallest_value_is_not_found;
var
  haystack : TExtendedArray;
  needle   : Extended;
begin
  haystack := [1, 3, 4, 6, 8, 9, 11];
  needle := 0;
  TapAssertExceptionMessage(Self, 'a value smaller than the array''s smallest value is not found', 'value not in array', haystack, needle);
end;

// 8b24ef45-6e51-4a94-9eac-c2bf38fdb0ba
procedure BinarySearchTest.a_value_larger_than_the_arrays_largest_value_is_not_found;
var
  haystack : TExtendedArray;
  needle   : Extended;
begin
  haystack := [1, 3, 4, 6, 8, 9, 11];
  needle := 13;
  TapAssertExceptionMessage(Self, 'a value larger than the array''s largest value is not found', 'value not in array', haystack, needle);
end;

// f439a0fa-cf42-4262-8ad1-64bf41ce566a
procedure BinarySearchTest.nothing_is_found_in_an_empty_array;
var
  haystack : TExtendedArray;
  needle   : Extended;
begin
  haystack := [];
  needle := 1;
  TapAssertExceptionMessage(Self, 'nothing is found in an empty array', 'value not in array', haystack, needle);
end;

// 2c353967-b56d-40b8-acff-ce43115eed64
procedure BinarySearchTest.nothing_is_found_when_the_left_and_right_bounds_cross;
var
  haystack : TExtendedArray;
  needle   : Extended;
begin
  haystack := [1, 2];
  needle := 0;
  TapAssertExceptionMessage(Self, 'nothing is found when the left and right bounds cross', 'value not in array', haystack, needle);
end;

initialization
RegisterTest(BinarySearchTest);

end.
