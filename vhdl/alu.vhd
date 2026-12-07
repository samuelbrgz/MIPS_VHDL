library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu is
    port (
        SrcA : in std_logic_vector(31 downto 0);
        SrcB : in std_logic_vector(31 downto 0);
        ALUControl : in std_logic_vector(2 downto 0);
        shamt : in std_logic_vector(4 downto 0);
        ALUResult : out std_logic_vector(31 downto 0);
        zero : out std_logic;
        overflow : out std_logic
    );
end entity;

architecture behavorial of alu is
    begin
        process(SrcA, SrcB, ALUControl, shamt)
            variable temp : std_logic_vector(31 downto 0);
        begin
            overflow <= '0';
            case ALUControl is
                when "010" =>
                    temp := std_logic_vector(signed(SrcA) + signed(SrcB));
                    ALUResult <= temp;
                    overflow <= (not (SrcA(31) xor SrcB(31))) and (SrcA(31) xor temp(31));
                when "110" =>
                    temp := std_logic_vector(signed(SrcA) - signed(SrcB));
                    ALUResult <= temp;
                    overflow <= (SrcA(31) xor SrcB(31)) and (SrcA(31) xor temp(31));
                when "000" =>
                    temp := std_logic_vector(SrcA and SrcB);
                    ALUResult <= temp;
                when "001" =>
                    temp := std_logic_vector(SrcA or SrcB);
                    ALUResult <= temp;
                when others =>
                    temp := x"00000000";
                    ALUResult <= temp;
            end case;
            if (temp = x"00000000") then
                zero <= '1';
            else
                zero <= '0';
            end if;
        end process;
end architecture;