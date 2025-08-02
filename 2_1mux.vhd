library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Entity declaration for a 2-to-1 Multiplexer
entity MUX_2_to_1 is
    Port ( A   : in  STD_LOGIC;  -- Data input 0
           B   : in  STD_LOGIC;  -- Data input 1
           S   : in  STD_LOGIC;  -- Select input
           Y   : out STD_LOGIC); -- Output
end MUX_2_to_1;

-- Architecture definition
architecture Behavioral of MUX_2_to_1 is
begin
    -- When S='0', Y gets A. Otherwise, Y gets B.
    with S select
        Y <= A when '0',
             B when others;
end Behavioral;
