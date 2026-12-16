unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses Classes, SysUtils, FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  BafflingBirthdaysTest = class(TTestCase)
  published
    procedure one_birthdate;
    procedure two_birthdates_with_same_year_month_and_day;
    procedure two_birthdates_with_same_year_and_month_but_different_day;
    procedure two_birthdates_with_same_month_and_day_but_different_year;
    procedure two_birthdates_with_same_year_but_different_month_and_day;
    procedure two_birthdates_with_different_year_month_and_day;
    procedure multiple_birthdates_without_shared_birthday;
    procedure multiple_birthdates_with_one_shared_birthday;
    procedure multiple_birthdates_with_more_than_one_shared_birthday;
    procedure generate_requested_number_of_birthdates;
    procedure years_are_not_leap_years;
    procedure months_are_random;
    procedure days_are_random;
    procedure birthdays_are_random;
    procedure years_are_random;
    procedure years_months_and_days_are_independent;
    procedure years_and_birthdays_are_independent;
    procedure random_groups_share_a_birthday_as_often_as_expected;
    procedure same_seed_gives_the_same_birthdates;
    procedure for_one_person;
    procedure among_ten_people;
    procedure among_twenty_three_people;
    procedure among_seventy_people;
  end;

implementation

uses BafflingBirthdays;

type
  TCell = function(const birthdate : TDateTime) : integer;

const
  // The seed for the random number generator, so that test results are reproducible.
  Seed = $31496E39;

  // The statistical tests generate GroupCount groups of GroupSize birthdates:
  // 109500 birthdates, or 2 for each of the 150 * 365 possible ones.
  //
  // There are ten statistical tests, each at p < 1/10000, so a correct solution
  // has less than one chance in a thousand of failing any of them.
  //
  // The chi-squared tests compare
  //     chi-squared = sum((observed - expected)^2 / expected)
  // with a critical value, which is quoted from R.
  GroupSize  = 25;
  GroupCount = 4380;

  // Days of the month, 1..31. A day that occurs in n months of the year
  // is expected 109500 * n / 365 times.
  // qchisq(1 - 1/10000, df = 30) = 67.6326302574144
  DaysExpected : array[0..30] of integer = (
    3600, 3600, 3600, 3600, 3600, 3600, 3600, 3600, 3600, 3600,
    3600, 3600, 3600, 3600, 3600, 3600, 3600, 3600, 3600, 3600,
    3600, 3600, 3600, 3600, 3600, 3600, 3600, 3600, 3300, 3300, 2100
  );
  DaysCriticalValue = 67.6326302574144;

  // Months, 1..12. A month of n days is expected 109500 * n / 365 times.
  // qchisq(1 - 1/10000, df = 11) = 37.3669864379973
  MonthsExpected : array[0..11] of integer = (
    9300, 8400, 9300, 9000, 9300, 9000, 9300, 9300, 9000, 9300, 9000, 9300
  );
  MonthsCriticalValue = 37.3669864379973;

  // The 365 days of the year, each expected 109500 / 365 times.
  // qchisq(1 - 1/10000, df = 364) = 472.994710952556
  BirthdaysExpected      = 300;
  BirthdaysCriticalValue = 472.994710952556;

  // The 150 valid years, each expected 109500 / 150 times.
  // qchisq(1 - 1/10000, df = 149) = 221.897439244289
  YearsExpected      = 730;
  YearsCriticalValue = 221.897439244289;

  // Combinations (year mod 4, month mod 4, day mod 4). A valid year has
  // remainder 1, 2 or 3, each equally likely, so a combination that n days of
  // the year belong to is expected 109500 / 3 * n / 365 times.
  // qchisq(1 - 1/10000, df = 47) = 91.8411828889075
  RemaindersExpected : array[0..15] of integer = (
    2100, 2400, 2400, 2300, // months 4, 8, 12
    2100, 2400, 2400, 2300, // months 1, 5, 9
    2100, 2300, 2300, 2200, // months 2, 6, 10
    2100, 2400, 2400, 2300  // months 3, 7, 11
  );
  RemaindersCriticalValue = 91.8411828889075;

  // Combinations (year index mod 5, day of year mod 5), each expected 109500 / 25 times.
  // qchisq(1 - 1/10000, df = 24) = 58.612969748302
  YearsAndBirthdaysExpected      = 4380;
  YearsAndBirthdaysCriticalValue = 58.612969748302;

  // The probability that 25 people share a birthday is
  // R: p <- 1 - prod((365 - 0:24) / 365)   # 0.568699703969464
  // The number of groups with a shared birthday is binomial, with bounds
  // R: qbinom(1/20000, 4380, p)       # 2363
  // R: qbinom(1 - 1/20000, 4380, p)   # 2618
  SharedMin = 2363;
  SharedMax = 2618;

  // Tolerances for the estimated probabilities, in percentage points, when
  // at least 10000 groups are generated. For a group of 23 people:
  // R: p <- 1 - prod((365 - 0:22) / 365)
  // R: 100 * max(p - qbinom(1/20000, 10000, p) / 10000, qbinom(1 - 1/20000, 10000, p) / 10000 - p)   # 1.949723432
  // and similarly 1.265182229 for 10 people, and 0.1359575965 for 70 people.
  Tolerance10 = 1.3;
  Tolerance23 = 2.0;
  Tolerance70 = 0.15;

function IsValid(const birthdate : TDateTime) : boolean;
var
  year, month, day : word;
begin
  DecodeDate(birthdate, year, month, day);
  result := (year >= 1901) and (year <= 2099) and (year mod 4 <> 0) and (Frac(birthdate) = 0);
end;

// 0..149, counting the valid years from 1901
function YearIndex(const birthdate : TDateTime) : integer;
var
  year, month, day : word;
begin
  DecodeDate(birthdate, year, month, day);
  result := (year - 1901) - (year - 1901) div 4;
end;

// 0..364, in a year that is not a leap year
function DayOfYear(const birthdate : TDateTime) : integer;
var
  year, month, day : word;
begin
  DecodeDate(birthdate, year, month, day);
  result := Trunc(birthdate - EncodeDate(year, 1, 1));
end;

function DaysCell(const birthdate : TDateTime) : integer;
var
  year, month, day : word;
begin
  DecodeDate(birthdate, year, month, day);
  result := day - 1;
end;

function MonthsCell(const birthdate : TDateTime) : integer;
var
  year, month, day : word;
begin
  DecodeDate(birthdate, year, month, day);
  result := month - 1;
end;

function RemaindersCell(const birthdate : TDateTime) : integer;
var
  year, month, day : word;
begin
  DecodeDate(birthdate, year, month, day);
  result := (year mod 4 - 1) * 16 + (month mod 4) * 4 + day mod 4;
end;

function YearsAndBirthdaysCell(const birthdate : TDateTime) : integer;
begin
  result := (YearIndex(birthdate) mod 5) * 5 + DayOfYear(birthdate) mod 5;
end;

// What a chi-squared test expects, for comparison with ChiSquared.
function AtMost(const criticalValue : double) : string;
begin
  result := Format('chi-squared <= %.3f', [criticalValue]);
end;

// Generates the sample, and computes chi-squared for the number of birthdates
// in each cell. The expected counts are repeated as necessary.
// Returns AtMost(criticalValue) if chi-squared does not exceed the critical
// value, and otherwise a description of what went wrong.
function ChiSquared(
  const cell          : TCell;
  const cells         : integer;
  const expected      : array of integer;
  const criticalValue : double
) : string;
var
  observed   : array of integer;
  group      : TBirthdates;
  i, j       : integer;
  difference : double;
  statistic  : double;
begin
  observed := nil;
  SetLength(observed, cells);
  RandSeed := Seed;
  for i := 1 to GroupCount do
    begin
      group := RandomBirthdates(GroupSize);
      for j := Low(group) to High(group) do
        begin
          if not IsValid(group[j]) then exit('invalid birthdate');
          inc(observed[cell(group[j])]);
        end;
    end;
  statistic := 0.0;
  for i := 0 to cells - 1 do
    begin
      j := expected[i mod Length(expected)];
      difference := observed[i] - j;
      statistic := statistic + difference * difference / j;
    end;
  if statistic <= criticalValue then
    result := AtMost(criticalValue)
  else
    result := Format('chi-squared = %.3f', [statistic]);
end;

function InRange(const value, minimum, maximum : Int64) : boolean;
begin
  result := (value >= minimum) and (value <= maximum);
end;

// 716dcc2b-8fe4-4fc9-8c48-cbe70d8e6b67
procedure BafflingBirthdaysTest.one_birthdate;
begin
  TapAssertTrue(Self, 'one birthdate', false, SharedBirthday([EncodeDate(2000, 1, 1)]));
end;

// f7b3eb26-bcfc-4c1e-a2de-af07afc33f45
procedure BafflingBirthdaysTest.two_birthdates_with_same_year_month_and_day;
begin
  TapAssertTrue(Self, 'two birthdates with same year, month, and day', true, SharedBirthday([EncodeDate(2000, 1, 1), EncodeDate(2000, 1, 1)]));
end;

// 7193409a-6e16-4bcb-b4cc-9ffe55f79b25
procedure BafflingBirthdaysTest.two_birthdates_with_same_year_and_month_but_different_day;
begin
  TapAssertTrue(Self, 'two birthdates with same year and month, but different day', false, SharedBirthday([EncodeDate(2012, 5, 9), EncodeDate(2012, 5, 17)]));
end;

// d04db648-121b-4b72-93e8-d7d2dced4495
procedure BafflingBirthdaysTest.two_birthdates_with_same_month_and_day_but_different_year;
begin
  TapAssertTrue(Self, 'two birthdates with same month and day, but different year', true, SharedBirthday([EncodeDate(1999, 10, 23), EncodeDate(1988, 10, 23)]));
end;

// 3c8bd0f0-14c6-4d4c-975a-4c636bfdc233
procedure BafflingBirthdaysTest.two_birthdates_with_same_year_but_different_month_and_day;
begin
  TapAssertTrue(Self, 'two birthdates with same year, but different month and day', false, SharedBirthday([EncodeDate(2007, 12, 19), EncodeDate(2007, 4, 27)]));
end;

// df5daba6-0879-4480-883c-e855c99cdaa3
procedure BafflingBirthdaysTest.two_birthdates_with_different_year_month_and_day;
begin
  TapAssertTrue(Self, 'two birthdates with different year, month, and day', false, SharedBirthday([EncodeDate(1997, 8, 4), EncodeDate(1963, 11, 23)]));
end;

// 0c17b220-cbb9-4bd7-872f-373044c7b406
procedure BafflingBirthdaysTest.multiple_birthdates_without_shared_birthday;
begin
  TapAssertTrue(Self, 'multiple birthdates without shared birthday', false, SharedBirthday([EncodeDate(1966, 7, 29), EncodeDate(1977, 2, 12), EncodeDate(2001, 12, 25), EncodeDate(1980, 11, 10)]));
end;

// 966d6b0b-5c0a-4b8c-bc2d-64939ada49f8
procedure BafflingBirthdaysTest.multiple_birthdates_with_one_shared_birthday;
begin
  TapAssertTrue(Self, 'multiple birthdates with one shared birthday', true, SharedBirthday([EncodeDate(1966, 7, 29), EncodeDate(1977, 2, 12), EncodeDate(2001, 7, 29), EncodeDate(1980, 11, 10)]));
end;

// b7937d28-403b-4500-acce-4d9fe3a9620d
procedure BafflingBirthdaysTest.multiple_birthdates_with_more_than_one_shared_birthday;
begin
  TapAssertTrue(Self, 'multiple birthdates with more than one shared birthday', true, SharedBirthday([EncodeDate(1966, 7, 29), EncodeDate(1977, 2, 12), EncodeDate(2001, 12, 25), EncodeDate(1980, 7, 29), EncodeDate(2019, 2, 12)]));
end;

// 70b38cea-d234-4697-b146-7d130cd4ee12
procedure BafflingBirthdaysTest.generate_requested_number_of_birthdates;
var
  count  : integer;
  actual : TIntArray;
begin
  actual := nil;
  SetLength(actual, 4);
  RandSeed := Seed;
  count := Length(RandomBirthdates(0));
  actual[0] := count;
  count := Length(RandomBirthdates(1));
  actual[1] := count;
  count := Length(RandomBirthdates(GroupSize));
  actual[2] := count;
  count := Length(RandomBirthdates(1000));
  actual[3] := count;
  TapAssertTrue(Self, 'generate requested number of birthdates', [0, 1, GroupSize, 1000], actual);
end;

// d9d5b7d3-5fea-4752-b9c1-3fcd176d1b03
procedure BafflingBirthdaysTest.years_are_not_leap_years;
var
  group : TBirthdates;
  valid : boolean;
  i, j  : integer;
begin
  valid := true;
  RandSeed := Seed;
  for i := 1 to GroupCount do
    begin
      group := RandomBirthdates(GroupSize);
      for j := Low(group) to High(group) do
        valid := valid and IsValid(group[j]);
    end;
  TapAssertTrue(Self, 'years are not leap years', true, valid);
end;

// d1074327-f68c-4c8a-b0ff-e3730d0f0521
procedure BafflingBirthdaysTest.months_are_random;
begin
  TapAssertTrue(Self, 'months are random', AtMost(MonthsCriticalValue), ChiSquared(@MonthsCell, 12, MonthsExpected, MonthsCriticalValue));
end;

// 7df706b3-c3f5-471d-9563-23a4d0577940
procedure BafflingBirthdaysTest.days_are_random;
begin
  TapAssertTrue(Self, 'days are random', AtMost(DaysCriticalValue), ChiSquared(@DaysCell, 31, DaysExpected, DaysCriticalValue));
end;

procedure BafflingBirthdaysTest.birthdays_are_random;
begin
  TapAssertTrue(Self, 'birthdays are random', AtMost(BirthdaysCriticalValue), ChiSquared(@DayOfYear, 365, [BirthdaysExpected], BirthdaysCriticalValue));
end;

procedure BafflingBirthdaysTest.years_are_random;
begin
  TapAssertTrue(Self, 'years are random', AtMost(YearsCriticalValue), ChiSquared(@YearIndex, 150, [YearsExpected], YearsCriticalValue));
end;

procedure BafflingBirthdaysTest.years_months_and_days_are_independent;
begin
  TapAssertTrue(Self, 'years, months and days are independent', AtMost(RemaindersCriticalValue), ChiSquared(@RemaindersCell, 48, RemaindersExpected, RemaindersCriticalValue));
end;

procedure BafflingBirthdaysTest.years_and_birthdays_are_independent;
begin
  TapAssertTrue(Self, 'years and birthdays are independent', AtMost(YearsAndBirthdaysCriticalValue), ChiSquared(@YearsAndBirthdaysCell, 25, [YearsAndBirthdaysExpected], YearsAndBirthdaysCriticalValue));
end;

procedure BafflingBirthdaysTest.random_groups_share_a_birthday_as_often_as_expected;
var
  group    : TBirthdates;
  seen     : array[0..364] of boolean;
  expected : boolean;
  correct  : boolean;
  shared   : integer;
  i, j     : integer;
begin
  correct := true;
  shared := 0;
  RandSeed := Seed;
  for i := 1 to GroupCount do
    begin
      group := RandomBirthdates(GroupSize);
      for j := Low(seen) to High(seen) do seen[j] := false;
      expected := false;
      for j := Low(group) to High(group) do
        begin
          if not IsValid(group[j]) then
            begin
              correct := false;
              continue;
            end;
          if seen[DayOfYear(group[j])] then expected := true;
          seen[DayOfYear(group[j])] := true;
        end;
      if SharedBirthday(group) <> expected then correct := false;
      if expected then inc(shared);
    end;
  TapAssertTrue(Self, 'random groups share a birthday as often as expected', true, correct and InRange(shared, SharedMin, SharedMax));
end;

procedure BafflingBirthdaysTest.same_seed_gives_the_same_birthdates;
var
  first, second : TBirthdates;
  same          : boolean;
  i             : integer;
begin
  RandSeed := Seed;
  first := RandomBirthdates(GroupSize);
  RandSeed := Seed;
  second := RandomBirthdates(GroupSize);
  same := Length(first) = Length(second);
  if same then
    for i := Low(first) to High(first) do
      same := same and (first[i] = second[i]);
  TapAssertTrue(Self, 'same seed gives the same birthdates', true, same);
end;

// 89a462a4-4265-4912-9506-fb027913f221
procedure BafflingBirthdaysTest.for_one_person;
begin
  RandSeed := Seed;
  TapAssertTrue(Self, 'for one person', 0.0, EstimatedProbabilityOfSharedBirthday(1), 0.0);
end;

// ec31c787-0ebb-4548-970c-5dcb4eadfb5f
procedure BafflingBirthdaysTest.among_ten_people;
begin
  RandSeed := Seed;
  TapAssertTrue(Self, 'among ten people', 11.694818, EstimatedProbabilityOfSharedBirthday(10), Tolerance10);
end;

// b548afac-a451-46a3-9bb0-cb1f60c48e2f
procedure BafflingBirthdaysTest.among_twenty_three_people;
begin
  RandSeed := Seed;
  TapAssertTrue(Self, 'among twenty-three people', 50.729723, EstimatedProbabilityOfSharedBirthday(23), Tolerance23);
end;

// e43e6b9d-d77b-4f6c-a960-0fc0129a0bc5
procedure BafflingBirthdaysTest.among_seventy_people;
begin
  RandSeed := Seed;
  TapAssertTrue(Self, 'among seventy people', 99.915958, EstimatedProbabilityOfSharedBirthday(70), Tolerance70);
end;

initialization
RegisterTest(BafflingBirthdaysTest);

end.
