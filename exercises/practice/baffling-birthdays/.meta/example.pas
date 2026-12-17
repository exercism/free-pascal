unit BafflingBirthdays;

{$mode ObjFPC}{$H+}

interface

type
  TBirthdates = array of TDateTime;

function SharedBirthday(const birthdates : TBirthdates) : boolean;
function RandomBirthdates(const groupSize : integer) : TBirthdates;

// Returns a percentage: 0.0 to 100.0.
function EstimatedProbabilityOfSharedBirthday(const groupSize : integer) : double;

implementation

uses SysUtils;

function SharedBirthday(const birthdates : TBirthdates) : boolean;
var
  seen : array[0..403] of boolean;
  i : integer;
  j : integer;
  year, month, day : word;
begin
  for i := Low(seen) to High(seen) do
    seen[i] := false;
  for j := Low(birthdates) to High(birthdates) do
    begin
      DecodeDate(birthdates[j], year, month, day);
      i := 31 * month + day;
      if seen[i] then
        exit(true);
      seen[i] := true;
    end;
  exit(false);
end;

function RandomBirthdates(const groupSize : integer) : TBirthdates;
const
  DaysInMonth : array[0..11] of integer = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);
var
  i : integer;
  year : integer;
  month : integer;
  day : integer;
begin
  result := nil;
  SetLength(result, groupSize);
  for i := 0 to groupSize - 1 do
    begin
      year := Random(150);
      year := 4 * year div 3;
      year := 1901 + year;
      day := Random(365) + 1;
      month := 0;
      while day > DaysInMonth[month] do
        begin
          day := day - DaysInMonth[month];
          month := month + 1;
        end;
      month := month + 1;
      result[i] := EncodeDate(year, month, day);
    end;
end;

function EstimatedProbabilityOfSharedBirthday(const groupSize : integer) : double;
const
  NumGroups = 13001;
var
  tally : integer;
  i : integer;
begin
  tally := 0;
  for i := 1 to NumGroups do
    begin
      if SharedBirthday(RandomBirthdates(groupSize)) then
        begin
          Inc(tally);
        end;
    end;
  exit(100.0 * tally / NumGroups);
end;

end.
