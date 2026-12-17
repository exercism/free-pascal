unit BafflingBirthdays;

{$mode ObjFPC}{$H+}

{$WARN 5024 OFF}
{$WARN 5093 OFF}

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
begin

  raise ENotImplemented.Create('Please implement your solution.'); result := false;

end;

function RandomBirthdates(const groupSize : integer) : TBirthdates;
begin

  raise ENotImplemented.Create('Please implement your solution.'); result := nil;

end;

function EstimatedProbabilityOfSharedBirthday(const groupSize : integer) : double;
begin

  raise ENotImplemented.Create('Please implement your solution.'); result := -1.0;

end;

end.
