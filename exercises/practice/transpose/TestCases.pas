unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses Classes, SysUtils, FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  TransposeTest = class(TTestCase)
  published
    procedure empty_string;
    procedure two_characters_in_a_row;
    procedure two_characters_in_a_column;
    procedure simple;
    procedure single_line;
    procedure first_line_longer_than_second_line;
    procedure second_line_longer_than_first_line;
    procedure mixed_line_length;
    procedure square;
    procedure rectangle;
    procedure triangle;
    procedure jagged_triangle;
  end;

implementation

uses Transpose;

// 404b7262-c050-4df0-a2a2-0cb06cd6a821
procedure TransposeTest.empty_string;
var
  lines, expect : TStrArray;
begin
  lines := [];
  expect := [];
  TapAssertTrue(Self, 'empty string', expect, Transpose.transpose(lines));
end;

// a89ce8a3-c940-4703-a688-3ea39412fbcb
procedure TransposeTest.two_characters_in_a_row;
var
  lines, expect : TStrArray;
begin
  lines := ['A1'];
  expect := ['A', '1'];
  TapAssertTrue(Self, 'two characters in a row', expect, Transpose.transpose(lines));
end;

// 855bb6ae-4180-457c-abd0-ce489803ce98
procedure TransposeTest.two_characters_in_a_column;
var
  lines, expect : TStrArray;
begin
  lines := ['A', '1'];
  expect := ['A1'];
  TapAssertTrue(Self, 'two characters in a column', expect, Transpose.transpose(lines));
end;

// 5ceda1c0-f940-441c-a244-0ced197769c8
procedure TransposeTest.simple;
var
  lines, expect : TStrArray;
begin
  lines := ['ABC', '123'];
  expect := ['A1', 'B2', 'C3'];
  TapAssertTrue(Self, 'simple', expect, Transpose.transpose(lines));
end;

// a54675dd-ae7d-4a58-a9c4-0c20e99a7c1f
procedure TransposeTest.single_line;
var
  lines, expect : TStrArray;
begin
  lines := ['Single line.'];
  expect := ['S', 'i', 'n', 'g', 'l', 'e', ' ', 'l', 'i', 'n', 'e', '.'];
  TapAssertTrue(Self, 'single line', expect, Transpose.transpose(lines));
end;

// 0dc2ec0b-549d-4047-aeeb-8029fec8d5c5
procedure TransposeTest.first_line_longer_than_second_line;
var
  lines, expect : TStrArray;
begin
  lines := ['The fourth line.', 'The fifth line.'];
  expect := ['TT', 'hh', 'ee', '  ', 'ff', 'oi', 'uf', 'rt', 'th', 'h ', ' l', 'li', 'in', 'ne', 'e.', '.'];
  TapAssertTrue(Self, 'first line longer than second line', expect, Transpose.transpose(lines));
end;

// 984e2ec3-b3d3-4b53-8bd6-96f5ef404102
procedure TransposeTest.second_line_longer_than_first_line;
var
  lines, expect : TStrArray;
begin
  lines := ['The first line.', 'The second line.'];
  expect := ['TT', 'hh', 'ee', '  ', 'fs', 'ie', 'rc', 'so', 'tn', ' d', 'l ', 'il', 'ni', 'en', '.e', ' .'];
  TapAssertTrue(Self, 'second line longer than first line', expect, Transpose.transpose(lines));
end;

// eccd3784-45f0-4a3f-865a-360cb323d314
procedure TransposeTest.mixed_line_length;
var
  lines, expect : TStrArray;
begin
  lines := ['The longest line.', 'A long line.', 'A longer line.', 'A line.'];
  expect := ['TAAA', 'h   ', 'elll', ' ooi', 'lnnn', 'ogge', 'n e.', 'glr', 'ei ', 'snl', 'tei', ' .n', 'l e', 'i .', 'n', 'e', '.'];
  TapAssertTrue(Self, 'mixed line length', expect, Transpose.transpose(lines));
end;

// 85b96b3f-d00c-4f80-8ca2-c8a5c9216c2d
procedure TransposeTest.square;
var
  lines, expect : TStrArray;
begin
  lines := ['HEART', 'EMBER', 'ABUSE', 'RESIN', 'TREND'];
  expect := ['HEART', 'EMBER', 'ABUSE', 'RESIN', 'TREND'];
  TapAssertTrue(Self, 'square', expect, Transpose.transpose(lines));
end;

// b9257625-7a53-4748-8863-e08e9d27071d
procedure TransposeTest.rectangle;
var
  lines, expect : TStrArray;
begin
  lines := ['FRACTURE', 'OUTLINED', 'BLOOMING', 'SEPTETTE'];
  expect := ['FOBS', 'RULE', 'ATOP', 'CLOT', 'TIME', 'UNIT', 'RENT', 'EDGE'];
  TapAssertTrue(Self, 'rectangle', expect, Transpose.transpose(lines));
end;

// b80badc9-057e-4543-bd07-ce1296a1ea2c
procedure TransposeTest.triangle;
var
  lines, expect : TStrArray;
begin
  lines := ['T', 'EE', 'AAA', 'SSSS', 'EEEEE', 'RRRRRR'];
  expect := ['TEASER', ' EASER', '  ASER', '   SER', '    ER', '     R'];
  TapAssertTrue(Self, 'triangle', expect, Transpose.transpose(lines));
end;

// 76acfd50-5596-4d05-89f1-5116328a7dd9
procedure TransposeTest.jagged_triangle;
var
  lines, expect : TStrArray;
begin
  lines := ['11', '2', '3333', '444', '555555', '66666'];
  expect := ['123456', '1 3456', '  3456', '  3 56', '    56', '    5'];
  TapAssertTrue(Self, 'jagged triangle', expect, Transpose.transpose(lines));
end;

initialization
RegisterTest(TransposeTest);

end.
