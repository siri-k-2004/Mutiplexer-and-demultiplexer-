library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DEMUX_1_to_2_tb is
end DEMUX_1_to_2_tb;

architecture Testbench of DEMUX_1_to_2_tb is

    -- Component Declaration for the Unit Under Test (UUT)
    component DEMUX_1_to_2
        Port ( D : in  STD_LOGIC;
               S : in  STD_LOGIC;
               A : out STD_LOGIC;
               B : out STD_LOGIC);
    end component;

    -- Signals for the testbench with initial values
    signal D_tb : STD_LOGIC := '0';
    signal S_tb : STD_LOGIC := '0';
    signal A_tb, B_tb : STD_LOGIC;

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: DEMUX_1_to_2 port map (
        D => D_tb,
        S => S_tb,
        A => A_tb,
        B => B_tb
    );

    -- *** MODIFIED STIMULUS GENERATION ***
    -- Create a periodic signal for the data input D. It toggles every 10 ns.
    D_tb <= not D_tb after 10 ns;

    -- Create a slower periodic signal for the select input S. It toggles every 20 ns.
    S_tb <= not S_tb after 20 ns;

end Testbench;
