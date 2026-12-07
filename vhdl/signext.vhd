library ieee;
use ieee.std_logic_1164.all;

entity signext is
    port (
        a : in std_logic_vector(15 downto 0);
        y : out std_logic_vector(31 downto 0)
    );
end entity;

architecture behavorial of signext is
    begin
        process(a)
        begin
            if a(15) = '1' then
                y <= x"FFFF" & a;
            else
                y <= x"0000" & a;
            end if;    
        end process;
end architecture;