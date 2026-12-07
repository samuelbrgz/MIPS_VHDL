--library IEEE;
--use IEEE.STD_LOGIC_1164.ALL;
--use IEEE.NUMERIC_STD.ALL;
--use std.textio.all;
--use ieee.std_logic_textio.all; 
--
--entity imem is
--    port (
--        addr  : in  std_logic_vector(7 downto 0);
--        rd : out std_logic_vector(31 downto 0)
--    );
--end entity;
--
--architecture behavioral of imem is
--
--    type ram_type is array (0 to 255) of std_logic_vector(31 downto 0);
--
--    impure function init_mem(file_name : in string) return ram_type is
--        file text_file       : text open read_mode is file_name;
--        variable text_line   : line;
--        variable mem_content : ram_type := (others => (others => '0'));
--        variable hex_val     : std_logic_vector(31 downto 0);
--    begin
--        for i in 0 to 255 loop
--            if not endfile(text_file) then
--                readline(text_file, text_line);
--                hread(text_line, hex_val);
--                mem_content(i) := hex_val;
--            end if;
--        end loop;
--        return mem_content;
--    end function;
--
--    signal RAM : ram_type := init_mem("memfile.dat");
--	 
--begin
--    rd <= RAM(to_integer(unsigned(addr)));
--end architecture;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity imem is

    port (
        addr : in  std_logic_vector(7 downto 0);
        rd   : out std_logic_vector(31 downto 0)
    );
end entity;

architecture behavioral of imem is

    type ram_type is array (0 to 225) of std_logic_vector(31 downto 0);
    signal RAM : ram_type;

    -- ========================================================
    -- AVALIAÇÃO DO MIF PELO SINTETIZADOR DO QUARTUS
    -- ========================================================
    attribute ram_init_file : string;
    attribute ram_init_file of RAM : signal is "memfile.mif";

begin

    rd <= RAM(to_integer(unsigned(addr)));
end architecture;
