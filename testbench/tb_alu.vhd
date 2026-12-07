library ieee;
use ieee.std_logic_1164.all;

entity tb_alu is
end tb_alu;

architecture sim of tb_alu is

    component alu
        port(
            SrcA       : in  std_logic_vector(31 downto 0);
            SrcB       : in  std_logic_vector(31 downto 0);
            ALUControl : in  std_logic_vector(2 downto 0);
            shamt      : in  std_logic_vector(4 downto 0);
            ALUResult  : out std_logic_vector(31 downto 0);
            zero       : out std_logic;
            overflow   : out std_logic
        );
    end component;

        signal SrcA       : std_logic_vector(31 downto 0) := (others => '0');
    signal SrcB       : std_logic_vector(31 downto 0) := (others => '0');
    signal ALUControl : std_logic_vector(2 downto 0)  := (others => '0');
    signal shamt      : std_logic_vector(4 downto 0)  := (others => '0');
    signal ALUResult  : std_logic_vector(31 downto 0);
    signal zero       : std_logic;
    signal overflow   : std_logic;

    constant C_ADD : std_logic_vector(2 downto 0) := "010";
    constant C_SUB : std_logic_vector(2 downto 0) := "110";
    constant C_AND : std_logic_vector(2 downto 0) := "000";
    constant C_OR  : std_logic_vector(2 downto 0) := "001";

begin

    mainalu: alu
        port map(
            SrcA       => SrcA,
            SrcB       => SrcB,
            ALUControl => ALUControl,
            shamt      => shamt,
            ALUResult  => ALUResult,
            zero       => zero,
            overflow   => overflow
        );

       testes: process
    begin
        -- ADD 
        -- 1) pos + neg: 12 + (-10) = 2
        SrcA <= x"0000000C"; SrcB <= x"FFFFFFF6"; ALUControl <= C_ADD; wait for 10 ns;
        assert ALUResult = x"00000002" and zero = '0' and overflow = '0'
            report "Erro no teste 1 (add pos + neg)" severity error;

        -- 2) com zero: 12 + 0 = 12
        SrcA <= x"0000000C"; SrcB <= x"00000000"; ALUControl <= C_ADD; wait for 10 ns;
        assert ALUResult = x"0000000C" and zero = '0' and overflow = '0'
            report "Erro no teste 2 (add com zero)" severity error;

        -- 3) neg + neg: -10 + (-5) = -15
        SrcA <= x"FFFFFFF6"; SrcB <= x"FFFFFFFB"; ALUControl <= C_ADD; wait for 10 ns;
        assert ALUResult = x"FFFFFFF1" and zero = '0' and overflow = '0'
            report "Erro no teste 3 (add neg + neg)" severity error;

        -- 4) pos + pos: 12 + 1 = 13
        SrcA <= x"0000000C"; SrcB <= x"00000001"; ALUControl <= C_ADD; wait for 10 ns;
        assert ALUResult = x"0000000D" and zero = '0' and overflow = '0'
            report "Erro no teste 4 (add pos + pos)" severity error;

        -- 5) overflow: maior positivo + 1
        SrcA <= x"7FFFFFFF"; SrcB <= x"00000001"; ALUControl <= C_ADD; wait for 10 ns;
        assert ALUResult = x"80000000" and zero = '0' and overflow = '1'
            report "Erro no teste 5 (add overflow pos + pos)" severity error;

        -- 6) overflow: menor negativo + (-1)
        SrcA <= x"80000000"; SrcB <= x"FFFFFFFF"; ALUControl <= C_ADD; wait for 10 ns;
        assert ALUResult = x"7FFFFFFF" and zero = '0' and overflow = '1'
            report "Erro no teste 6 (add overflow neg + neg)" severity error;

        -- SUB 
        -- 7) pos - pos com resultado negativo: 1 - 12 = -11
        SrcA <= x"00000001"; SrcB <= x"0000000C"; ALUControl <= C_SUB; wait for 10 ns;
        assert ALUResult = x"FFFFFFF5" and zero = '0' and overflow = '0'
            report "Erro no teste 7 (sub pos - pos)" severity error;

        -- 8) neg - neg: -11 - (-10) = -1
        SrcA <= x"FFFFFFF5"; SrcB <= x"FFFFFFF6"; ALUControl <= C_SUB; wait for 10 ns;
        assert ALUResult = x"FFFFFFFF" and zero = '0' and overflow = '0'
            report "Erro no teste 8 (sub neg - neg)" severity error;

        -- 9) neg - zero: -10 - 0 = -10
        SrcA <= x"FFFFFFF6"; SrcB <= x"00000000"; ALUControl <= C_SUB; wait for 10 ns;
        assert ALUResult = x"FFFFFFF6" and zero = '0' and overflow = '0'
            report "Erro no teste 9 (sub neg - zero)" severity error;

        -- 10) resultado zero: 12 - 12 = 0 (zero = 1)
        SrcA <= x"0000000C"; SrcB <= x"0000000C"; ALUControl <= C_SUB; wait for 10 ns;
        assert ALUResult = x"00000000" and zero = '1' and overflow = '0'
            report "Erro no teste 10 (sub resultado zero)" severity error;

        -- 11) overflow: menor negativo - 1
        SrcA <= x"80000000"; SrcB <= x"00000001"; ALUControl <= C_SUB; wait for 10 ns;
        assert ALUResult = x"7FFFFFFF" and zero = '0' and overflow = '1'
            report "Erro no teste 11 (sub overflow neg - pos)" severity error;

        -- 12) overflow: maior positivo - (-1)
        SrcA <= x"7FFFFFFF"; SrcB <= x"FFFFFFFF"; ALUControl <= C_SUB; wait for 10 ns;
        assert ALUResult = x"80000000" and zero = '0' and overflow = '1'
            report "Erro no teste 12 (sub overflow pos - neg)" severity error;

        -- AND
        -- 13) as 4 combinacoes de bits
        SrcA <= x"FFFFFFF6"; SrcB <= x"0000000C"; ALUControl <= C_AND; wait for 10 ns;
        assert ALUResult = x"00000004" and zero = '0' and overflow = '0'
            report "Erro no teste 13 (and 4 combinacoes)" severity error;

        -- 14) com zero
        SrcA <= x"0000000C"; SrcB <= x"00000000"; ALUControl <= C_AND; wait for 10 ns;
        assert ALUResult = x"00000000" and zero = '1' and overflow = '0'
            report "Erro no teste 14 (and com zero)" severity error;

        -- 15) F and F = F
        SrcA <= x"FFFFFFFF"; SrcB <= x"FFFFFFFF"; ALUControl <= C_AND; wait for 10 ns;
        assert ALUResult = x"FFFFFFFF" and zero = '0' and overflow = '0'
            report "Erro no teste 15 (and F and F)" severity error;

        -- 16) operacao logica nunca gera overflow
        SrcA <= x"7FFFFFFF"; SrcB <= x"00000001"; ALUControl <= C_AND; wait for 10 ns;
        assert ALUResult = x"00000001" and zero = '0' and overflow = '0'
            report "Erro no teste 16 (and sem overflow)" severity error;

        -- OR
        -- 17) as 4 combinacoes de bits
        SrcA <= x"FFFFFFF6"; SrcB <= x"0000000C"; ALUControl <= C_OR; wait for 10 ns;
        assert ALUResult = x"FFFFFFFE" and zero = '0' and overflow = '0'
            report "Erro no teste 17 (or 4 combinacoes)" severity error;

        -- 18) com zero
        SrcA <= x"0000000C"; SrcB <= x"00000000"; ALUControl <= C_OR; wait for 10 ns;
        assert ALUResult = x"0000000C" and zero = '0' and overflow = '0'
            report "Erro no teste 18 (or com zero)" severity error;

        -- 19) zero com zero (zero = 1)
        SrcA <= x"00000000"; SrcB <= x"00000000"; ALUControl <= C_OR; wait for 10 ns;
        assert ALUResult = x"00000000" and zero = '1' and overflow = '0'
            report "Erro no teste 19 (or zero com zero)" severity error;

        -- 20) operacao logica nunca gera overflow
        SrcA <= x"7FFFFFFF"; SrcB <= x"00000001"; ALUControl <= C_OR; wait for 10 ns;
        assert ALUResult = x"7FFFFFFF" and zero = '0' and overflow = '0'
            report "Erro no teste 20 (or sem overflow)" severity error;

        report "Fim do tb_alu" severity note;
        wait;
    end process;

end sim;