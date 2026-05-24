library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity digital_clock_tb is
end digital_clock_tb;

architecture bhv of digital_clock_tb is
    signal clk_50MHZ,reset : std_logic :='0';
    signal hex0,hex1,hex2,hex3,hex4,hex5 : std_logic_vector(6 downto 0);

    component digital_clock port(
        clock,reset : in std_logic;
        hex0,hex1,hex2,hex3,hex4,hex5 : out std_logic_vector(6 downto 0)
    );end component;

    begin
        uut: digital_clock port map(
            clock => clk_50MHZ, 
            reset => reset,
            hex0 => hex0, hex1 => hex1,
            hex2 => hex2, hex3 => hex3,
            hex4 => hex4, hex5 => hex5
        );
        process
        begin
            clk_50MHZ<='0';wait for 20ns;clk_50MHZ<='1';wait for 20ns;
        end process;
        process
        begin
            reset <= '1';wait for 40 ns;
            reset <= '0';wait;
        end process;

    end bhv;    