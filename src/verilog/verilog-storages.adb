--  Verilog data storage
--  Copyright (C) 2023 Tristan Gingold
--
--  GHDL is free software; you can redistribute it and/or modify it under
--  the terms of the GNU General Public License as published by the Free
--  Software Foundation; either version 2, or (at your option) any later
--  version.
--
--  GHDL is distributed in the hope that it will be useful, but WITHOUT ANY
--  WARRANTY; without even the implied warranty of MERCHANTABILITY or
--  FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License
--  for more details.
--
--  You should have received a copy of the GNU General Public License
--  along with this program.  If not, see <gnu.org/licenses>.

package body Verilog.Storages is
   function "+" (Data : Data_Ptr; Off : Storage_Index) return Data_Ptr is
   begin
      return To_Storage (Data)(Off)'Address;
   end "+";

   procedure Memcpy (Dst : Data_Ptr; Src : Data_Ptr; Sz : Storage_Index)
   is
      --  memcpy returns its first argument: import it as a function, so
      --  that the signature matches the C prototype (WebAssembly).
      function Memcpy_C (Dst : Data_Ptr; Src : Data_Ptr; Sz : Storage_Index)
                        return Data_Ptr;
      pragma Import (C, Memcpy_C, "memcpy");

      R : Data_Ptr;
      pragma Unreferenced (R);
   begin
      R := Memcpy_C (Dst, Src, Sz);
   end Memcpy;

   function Is_Null (Data : Data_Ptr) return Boolean
   is
      use System;
   begin
      return Data = Null_Address;
   end Is_Null;
end Verilog.Storages;
