library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity regfile is
	port(
		clk, rst, WE3 : in std_logic;
		rA1, rA2, wa3 : in std_logic_vector(4 downto 0);
		WD3 : in std_logic_vector(31 downto 0);
		RD1, RD2 : out std_logic_vector(31 downto 0)
	);
end entity;
architecture behave of regfile is
	type ramtype is array (31 downto 0) of STD_LOGIC_VECTOR(31 downto 0);
	signal mem: ramtype;
begin
	process(clk, rst) 
	begin
		if rst = '1' then
			mem <= (others => (others => '0'));
			mem(17) <= X"0000000C";
			mem(18) <= X"00000001";
			mem(19) <= X"FFFFFFF6";
			mem(20) <= X"FFFFFFFB";
			mem(21) <= X"7FFFFFFF";
			mem(22) <= X"80000000";
		elsif rising_edge(clk) then
			if WE3 = '1' and to_integer(unsigned(wa3)) /= 0 then
				mem(to_integer(unsigned(wa3))) <= WD3;
			end if;
		end if;
	end process;
	process(rA1, rA2, mem) 
	begin
		if (to_integer(unsigned(rA1)) = 0) then 
			RD1 <= X"00000000";
		else 
			RD1 <= mem(to_integer(unsigned(ra1)));
		end if;
		if (to_integer(unsigned(rA2)) = 0) then 
			rd2 <= X"00000000";
		else 
			RD2 <= mem(to_integer(unsigned(rA2)));
		end if;
	end process;
end architecture behave;