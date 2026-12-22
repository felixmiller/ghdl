/* Stubs for the wasm32 build of ghdl_mcode.

   GHDL is free software; you can redistribute it and/or modify it under
   the terms of the GNU General Public License as published by the Free
   Software Foundation; either version 2, or (at your option) any later
   version.

   On wasm32 GHDL runs with --interp only.  The mcode code generator is
   still linked (through Ortho_Jit) but never generates code, and there
   is no libgcc unwinder to register its frames with.  */

#include <stdlib.h>

void
__register_frame_info_bases (void *eh_frame, void *object,
                             void *tbase, void *dbase)
{
  (void) eh_frame;
  (void) object;
  (void) tbase;
  (void) dbase;
  abort ();
}
