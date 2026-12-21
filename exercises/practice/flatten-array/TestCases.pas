unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses Classes, SysUtils, FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  FlattenArrayTest = class(TTestCase)
  published
    procedure empty;
    procedure no_nesting;
    procedure flattens_a_nested_array;
    procedure flattens_array_with_just_integers_present;
    procedure _5_level_nesting;
    procedure _5_level_nesting_with_multiple_nested_arrays;
    procedure null_values_are_omitted_from_the_final_result;
    procedure consecutive_null_values_at_the_front_of_the_array_are_omitted_from_the_final_result;
    procedure consecutive_null_values_in_the_middle_of_the_array_are_omitted_from_the_final_result;
    procedure _4_level_nested_array_with_null_values;
    procedure all_values_in_nested_array_are_null;
  end;

implementation

uses FlattenArray;

type
  TIntElement = class(TInterfacedObject, IElement)
    fValue : integer;
    constructor create(const v : integer);
    function isArray : boolean;
    function asInt   : integer;
    function asArr   : TIElements;
  end;

  TArrElement = class(TInterfacedObject, IElement)
    fElements : TIElements;
    constructor create(const e : array of IElement);
    function isArray : boolean;
    function asInt   : integer;
    function asArr   : TIElements;
  end;

constructor TIntElement.create(const v : integer);
begin
  fValue := v;
end;

function TIntElement.isArray : boolean;
begin
  result := false;
end;

function TIntElement.asInt : integer;
begin
  result := fValue;
end;

function TIntElement.asArr : TIElements;
begin
  result := nil;
end;

constructor TArrElement.create(const e : array of IElement);
var
  i : integer;
begin
  fElements := nil;
  SetLength(fElements, length(e));
  for i := Low(e) to High(e) do
    fElements[i] := e[i];
end;

function TArrElement.isArray : boolean;
begin
  result := true;
end;

function TArrElement.asInt : integer;
begin
  result := 0;
end;

function TArrElement.asArr : TIElements;
begin
  result := fElements;
end;

function intEl(const value : integer) : IElement;
begin
  result := TIntElement.create(value);
end;

function arrEl(const elements : array of IElement) : IElement;
begin
  result := TArrElement.create(elements);
end;

// 8c71dabd-da60-422d-a290-4a571471fb14
procedure FlattenArrayTest.empty;
var
  arr    : TIElements;
  expect : TIntArray;
begin
  arr := [];
  expect := [];
  TapAssertTrue(Self, 'empty', expect, FlattenArray.flatten(arr));
end;

// d268b919-963c-442d-9f07-82b93f1b518c
procedure FlattenArrayTest.no_nesting;
var
  arr    : TIElements;
  expect : TIntArray;
begin
  arr := [
    intEl(0),
    intEl(1),
    intEl(2)
  ];
  expect := [0, 1, 2];
  TapAssertTrue(Self, 'no nesting', expect, FlattenArray.flatten(arr));
end;

// 3f15bede-c856-479e-bb71-1684b20c6a30
procedure FlattenArrayTest.flattens_a_nested_array;
var
  arr    : TIElements;
  expect : TIntArray;
begin
  arr := [
    arrEl([
      arrEl([])
    ])
  ];
  expect := [];
  TapAssertTrue(Self, 'flattens a nested array', expect, FlattenArray.flatten(arr));
end;

// c84440cc-bb3a-48a6-862c-94cf23f2815d
procedure FlattenArrayTest.flattens_array_with_just_integers_present;
var
  arr    : TIElements;
  expect : TIntArray;
begin
  arr := [
    intEl(1),
    arrEl([
      intEl(2),
      intEl(3),
      intEl(4),
      intEl(5),
      intEl(6),
      intEl(7)
    ]),
    intEl(8)
  ];
  expect := [1, 2, 3, 4, 5, 6, 7, 8];
  TapAssertTrue(Self, 'flattens array with just integers present', expect, FlattenArray.flatten(arr));
end;

// d3d99d39-6be5-44f5-a31d-6037d92ba34f
procedure FlattenArrayTest._5_level_nesting;
var
  arr    : TIElements;
  expect : TIntArray;
begin
  arr := [
    intEl(0),
    intEl(2),
    arrEl([
      arrEl([
        intEl(2),
        intEl(3)
      ]),
      intEl(8),
      intEl(100),
      intEl(4),
      arrEl([
        arrEl([
          arrEl([
            intEl(50)
          ])
        ])
      ])
    ]),
    intEl(-2)
  ];
  expect := [0, 2, 2, 3, 8, 100, 4, 50, -2];
  TapAssertTrue(Self, '5 level nesting', expect, FlattenArray.flatten(arr));
end;

// d572bdba-c127-43ed-bdcd-6222ac83d9f7
procedure FlattenArrayTest._5_level_nesting_with_multiple_nested_arrays;
var
  arr    : TIElements;
  expect : TIntArray;
begin
  arr := [
    intEl(1),
    arrEl([
      intEl(2),
      arrEl([
        arrEl([
          intEl(3)
        ])
      ]),
      arrEl([
        intEl(4),
        arrEl([
          arrEl([
            intEl(5)
          ])
        ])
      ]),
      intEl(6),
      intEl(7)
    ]),
    intEl(8)
  ];
  expect := [1, 2, 3, 4, 5, 6, 7, 8];
  TapAssertTrue(Self, '5 level nesting with multiple nested arrays', expect, FlattenArray.flatten(arr));
end;

// 0705a8e5-dc86-4cec-8909-150c5e54fa9c
procedure FlattenArrayTest.null_values_are_omitted_from_the_final_result;
var
  arr    : TIElements;
  expect : TIntArray;
begin
  arr := [
    intEl(1),
    intEl(2),
    nil
  ];
  expect := [1, 2];
  TapAssertTrue(Self, 'null values are omitted from the final result', expect, FlattenArray.flatten(arr));
end;

// bc72da10-5f55-4ada-baf3-50e4da02ec8e
procedure FlattenArrayTest.consecutive_null_values_at_the_front_of_the_array_are_omitted_from_the_final_result;
var
  arr    : TIElements;
  expect : TIntArray;
begin
  arr := [
    nil,
    nil,
    intEl(3)
  ];
  expect := [3];
  TapAssertTrue(Self, 'consecutive null values at the front of the array are omitted from the final result', expect, FlattenArray.flatten(arr));
end;

// 6991836d-0d9b-4703-80a0-3f1f23eb5981
procedure FlattenArrayTest.consecutive_null_values_in_the_middle_of_the_array_are_omitted_from_the_final_result;
var
  arr    : TIElements;
  expect : TIntArray;
begin
  arr := [
    intEl(1),
    nil,
    nil,
    intEl(4)
  ];
  expect := [1, 4];
  TapAssertTrue(Self, 'consecutive null values in the middle of the array are omitted from the final result', expect, FlattenArray.flatten(arr));
end;

// dc90a09c-5376-449c-a7b3-c2d20d540069
procedure FlattenArrayTest._4_level_nested_array_with_null_values;
var
  arr    : TIElements;
  expect : TIntArray;
begin
  arr := [
    intEl(0),
    intEl(2),
    arrEl([
      arrEl([
        intEl(2),
        intEl(3)
      ]),
      intEl(8),
      arrEl([
        arrEl([
          intEl(100)
        ])
      ]),
      nil,
      arrEl([
        arrEl([
          nil
        ])
      ])
    ]),
    intEl(-2)
  ];
  expect := [0, 2, 2, 3, 8, 100, -2];
  TapAssertTrue(Self, '4 level nested array with null values', expect, FlattenArray.flatten(arr));
end;

// 51f5d9af-8f7f-4fb5-a156-69e8282cb275
procedure FlattenArrayTest.all_values_in_nested_array_are_null;
var
  arr    : TIElements;
  expect : TIntArray;
begin
  arr := [
    nil,
    arrEl([
      arrEl([
        arrEl([
          nil
        ])
      ])
    ]),
    nil,
    nil,
    arrEl([
      arrEl([
        nil,
        nil
      ]),
      nil
    ]),
    nil
  ];
  expect := [];
  TapAssertTrue(Self, 'all values in nested array are null', expect, FlattenArray.flatten(arr));
end;

initialization
RegisterTest(FlattenArrayTest);

end.
