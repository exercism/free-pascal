unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses Classes, SysUtils, FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  ResistorColorTrioTest = class(TTestCase)
  published
    procedure orange_and_orange_and_black;
    procedure blue_and_grey_and_brown;
    procedure red_and_black_and_red;
    procedure green_and_brown_and_orange;
    procedure yellow_and_violet_and_yellow;
    procedure blue_and_violet_and_blue;
    procedure minimum_possible_value;
    procedure maximum_possible_value;
    procedure first_two_colors_make_an_invalid_octal_number;
    procedure ignore_extra_colors;
    procedure orange_and_orange_and_red;
    procedure orange_and_orange_and_green;
    procedure white_and_white_and_violet;
    procedure white_and_white_and_grey;
  end;

implementation

uses ResistorColorTrio;

// d6863355-15b7-40bb-abe0-bfb1a25512ed
procedure ResistorColorTrioTest.orange_and_orange_and_black;
begin
  TapAssertTrue(Self, 'Orange and orange and black', '33 ohms', ResistorColorTrio.resistance(['orange', 'orange', 'black']));
end;

// 1224a3a9-8c8e-4032-843a-5224e04647d6
procedure ResistorColorTrioTest.blue_and_grey_and_brown;
begin
  TapAssertTrue(Self, 'Blue and grey and brown', '680 ohms', ResistorColorTrio.resistance(['blue', 'grey', 'brown']));
end;

// b8bda7dc-6b95-4539-abb2-2ad51d66a207
procedure ResistorColorTrioTest.red_and_black_and_red;
begin
  TapAssertTrue(Self, 'Red and black and red', '2 kiloohms', ResistorColorTrio.resistance(['red', 'black', 'red']));
end;

// 5b1e74bc-d838-4eda-bbb3-eaba988e733b
procedure ResistorColorTrioTest.green_and_brown_and_orange;
begin
  TapAssertTrue(Self, 'Green and brown and orange', '51 kiloohms', ResistorColorTrio.resistance(['green', 'brown', 'orange']));
end;

// f5d37ef9-1919-4719-a90d-a33c5a6934c9
procedure ResistorColorTrioTest.yellow_and_violet_and_yellow;
begin
  TapAssertTrue(Self, 'Yellow and violet and yellow', '470 kiloohms', ResistorColorTrio.resistance(['yellow', 'violet', 'yellow']));
end;

// 5f6404a7-5bb3-4283-877d-3d39bcc33854
procedure ResistorColorTrioTest.blue_and_violet_and_blue;
begin
  TapAssertTrue(Self, 'Blue and violet and blue', '67 megaohms', ResistorColorTrio.resistance(['blue', 'violet', 'blue']));
end;

// 7d3a6ab8-e40e-46c3-98b1-91639fff2344
procedure ResistorColorTrioTest.minimum_possible_value;
begin
  TapAssertTrue(Self, 'Minimum possible value', '0 ohms', ResistorColorTrio.resistance(['black', 'black', 'black']));
end;

// ca0aa0ac-3825-42de-9f07-dac68cc580fd
procedure ResistorColorTrioTest.maximum_possible_value;
begin
  TapAssertTrue(Self, 'Maximum possible value', '99 gigaohms', ResistorColorTrio.resistance(['white', 'white', 'white']));
end;

// 0061a76c-903a-4714-8ce2-f26ce23b0e09
procedure ResistorColorTrioTest.first_two_colors_make_an_invalid_octal_number;
begin
  TapAssertTrue(Self, 'First two colors make an invalid octal number', '8 ohms', ResistorColorTrio.resistance(['black', 'grey', 'black']));
end;

// 30872c92-f567-4b69-a105-8455611c10c4
procedure ResistorColorTrioTest.ignore_extra_colors;
begin
  TapAssertTrue(Self, 'Ignore extra colors', '650 kiloohms', ResistorColorTrio.resistance(['blue', 'green', 'yellow', 'orange']));
end;

procedure ResistorColorTrioTest.orange_and_orange_and_red;
begin
  TapAssertTrue(Self, 'Orange and orange and red', '3.3 kiloohms', ResistorColorTrio.resistance(['orange', 'orange', 'red']));
end;

procedure ResistorColorTrioTest.orange_and_orange_and_green;
begin
  TapAssertTrue(Self, 'Orange and orange and green', '3.3 megaohms', ResistorColorTrio.resistance(['orange', 'orange', 'green']));
end;

procedure ResistorColorTrioTest.white_and_white_and_violet;
begin
  TapAssertTrue(Self, 'White and white and violet', '990 megaohms', ResistorColorTrio.resistance(['white', 'white', 'violet']));
end;

procedure ResistorColorTrioTest.white_and_white_and_grey;
begin
  TapAssertTrue(Self, 'White and white and grey', '9.9 gigaohms', ResistorColorTrio.resistance(['white', 'white', 'grey']));
end;

initialization
RegisterTest(ResistorColorTrioTest);

end.
