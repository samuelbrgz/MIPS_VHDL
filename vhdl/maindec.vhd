library ieee;
use ieee.std_logic_1164.all;

entity maindec is
	port(
		Opcode : in std_logic_vector(5 downto 0);
		MemtoReg, MemWrite, Branch, ALUSrc, RegDst, RegWrite : out std_logic;
		ALUOp : out std_logic_vector(1 downto 0)

	);
end entity maindec;

architecture rtl of maindec is
begin
	process(Opcode)
		begin
			if Opcode = "000000" then
				MemtoReg <= '0';
				MemWrite <= '0';
				AluSrc <= '0';
				Branch <= '0';
				RegDst <= '1';
				RegWrite <= '1';
				AluOp <= "10";
			else
				MemtoReg <= '0';
				MemWrite <= '0';
				AluSrc <= '0';
				Branch <= '0';
				RegDst <= '0';
				RegWrite <= '0';
				AluOp <= "00";
			end if;
	end process;
end architecture rtl;
		
		