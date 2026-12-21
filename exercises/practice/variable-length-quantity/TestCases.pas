unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses Classes, SysUtils, FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  VariableLengthQuantityTest = class(TTestCase)
  published
    procedure zero;
    procedure arbitrary_single_byte;
    procedure asymmetric_single_byte;
    procedure largest_single_byte;
    procedure smallest_double_byte;
    procedure arbitrary_double_byte;
    procedure asymmetric_double_byte;
    procedure largest_double_byte;
    procedure smallest_triple_byte;
    procedure arbitrary_triple_byte;
    procedure asymmetric_triple_byte;
    procedure largest_triple_byte;
    procedure smallest_quadruple_byte;
    procedure arbitrary_quadruple_byte;
    procedure asymmetric_quadruple_byte;
    procedure largest_quadruple_byte;
    procedure smallest_quintuple_byte;
    procedure arbitrary_quintuple_byte;
    procedure asymmetric_quintuple_byte;
    procedure maximum_32_bit_integer_input;
    procedure two_single_byte_values;
    procedure two_multi_byte_values;
    procedure many_multi_byte_values;
    procedure one_byte;
    procedure two_bytes;
    procedure three_bytes;
    procedure four_bytes;
    procedure maximum_32_bit_integer;
    procedure incomplete_sequence_causes_error;
    procedure incomplete_sequence_causes_error_even_if_value_is_zero;
    procedure multiple_values;
  end;

implementation

uses VariableLengthQuantity;

function BytesToStr(const bytes : TBytes) : string;
var
  i : integer;
begin
  result := '';
  for i := 0 to high(bytes) do
  begin
    if i > 0 then result := result + ',';
    result := result + '$' + IntToHex(bytes[i], 2);
  end;
end;

function LongWordsToStr(const values : TLongWords) : string;
var
  i : integer;
begin
  result := '';
  for i := 0 to high(values) do
  begin
    if i > 0 then result := result + ',';
    result := result + IntToStr(values[i]);
  end;
end;

procedure TapAssertExceptionMessage(
  ACase          : TTestCase;
  const AMessage : string;
  const Expected : string;
  const bytes : TBytes
);
var
  JsonMsg : string;
  Actual  : string;
begin
  Actual := '';
  try
    decode(bytes);
  except
    on E: Exception do Actual := E.Message;
  end;
  JsonMsg := EncodeJsonMessage(AMessage, Expected, Actual);
  ACase.AssertTrue(JsonMsg, Expected = Actual);
end;

// 35c9db2e-f781-4c52-b73b-8e76427defd0
procedure VariableLengthQuantityTest.zero;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [0];
  expected := [$00];
  TapAssertTrue(Self, 'zero', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// be44d299-a151-4604-a10e-d4b867f41540
procedure VariableLengthQuantityTest.arbitrary_single_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [64];
  expected := [$40];
  TapAssertTrue(Self, 'arbitrary single byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// 890bc344-cb80-45af-b316-6806a6971e81
procedure VariableLengthQuantityTest.asymmetric_single_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [83];
  expected := [$53];
  TapAssertTrue(Self, 'asymmetric single byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// ea399615-d274-4af6-bbef-a1c23c9e1346
procedure VariableLengthQuantityTest.largest_single_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [127];
  expected := [$7F];
  TapAssertTrue(Self, 'largest single byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// 77b07086-bd3f-4882-8476-8dcafee79b1c
procedure VariableLengthQuantityTest.smallest_double_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [128];
  expected := [$81, $00];
  TapAssertTrue(Self, 'smallest double byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// 63955a49-2690-4e22-a556-0040648d6b2d
procedure VariableLengthQuantityTest.arbitrary_double_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [8192];
  expected := [$C0, $00];
  TapAssertTrue(Self, 'arbitrary double byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// 4977d113-251b-4d10-a3ad-2f5a7756bb58
procedure VariableLengthQuantityTest.asymmetric_double_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [173];
  expected := [$81, $2D];
  TapAssertTrue(Self, 'asymmetric double byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// 29da7031-0067-43d3-83a7-4f14b29ed97a
procedure VariableLengthQuantityTest.largest_double_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [16383];
  expected := [$FF, $7F];
  TapAssertTrue(Self, 'largest double byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// 3345d2e3-79a9-4999-869e-d4856e3a8e01
procedure VariableLengthQuantityTest.smallest_triple_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [16384];
  expected := [$81, $80, $00];
  TapAssertTrue(Self, 'smallest triple byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// 5df0bc2d-2a57-4300-a653-a75ee4bd0bee
procedure VariableLengthQuantityTest.arbitrary_triple_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [1048576];
  expected := [$C0, $80, $00];
  TapAssertTrue(Self, 'arbitrary triple byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// 6731045f-1e00-4192-b5ae-98b22e17e9f7
procedure VariableLengthQuantityTest.asymmetric_triple_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [120220];
  expected := [$87, $AB, $1C];
  TapAssertTrue(Self, 'asymmetric triple byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// f51d8539-312d-4db1-945c-250222c6aa22
procedure VariableLengthQuantityTest.largest_triple_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [2097151];
  expected := [$FF, $FF, $7F];
  TapAssertTrue(Self, 'largest triple byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// da78228b-544f-47b7-8bfe-d16b35bbe570
procedure VariableLengthQuantityTest.smallest_quadruple_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [2097152];
  expected := [$81, $80, $80, $00];
  TapAssertTrue(Self, 'smallest quadruple byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// 11ed3469-a933-46f1-996f-2231e05d7bb6
procedure VariableLengthQuantityTest.arbitrary_quadruple_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [134217728];
  expected := [$C0, $80, $80, $00];
  TapAssertTrue(Self, 'arbitrary quadruple byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// b45ef770-cbba-48c2-bd3c-c6362679516e
procedure VariableLengthQuantityTest.asymmetric_quadruple_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [3503876];
  expected := [$81, $D5, $EE, $04];
  TapAssertTrue(Self, 'asymmetric quadruple byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// d5f3f3c3-e0f1-4e7f-aad0-18a44f223d1c
procedure VariableLengthQuantityTest.largest_quadruple_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [268435455];
  expected := [$FF, $FF, $FF, $7F];
  TapAssertTrue(Self, 'largest quadruple byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// 91a18b33-24e7-4bfb-bbca-eca78ff4fc47
procedure VariableLengthQuantityTest.smallest_quintuple_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [268435456];
  expected := [$81, $80, $80, $80, $00];
  TapAssertTrue(Self, 'smallest quintuple byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// 5f34ff12-2952-4669-95fe-2d11b693d331
procedure VariableLengthQuantityTest.arbitrary_quintuple_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [4278190080];
  expected := [$8F, $F8, $80, $80, $00];
  TapAssertTrue(Self, 'arbitrary quintuple byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// 9be46731-7cd5-415c-b960-48061cbc1154
procedure VariableLengthQuantityTest.asymmetric_quintuple_byte;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [2254790917];
  expected := [$88, $B3, $95, $C2, $05];
  TapAssertTrue(Self, 'asymmetric quintuple byte', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// 7489694b-88c3-4078-9864-6fe802411009
procedure VariableLengthQuantityTest.maximum_32_bit_integer_input;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [4294967295];
  expected := [$8F, $FF, $FF, $FF, $7F];
  TapAssertTrue(Self, 'maximum 32-bit integer input', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// f9b91821-cada-4a73-9421-3c81d6ff3661
procedure VariableLengthQuantityTest.two_single_byte_values;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [64, 127];
  expected := [$40, $7F];
  TapAssertTrue(Self, 'two single-byte values', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// 68694449-25d2-4974-ba75-fa7bb36db212
procedure VariableLengthQuantityTest.two_multi_byte_values;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [16384, 1193046];
  expected := [$81, $80, $00, $C8, $E8, $56];
  TapAssertTrue(Self, 'two multi-byte values', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// 51a06b5c-de1b-4487-9a50-9db1b8930d85
procedure VariableLengthQuantityTest.many_multi_byte_values;
var
  integers : TLongWords;
  expected : TBytes;
begin
  integers := [8192, 1193046, 268435455, 0, 16383, 16384];
  expected := [$C0, $00, $C8, $E8, $56, $FF, $FF, $FF, $7F, $00, $FF, $7F, $81, $80, $00];
  TapAssertTrue(Self, 'many multi-byte values', BytesToStr(expected), BytesToStr(encode(integers)));
end;

// baa73993-4514-4915-bac0-f7f585e0e59a
procedure VariableLengthQuantityTest.one_byte;
var
  bytes    : TBytes;
  expected : TLongWords;
begin
  bytes := [$7F];
  expected := [127];
  TapAssertTrue(Self, 'one byte', LongWordsToStr(expected), LongWordsToStr(decode(bytes)));
end;

// 72e94369-29f9-46f2-8c95-6c5b7a595aee
procedure VariableLengthQuantityTest.two_bytes;
var
  bytes    : TBytes;
  expected : TLongWords;
begin
  bytes := [$C0, $00];
  expected := [8192];
  TapAssertTrue(Self, 'two bytes', LongWordsToStr(expected), LongWordsToStr(decode(bytes)));
end;

// df5a44c4-56f7-464e-a997-1db5f63ce691
procedure VariableLengthQuantityTest.three_bytes;
var
  bytes    : TBytes;
  expected : TLongWords;
begin
  bytes := [$FF, $FF, $7F];
  expected := [2097151];
  TapAssertTrue(Self, 'three bytes', LongWordsToStr(expected), LongWordsToStr(decode(bytes)));
end;

// 1bb58684-f2dc-450a-8406-1f3452aa1947
procedure VariableLengthQuantityTest.four_bytes;
var
  bytes    : TBytes;
  expected : TLongWords;
begin
  bytes := [$81, $80, $80, $00];
  expected := [2097152];
  TapAssertTrue(Self, 'four bytes', LongWordsToStr(expected), LongWordsToStr(decode(bytes)));
end;

// cecd5233-49f1-4dd1-a41a-9840a40f09cd
procedure VariableLengthQuantityTest.maximum_32_bit_integer;
var
  bytes    : TBytes;
  expected : TLongWords;
begin
  bytes := [$8F, $FF, $FF, $FF, $7F];
  expected := [4294967295];
  TapAssertTrue(Self, 'maximum 32-bit integer', LongWordsToStr(expected), LongWordsToStr(decode(bytes)));
end;

// e7d74ba3-8b8e-4bcb-858d-d08302e15695
procedure VariableLengthQuantityTest.incomplete_sequence_causes_error;
begin
  TapAssertExceptionMessage(Self, 'incomplete sequence causes error', 'incomplete sequence', [$FF]);
end;

// aa378291-9043-4724-bc53-aca1b4a3fcb6
procedure VariableLengthQuantityTest.incomplete_sequence_causes_error_even_if_value_is_zero;
begin
  TapAssertExceptionMessage(Self, 'incomplete sequence causes error, even if value is zero', 'incomplete sequence', [$80]);
end;

// a91e6f5a-c64a-48e3-8a75-ce1a81e0ebee
procedure VariableLengthQuantityTest.multiple_values;
var
  bytes    : TBytes;
  expected : TLongWords;
begin
  bytes := [$C0, $00, $C8, $E8, $56, $FF, $FF, $FF, $7F, $00, $FF, $7F, $81, $80, $00];
  expected := [8192, 1193046, 268435455, 0, 16383, 16384];
  TapAssertTrue(Self, 'multiple values', LongWordsToStr(expected), LongWordsToStr(decode(bytes)));
end;

initialization
RegisterTest(VariableLengthQuantityTest);

end.
