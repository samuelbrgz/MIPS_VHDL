library ieee;
use ieee.std_logic_1164.all;

entity controller is
	port(
		Op, Funct : in std_logic_vector(5 downto 0);
		MemtoReg, MemWrite, Branch, ALUSrc, RegDst, RegWrite : out std_logic;
		ALUControl : out std_logic_vector(2 downto 0)
	);
end entity;

architecture struct of controller is
		component maindec
			port(
				Opcode : in std_logic_vector(5 downto 0);
				MemtoReg, MemWrite, Branch, ALUSrc, RegDst, RegWrite : out std_logic;
				ALUOp : out std_logic_vector(1 downto 0)
			);
		end component;
		component aludec
			port(
				Funct : in std_logic_vector(5 downto 0);
				ALUOp : in std_logic_vector(1 downto 0);
				ALUControl : out std_logic_vector(2 downto 0)
			);
		end component;
		
		signal currControl: std_logic_vector(2 downto 0);
		signal currRegWrite : std_logic;
		signal aluop: std_logic_vector(1 downto 0);
		
		for md: maindec use entity work.maindec(rtl);
		for ad: aludec use entity work.aludec(rtl);
begin
		md: maindec port map(
			Opcode => op,
			MemtoReg => MemtoReg,
			MemWrite => MemWrite,
			Branch => Branch,
			ALUSrc => ALUSrc,
			RegDst => RegDst,
			RegWrite => currRegWrite,
			ALUOp => aluop
		);
		ad: aludec port map(
			Funct => Funct,
			ALUControl => currControl,
			ALUOp => aluop
		);
		
		ALUControl <= currControl;
		RegWrite <= '0' when currControl = "111" else currRegWrite;
		
end architecture struct;
		