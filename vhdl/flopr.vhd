library ieee;
use ieee.std_logic_1164.all;

entity flopr is
	generic(
		width : positive := 32
	);
	port(
		d : in std_logic_vector(width - 1 downto 0);
		clk, rst : in std_logic;
		q : out std_logic_vector(width - 1 downto 0)
		
	);
end entity flopr;

architecture rtl of flopr is
	begin
		process(clk, rst)
			begin
				if rst = '1' then q <= (others => '0');
				elsif rising_edge(clk) then
					q <= d;
				end if;
			end process;
	end architecture rtl;
				
				
				