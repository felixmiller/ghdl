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

--  C-convention entry points for the functions used through synth.h.
--  Calling the Ada subprograms by their mangled names only works when the Ada
--  and C calling conventions are identical.  That is not true on WebAssembly,
--  where signatures must match exactly.  Records are split into scalars.
--  Enumerations and Boolean are returned as Uns32: an Ada enumeration has
--  no defined C representation (it may be returned as an 8-bit value).

with System;
with Types; use Types;
with Name_Table;
with Netlists; use Netlists;
with Netlists.Utils;
with Vhdl.Nodes; use Vhdl.Nodes;
with Elab.Vhdl_Context; use Elab.Vhdl_Context;
with Synth.Vhdl_Context;
with Libghdl_Synth; use Libghdl_Synth;

package Libghdl_Synth_C is
   procedure C_Ghdlcomp_Disp_Config;
   pragma Export
     (C, C_Ghdlcomp_Disp_Config,
      "ghdl_c__ghdlcomp__disp_config");

   procedure C_Ghdlmain_Disp_Ghdl_Version;
   pragma Export
     (C, C_Ghdlmain_Disp_Ghdl_Version,
      "ghdl_c__ghdlmain__disp_ghdl_version");

   function C_Ghdlsynth_Ghdl_Synth (Init : Natural; Argc : Natural; Argv :
      C_String_Array_Acc)
     return Module is
      (Libghdl_Synth.Ghdl_Synth (Init, Argc, Argv));
   pragma Export
     (C, C_Ghdlsynth_Ghdl_Synth,
      "ghdl_c__ghdlsynth__ghdl_synth");

   procedure C_Ghdlsynth_Init_For_Ghdl_Synth;
   pragma Export
     (C, C_Ghdlsynth_Init_For_Ghdl_Synth,
      "ghdl_c__ghdlsynth__init_for_ghdl_synth");

   function C_Libghdl_Synth_Ghdl_Synth_Read (Init : Natural; Argc : Natural;
      Argv : C_String_Array_Acc; Cb : Ghdl_Synth_Read_Cb; Cb_Arg :
      Pointer_Generic)
     return Integer is
      (Libghdl_Synth.Ghdl_Synth_Read (Init, Argc, Argv, Cb, Cb_Arg));
   pragma Export
     (C, C_Libghdl_Synth_Ghdl_Synth_Read,
      "ghdl_c__libghdl_synth__ghdl_synth_read");

   function C_Libghdl_Synth_Ghdl_Synth_With_Params (Entity_Decl : Node;
      Params : Pval_Cstring_Array_Acc; Nparams : Natural)
     return Synth_Instance_Acc is
      (Libghdl_Synth.Ghdl_Synth_With_Params (Entity_Decl, Params, Nparams));
   pragma Export
     (C, C_Libghdl_Synth_Ghdl_Synth_With_Params,
      "ghdl_c__libghdl_synth__ghdl_synth_with_params");

   function C_Name_Table_Get_Address (Id: Name_Id)
     return System.Address is
      (Name_Table.Get_Address (Id));
   pragma Export
     (C, C_Name_Table_Get_Address,
      "ghdl_c__name_table__get_address");

   function C_Name_Table_Get_Identifier_With_Len (Str : Thin_String_Ptr; Len
      : Natural)
     return Name_Id is
      (Name_Table.Get_Identifier_With_Len (Str, Len));
   pragma Export
     (C, C_Name_Table_Get_Identifier_With_Len,
      "ghdl_c__name_table__get_identifier_with_len");

   function C_Netlists_Create_Pval2 (Len : Uns32)
     return Pval is
      (Netlists.Create_Pval2 (Len));
   pragma Export
     (C, C_Netlists_Create_Pval2,
      "ghdl_c__netlists__create_pval2");

   function C_Netlists_Create_Pval4 (Len : Uns32)
     return Pval is
      (Netlists.Create_Pval4 (Len));
   pragma Export
     (C, C_Netlists_Create_Pval4,
      "ghdl_c__netlists__create_pval4");

   function C_Netlists_Get_Attribute_Name (Attr : Attribute)
     return Name_Id is
      (Netlists.Get_Attribute_Name (Attr));
   pragma Export
     (C, C_Netlists_Get_Attribute_Name,
      "ghdl_c__netlists__get_attribute_name");

   function C_Netlists_Get_Attribute_Next (Attr : Attribute)
     return Attribute is
      (Netlists.Get_Attribute_Next (Attr));
   pragma Export
     (C, C_Netlists_Get_Attribute_Next,
      "ghdl_c__netlists__get_attribute_next");

   function C_Netlists_Get_Attribute_Pval (Attr : Attribute)
     return Pval is
      (Netlists.Get_Attribute_Pval (Attr));
   pragma Export
     (C, C_Netlists_Get_Attribute_Pval,
      "ghdl_c__netlists__get_attribute_pval");

   function C_Netlists_Get_Attribute_Type (Attr : Attribute)
     return Uns32 is
      (Param_Type'Pos (Netlists.Get_Attribute_Type (Attr)));
   pragma Export
     (C, C_Netlists_Get_Attribute_Type,
      "ghdl_c__netlists__get_attribute_type");

   function C_Netlists_Get_Driver (I : Input)
     return Net is
      (Netlists.Get_Driver (I));
   pragma Export
     (C, C_Netlists_Get_Driver,
      "ghdl_c__netlists__get_driver");

   function C_Netlists_Get_First_Instance (M : Module)
     return Instance is
      (Netlists.Get_First_Instance (M));
   pragma Export
     (C, C_Netlists_Get_First_Instance,
      "ghdl_c__netlists__get_first_instance");

   function C_Netlists_Get_First_Sink (O : Net)
     return Input is
      (Netlists.Get_First_Sink (O));
   pragma Export
     (C, C_Netlists_Get_First_Sink,
      "ghdl_c__netlists__get_first_sink");

   function C_Netlists_Get_First_Sub_Module (M : Module)
     return Module is
      (Netlists.Get_First_Sub_Module (M));
   pragma Export
     (C, C_Netlists_Get_First_Sub_Module,
      "ghdl_c__netlists__get_first_sub_module");

   function C_Netlists_Get_Id (M : Module)
     return Module_Id is
      (Netlists.Get_Id (M));
   pragma Export
     (C, C_Netlists_Get_Id,
      "ghdl_c__netlists__get_id");

   function C_Netlists_Get_Input (Inst : Instance; Idx : Port_Idx)
     return Input is
      (Netlists.Get_Input (Inst, Idx));
   pragma Export
     (C, C_Netlists_Get_Input,
      "ghdl_c__netlists__get_input");

   function C_Netlists_Get_Input_Idx (I : Input)
     return Port_Idx is
      (Netlists.Get_Input_Idx (I));
   pragma Export
     (C, C_Netlists_Get_Input_Idx,
      "ghdl_c__netlists__get_input_idx");

   function C_Netlists_Get_Input_Parent (I : Input)
     return Instance is
      (Netlists.Get_Input_Parent (I));
   pragma Export
     (C, C_Netlists_Get_Input_Parent,
      "ghdl_c__netlists__get_input_parent");

   function C_Netlists_Get_Input_Port_First_Attribute (M : Module; Port :
      Port_Idx)
     return Attribute is
      (Netlists.Get_Input_Port_First_Attribute (M, Port));
   pragma Export
     (C, C_Netlists_Get_Input_Port_First_Attribute,
      "ghdl_c__netlists__get_input_port_first_attribute");

   function C_Netlists_Get_Instance_First_Attribute (Inst : Instance)
     return Attribute is
      (Netlists.Get_Instance_First_Attribute (Inst));
   pragma Export
     (C, C_Netlists_Get_Instance_First_Attribute,
      "ghdl_c__netlists__get_instance_first_attribute");

   function C_Netlists_Get_Instance_Name (Inst : Instance)
     return Sname is
      (Netlists.Get_Instance_Name (Inst));
   pragma Export
     (C, C_Netlists_Get_Instance_Name,
      "ghdl_c__netlists__get_instance_name");

   function C_Netlists_Get_Module (Inst : Instance)
     return Module is
      (Netlists.Get_Module (Inst));
   pragma Export
     (C, C_Netlists_Get_Module,
      "ghdl_c__netlists__get_module");

   function C_Netlists_Get_Module_Name (M : Module)
     return Sname is
      (Netlists.Get_Module_Name (M));
   pragma Export
     (C, C_Netlists_Get_Module_Name,
      "ghdl_c__netlists__get_module_name");

   function C_Netlists_Get_Nbr_Inputs (M : Module)
     return Port_Nbr is
      (Netlists.Get_Nbr_Inputs (M));
   pragma Export
     (C, C_Netlists_Get_Nbr_Inputs,
      "ghdl_c__netlists__get_nbr_inputs");

   function C_Netlists_Get_Nbr_Outputs (M : Module)
     return Port_Nbr is
      (Netlists.Get_Nbr_Outputs (M));
   pragma Export
     (C, C_Netlists_Get_Nbr_Outputs,
      "ghdl_c__netlists__get_nbr_outputs");

   function C_Netlists_Get_Nbr_Params (M : Module)
     return Param_Nbr is
      (Netlists.Get_Nbr_Params (M));
   pragma Export
     (C, C_Netlists_Get_Nbr_Params,
      "ghdl_c__netlists__get_nbr_params");

   function C_Netlists_Get_Net_Parent (O : Net)
     return Instance is
      (Netlists.Get_Net_Parent (O));
   pragma Export
     (C, C_Netlists_Get_Net_Parent,
      "ghdl_c__netlists__get_net_parent");

   function C_Netlists_Get_Next_Instance (Inst : Instance)
     return Instance is
      (Netlists.Get_Next_Instance (Inst));
   pragma Export
     (C, C_Netlists_Get_Next_Instance,
      "ghdl_c__netlists__get_next_instance");

   function C_Netlists_Get_Next_Sink (I : Input)
     return Input is
      (Netlists.Get_Next_Sink (I));
   pragma Export
     (C, C_Netlists_Get_Next_Sink,
      "ghdl_c__netlists__get_next_sink");

   function C_Netlists_Get_Next_Sub_Module (M : Module)
     return Module is
      (Netlists.Get_Next_Sub_Module (M));
   pragma Export
     (C, C_Netlists_Get_Next_Sub_Module,
      "ghdl_c__netlists__get_next_sub_module");

   function C_Netlists_Get_Output (Inst : Instance; Idx : Port_Idx)
     return Net is
      (Netlists.Get_Output (Inst, Idx));
   pragma Export
     (C, C_Netlists_Get_Output,
      "ghdl_c__netlists__get_output");

   function C_Netlists_Get_Output_Idx (O : Net)
     return Port_Idx is
      (Netlists.Get_Output_Idx (O));
   pragma Export
     (C, C_Netlists_Get_Output_Idx,
      "ghdl_c__netlists__get_output_idx");

   function C_Netlists_Get_Output_Port_First_Attribute (M : Module; Port :
      Port_Idx)
     return Attribute is
      (Netlists.Get_Output_Port_First_Attribute (M, Port));
   pragma Export
     (C, C_Netlists_Get_Output_Port_First_Attribute,
      "ghdl_c__netlists__get_output_port_first_attribute");

   function C_Netlists_Get_Param_Pval (Inst : Instance; Param : Param_Idx)
     return Pval is
      (Netlists.Get_Param_Pval (Inst, Param));
   pragma Export
     (C, C_Netlists_Get_Param_Pval,
      "ghdl_c__netlists__get_param_pval");

   function C_Netlists_Get_Param_Uns32 (Inst : Instance; Param : Param_Idx)
     return Uns32 is
      (Netlists.Get_Param_Uns32 (Inst, Param));
   pragma Export
     (C, C_Netlists_Get_Param_Uns32,
      "ghdl_c__netlists__get_param_uns32");

   function C_Netlists_Get_Pval_Length (P : Pval)
     return Uns32 is
      (Netlists.Get_Pval_Length (P));
   pragma Export
     (C, C_Netlists_Get_Pval_Length,
      "ghdl_c__netlists__get_pval_length");

   function C_Netlists_Get_Self_Instance (M : Module)
     return Instance is
      (Netlists.Get_Self_Instance (M));
   pragma Export
     (C, C_Netlists_Get_Self_Instance,
      "ghdl_c__netlists__get_self_instance");

   function C_Netlists_Get_Sname_Index (Name : Sname)
     return Int32 is
      (Netlists.Get_Sname_Index (Name));
   pragma Export
     (C, C_Netlists_Get_Sname_Index,
      "ghdl_c__netlists__get_sname_index");

   function C_Netlists_Get_Sname_Kind (Name : Sname)
     return Uns32 is
      (Sname_Kind'Pos (Netlists.Get_Sname_Kind (Name)));
   pragma Export
     (C, C_Netlists_Get_Sname_Kind,
      "ghdl_c__netlists__get_sname_kind");

   function C_Netlists_Get_Sname_Prefix (Name : Sname)
     return Sname is
      (Netlists.Get_Sname_Prefix (Name));
   pragma Export
     (C, C_Netlists_Get_Sname_Prefix,
      "ghdl_c__netlists__get_sname_prefix");

   function C_Netlists_Get_Sname_Suffix (Name : Sname)
     return Name_Id is
      (Netlists.Get_Sname_Suffix (Name));
   pragma Export
     (C, C_Netlists_Get_Sname_Suffix,
      "ghdl_c__netlists__get_sname_suffix");

   function C_Netlists_Get_Sname_Version (Name : Sname)
     return Uns32 is
      (Netlists.Get_Sname_Version (Name));
   pragma Export
     (C, C_Netlists_Get_Sname_Version,
      "ghdl_c__netlists__get_sname_version");

   function C_Netlists_Get_Width (N : Net)
     return Width is
      (Netlists.Get_Width (N));
   pragma Export
     (C, C_Netlists_Get_Width,
      "ghdl_c__netlists__get_width");

   function C_Read_Pval_Val (P : Pval; Off : Uns32)
     return Uns32 is
      (Netlists.Read_Pval (P, Off).Val);
   pragma Export
     (C, C_Read_Pval_Val,
      "ghdl_c__netlists__read_pval_val");

   function C_Read_Pval_Zx (P : Pval; Off : Uns32)
     return Uns32 is
      (Netlists.Read_Pval (P, Off).Zx);
   pragma Export
     (C, C_Read_Pval_Zx,
      "ghdl_c__netlists__read_pval_zx");

   function C_Utils_Get_Id (Inst : Instance)
     return Module_Id is
      (Netlists.Utils.Get_Id (Inst));
   pragma Export
     (C, C_Utils_Get_Id,
      "ghdl_c__netlists__utils__get_id");

   function C_Utils_Get_Inout_Flag (M : Module; I : Port_Idx)
     return Uns32 is
      (Boolean'Pos (Netlists.Utils.Get_Inout_Flag (M, I)));
   pragma Export
     (C, C_Utils_Get_Inout_Flag,
      "ghdl_c__netlists__utils__get_inout_flag");

   function C_Utils_Get_Input_Name (M : Module; I : Port_Idx)
     return Sname is
      (Netlists.Utils.Get_Input_Name (M, I));
   pragma Export
     (C, C_Utils_Get_Input_Name,
      "ghdl_c__netlists__utils__get_input_name");

   function C_Utils_Get_Input_Net (Inst : Instance; Idx : Port_Idx)
     return Net is
      (Netlists.Utils.Get_Input_Net (Inst, Idx));
   pragma Export
     (C, C_Utils_Get_Input_Net,
      "ghdl_c__netlists__utils__get_input_net");

   function C_Utils_Get_Input_Width (M : Module; I : Port_Idx)
     return Width is
      (Netlists.Utils.Get_Input_Width (M, I));
   pragma Export
     (C, C_Utils_Get_Input_Width,
      "ghdl_c__netlists__utils__get_input_width");

   function C_Utils_Get_Output_Name (M : Module; I : Port_Idx)
     return Sname is
      (Netlists.Utils.Get_Output_Name (M, I));
   pragma Export
     (C, C_Utils_Get_Output_Name,
      "ghdl_c__netlists__utils__get_output_name");

   function C_Utils_Get_Output_Width (M : Module; I : Port_Idx)
     return Width is
      (Netlists.Utils.Get_Output_Width (M, I));
   pragma Export
     (C, C_Utils_Get_Output_Width,
      "ghdl_c__netlists__utils__get_output_width");

   function C_Utils_Get_Param_Name (M : Module; I : Param_Idx)
     return Sname is
      (Netlists.Utils.Get_Param_Name (M, I));
   pragma Export
     (C, C_Utils_Get_Param_Name,
      "ghdl_c__netlists__utils__get_param_name");

   function C_Utils_Get_Param_Type (M : Module; I : Param_Idx)
     return Uns32 is
      (Param_Type'Pos (Netlists.Utils.Get_Param_Type (M, I)));
   pragma Export
     (C, C_Utils_Get_Param_Type,
      "ghdl_c__netlists__utils__get_param_type");

   function C_Utils_Has_One_Connection (O : Net)
     return Uns32 is
      (Boolean'Pos (Netlists.Utils.Has_One_Connection (O)));
   pragma Export
     (C, C_Utils_Has_One_Connection,
      "ghdl_c__netlists__utils__has_one_connection");

   procedure C_Write_Pval (P : Pval; Off : Uns32; Val : Uns32; Zx : Uns32);
   pragma Export
     (C, C_Write_Pval,
      "ghdl_c__netlists__write_pval");

   function C_Vhdl_Context_Get_Instance_Module (Inst : Synth_Instance_Acc)
     return Module is
      (Synth.Vhdl_Context.Get_Instance_Module (Inst));
   pragma Export
     (C, C_Vhdl_Context_Get_Instance_Module,
      "ghdl_c__synth__vhdl_context__get_instance_module");

   function C_Vhdl_Context_Get_Top_Module (Inst : Synth_Instance_Acc)
     return Module is
      (Synth.Vhdl_Context.Get_Top_Module (Inst));
   pragma Export
     (C, C_Vhdl_Context_Get_Top_Module,
      "ghdl_c__synth__vhdl_context__get_top_module");
end Libghdl_Synth_C;
