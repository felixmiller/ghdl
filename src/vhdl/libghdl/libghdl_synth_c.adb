--  C interface of the synthesizer, used by synth.h.
--
--  This program is free software: you can redistribute it and/or modify
--  it under the terms of the GNU General Public License as published by
--  the Free Software Foundation, either version 2 of the License, or
--  (at your option) any later version.
--
--  This program is distributed in the hope that it will be useful,
--  but WITHOUT ANY WARRANTY; without even the implied warranty of
--  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
--  GNU General Public License for more details.
--
--  You should have received a copy of the GNU General Public License
--  along with this program.  If not, see <gnu.org/licenses>.

with Ghdlcomp;
with Ghdlmain;

package body Libghdl_Synth_C is
   procedure C_Ghdlcomp_Disp_Config is
   begin
      Ghdlcomp.Disp_Config;
   end C_Ghdlcomp_Disp_Config;

   procedure C_Ghdlmain_Disp_Ghdl_Version is
   begin
      Ghdlmain.Disp_Ghdl_Version;
   end C_Ghdlmain_Disp_Ghdl_Version;

   procedure C_Ghdlsynth_Init_For_Ghdl_Synth is
   begin
      Libghdl_Synth.Init_For_Ghdl_Synth;
   end C_Ghdlsynth_Init_For_Ghdl_Synth;

   procedure C_Write_Pval (P : Pval; Off : Uns32; Val : Uns32; Zx : Uns32)
      is
   begin
      Netlists.Write_Pval (P, Off, (Val, Zx));
   end C_Write_Pval;
end Libghdl_Synth_C;
