library ieee;
use ieee.std_logic_1164.all;
library modelsim_lib;
use modelsim_lib.util.all;

entity tb_mips is
end entity tb_mips;

architecture test of tb_mips is
	type ramtype is array (31 downto 0) of std_logic_vector(31 downto 0);
	signal regs_spy : ramtype;

	signal clk_tb      : std_logic;
	signal rst_tb      : std_logic;
	signal zero_tb     : std_logic;
	signal overflow_tb : std_logic;
	signal Result_tb   : std_logic_vector(31 downto 0);
	signal PC_tb       : std_logic_vector(31 downto 0);
	signal PCbranch_tb : std_logic_vector(31 downto 0);
	signal WriteData_tb: std_logic_vector(31 downto 0);
begin
	dut : entity work.mips
		port map(
			clk       => clk_tb,
			rst       => rst_tb,
			zero      => zero_tb,
			overflow  => overflow_tb,
			Result    => Result_tb,
			PC        => PC_tb,
			PCBranch  => PCbranch_tb,
			WriteData => WriteData_tb
		);

	clock : process
	begin
		clk_tb <= '0'; wait for 5 ns;
		clk_tb <= '1'; wait for 5 ns;
	end process;

	reset : process
	begin
		rst_tb <= '1';
		wait for 22 ns;
		rst_tb <= '0';
		wait;
	end process;

	espiao : process
	begin
		init_signal_spy("/tb_mips/dut/rf/mem", "/tb_mips/regs_spy");
		wait;
	end process;

	verify : process
	begin
		wait for 30 ns;
		assert PC_tb = X"00000004" report "PC incorreto" severity error;

		wait for 170 ns;
		assert regs_spy(8)  = X"00000002" report "$t0 errado" severity error;
		assert regs_spy(9)  = X"0000000C" report "$t1 errado" severity error;
		assert regs_spy(16) = X"FFFFFFF1" report "$s0 errado" severity error;
		assert regs_spy(10) = X"FFFFFFF5" report "$t2 errado" severity error;
		assert regs_spy(11) = X"FFFFFFFF" report "$t3 errado" severity error;
		assert regs_spy(12) = X"FFFFFFF6" report "$t4 errado" severity error;
		assert regs_spy(23) = X"00000000" report "$s7 errado" severity error;
		assert regs_spy(13) = X"00000004" report "$t5 errado" severity error;
		assert regs_spy(14) = X"00000000" report "$t6 errado" severity error;
		assert regs_spy(15) = X"FFFFFFFE" report "$t7 errado" severity error;
		assert regs_spy(24) = X"0000000C" report "$t8 errado" severity error;
		assert regs_spy(0)  = X"00000000" report "$zero foi escrito" severity error;
		assert regs_spy(2)  = X"00000000" report "$v0 escrito com overflow" severity error;
		assert regs_spy(3)  = X"00000000" report "$v1 escrito com overflow" severity error;

		report "Verificacao concluida";
		wait;
	end process;
end architecture;