library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Testbench entity is empty
entity MUX_2_to_1_tb is
end MUX_2_to_1_tb;

architecture Testbench of MUX_2_to_1_tb is

    -- Component Declaration for the Unit Under Test (UUT)
    component MUX_2_to_1
        Port ( A   : in  STD_LOGIC;
               B   : in  STD_LOGIC;
               S   : in  STD_LOGIC;
               Y   : out STD_LOGIC);
    end component;

    -- Testbench signals with initial values
    signal A_tb, B_tb, S_tb : STD_LOGIC := '0';
    signal Y_tb             : STD_LOGIC;

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: MUX_2_to_1 port map (
        A => A_tb,
        B => B_tb,
        S => S_tb,
        Y => Y_tb
    );

    -- STIMULUS GENERATION --
    -- Create periodic signals with different frequencies to test all input combinations.
    -- Fastest signal for input A (10 ns period)
    A_tb <= not A_tb after 5ns;

    -- Slower signal for input B (20 ns period)
    B_tb <= not B_tb after 10ns;

    -- Slowest signal for the select line S (40 ns period)
    S_tb <= not S_tb after 20ns;

end Testbench;
