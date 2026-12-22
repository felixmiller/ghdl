--  GHDL driver - default run mode.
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

--  Build configuration of the run command.
--  A build for a target where no code generator can run (wasm32)
--  provides its own version of this file with Default_Interp set to True.

package Ghdlrun_Config is
   pragma Pure;

   --  True: run with --interp unless --jit or --elab-jit is given.
   Default_Interp : constant Boolean := False;
end Ghdlrun_Config;
