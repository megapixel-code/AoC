program Main;
{$mode objfpc}

uses sysutils;

// --- uInt512 class ---

type
   uInt512 = class
   private
      data: array [0..7] of uInt64;
      cur_size: Integer;
   public
      constructor init();
      // constructor init(value: uInt512); // TODO: copies the uInt512 provided to it
      procedure display();
      procedure add_part(part: uInt64); // push value to the front (smaller values) of the array
      function copy(): uInt512;
      procedure o_l_shift(n_bit: Integer);
      function o_r_shift(n_bit: Integer): Boolean; // true if value is crushed
      procedure o_or(other: uInt512);
      function dump_to_hex(): String;
      function to_hex(): String;
      // procedure o_div(other: Integer); // NOTE: only need Integer support
      // procedure o_mod(value: Integer);
end;

constructor uInt512.init();
var
   i: Integer;
begin
   cur_size := 0;
   for i := Low(data) to High(data) do
   begin
      data[i] := 0;
   end;
end;

procedure uInt512.display();
var
   inv_i, i: Integer;
begin
   for i := Low(data) to High(data) do
   begin
      if not(i = Low(data)) then
         Write('|');

      inv_i := High(data) - i;
      Write(data[inv_i]);
   end;
   WriteLn('');
end;

procedure uInt512.add_part(part: uInt64);
var
   i: Integer;
begin
   for i := High(data) downto Low(data) + 1 do
   begin
      data[i] := data[i - 1];
   end;
   data[Low(data)] := part;
end;

function uInt512.copy(): uInt512;
var
   i: Integer;
   value: uInt512;
begin
   value := uInt512.init();

   for i := High(data) downto Low(data) do
   begin
      value.add_part(data[i]);
   end;
   Exit(value);
end;

procedure uInt512.o_l_shift(n_bit: Integer);
var
   next_ret, cur_ret: Boolean;
   _, i: Integer;

   max_uInt64_val: Int64 = 1 << 63;
begin
   for _ := 0 to n_bit-1 do
   begin
      next_ret := false;
      for i := Low(data) to High(data) do
      begin
         cur_ret := next_ret;
         next_ret := (data[i] and max_uInt64_val) > 0;

         data[i] := data[i] << 1;

         if (cur_ret) then
            data[i] := data[i] + 1;
      end;
   end;
end;

function uInt512.o_r_shift(n_bit: Integer): Boolean;
var
   _, i: Integer;
   cur_ret, next_ret: Boolean;

   max_uInt64_val: Int64 = 1 << 63;
begin
   for _ := 0 to n_bit-1 do
   begin
      next_ret := false;
      for i := High(data) downto Low(data) do
      begin
         cur_ret := next_ret;
         next_ret := (data[i] and 1) > 0;

         data[i] := data[i] >> 1;

         if (cur_ret) then
            data[i] := data[i] + max_uInt64_val;
      end;
   end;

   Exit(next_ret);
end;

procedure uInt512.o_or(other: uInt512);
var
   i: Integer;
begin
   for i := Low(data) to High(data) do
   begin
      data[i] := data[i] or other.data[i]
   end;
end;

function single_to_hex(value: Integer): AnsiString;
begin
   if (value < 10) then
   begin
      Str(value, single_to_hex);
      Exit();
   end;
   case value of
      10 : single_to_hex := 'A';
      11 : single_to_hex := 'B';
      12 : single_to_hex := 'C';
      13 : single_to_hex := 'D';
      14 : single_to_hex := 'E';
      15 : single_to_hex := 'F';
   end;
end;

function uInt512.dump_to_hex(): String;
var
   i, temp: Integer;
   temp_result: AnsiString;

   eq_zero: Boolean;
begin
   dump_to_hex := '';

   repeat
      temp := data[0] and 15; // same as (value mod 16)
      o_r_shift(4); // same as (value div 16)

      temp_result := single_to_hex(temp);
      Appendstr(temp_result, dump_to_hex);
      dump_to_hex := temp_result;

      // check if data is = 0
      eq_zero := true;
      for i := Low(data) to High(data) do
         eq_zero := eq_zero and (data[i] = 0)
   until (eq_zero);

   Exit();
end;

function uInt512.to_hex(): String;
var
   temp: uInt512;
begin
   temp := copy();
   Exit(temp.dump_to_hex());
end;

// --- end uInt512 class ---

function MD5(message: String): String;
begin
   MD5 := 'TODO'
end;


var
   value: uInt512;
   // temp, value, other: uInt512;
   i: Integer;
   hash: String;
begin


   // value := uInt512.init();
   // for i := 1 to 1 do
   // begin
   //    value.add_part(i);
   //    value.display();
   // end;


   // other := value.copy();
   // value.o_l_shift(1);
   //
   // Write('value: ');
   // value.display();
   // Write('other: ');
   // other.display();
   //
   // Write('value or other: ');
   // temp := value.copy();
   // temp.o_or(other);
   // temp.display();
   //
   // Write('value TODO other: ');
   // temp := value.copy();
   // temp.o_or(other);
   // temp.display();

   // for i := 1 to length(some_string) do
   // begin
   //    Write(Ord(some_string[i]), ' ');
   // end;
   // WriteLn();

   // value := uInt512.init();
   // value.add_part(1875821039);
   // WriteLn('value = ', value.to_hex());
   // 1875821039 = 6FCEC1EF

   // value := uInt512.init();
   // for i := 0 to 511 do
   // begin
   //    value.o_l_shift(1);
   //    value.data[0] := value.data[0] + 1;
   //    // value.display();
   //    WriteLn(i, ' value = ', value.to_hex());
   // end;

   hash := MD5('The quick brown fox jumps over the lazy dog'); // 9e107d9d372bb6826bd81d3542a419d6
   if (hash = '9E107D9D372BB6826BD81D3542A419D6') then
      WriteLn('yessir');
   WriteLn(hash);
end.
