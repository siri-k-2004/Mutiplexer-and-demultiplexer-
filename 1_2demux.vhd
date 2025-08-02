library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DEMUX_1_to_2 is
    Port ( D : in  STD_LOGIC;
           S : in  STD_LOGIC;
           A : out STD_LOGIC;
           B : out STD_LOGIC);
end DEMUX_1_to_2;

architecture Behavioral of DEMUX_1_to_2 is
begin
    process(D, S)
    begin
        if S = '0' then
            A <= D;
            B <= 'Z'; -- High-impedance state for the unselected output
        else
            A <= 'Z';
            B <= D;
        end if;
    end process;
end Behavioral;
