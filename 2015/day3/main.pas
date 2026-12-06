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
      procedure display();
      procedure l_shift(n_bit: Integer);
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
   data[0] := 1; // TODO: remove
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

procedure uInt512.l_shift(n_bit: Integer);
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
         next_ret := ((data[i] and max_uInt64_val) > 0);

         data[i] := data[i] << 1;

         if (cur_ret) then
            data[i] := data[i] + 1;

      end;
   end;
end;

// --- end uInt512 class ---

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

function dec_to_hex(value: uInt64): String;
var
   temp: Integer;
   temp_result: AnsiString;
begin
   dec_to_hex := '';

   repeat
      temp := value mod 16;
      value := ( value - temp ) div 16;

      temp_result := single_to_hex(temp);
      Appendstr(temp_result, dec_to_hex);
      dec_to_hex := temp_result;
   until (value = 0);

   Exit();
end;

function MD5(message: String): String;
begin
   MD5 := 'TODO'
end;


var
   // value: uInt64;
   value: uInt512;
   i: Integer;
   // some_string: String = '';
begin
   value := uInt512.init();

   for i := 1 to 511 do
   begin
      value.l_shift(1);
      Write(i, ' :');
      value.display();
   end;

   // for i := 1 to length(some_string) do
   // begin
   //    Write(Ord(some_string[i]), ' ');
   // end;
   // WriteLn();

   // value := 1875821039;
   // WriteLn(value, ' = ', dec_to_hex(value));
end.
