library ieee;
use ieee.std_logic_1164.all;

entity aludec is 
	port(
		Funct : in std_logic_vector(5 downto 0);
		ALUOp : in std_logic_vector(1 downto 0);
		ALUControl : out std_logic_vector(2 downto 0)
	);
end entity;

architecture rtl of aludec is
begin
 process(ALUop, Funct)
	begin 
		case ALUop is
				when "00" => ALUControl <= "010"; -- add
				when "01" => ALUControl <= "110"; -- sub
				when others => case Funct is
										when "100000" => ALUControl <= "010"; -- add
										when "100010" => ALUControl <= "110"; -- sub
										when "100100" => ALUControl <= "000"; -- and
										when "100101" => ALUControl <= "001"; -- or
										when "100110" => ALUControl <= "100"; -- xor
										when others => ALUControl <= "111"; -- instruçao invalida
									end case;
		end case;
	end process;
end architecture rtl;