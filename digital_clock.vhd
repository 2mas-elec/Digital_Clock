library IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

entity digital_clock is
    port(
        clock : in std_logic;
        reset : in std_logic;
        hex0,hex1,hex2,hex3,hex4,hex5 : out std_logic_vector(6 downto 0)
    ) ;
end digital_clock;

architecture bhv of digital_clock is

    signal clk_insd : std_logic;
    signal rst_insd : std_logic;
    signal tik_insd : std_logic;
    signal  sec_unit_insd,min_unit_insd,hour_unit_insd : integer range 0 to 9 :=0;
    signal  sec_dez_insd,min_dez_insd : integer range 0 to 5 :=0;
    signal  hour_dez_insd : integer range 0 to 2 :=0;
    signal segments_insd : std_logic_vector(6 downto 0);

    begin
        clk_insd <= clock;
        rst_insd <= reset;

        U1 : entity work.div_clk port map(clk=>clk_insd, reset=>rst_insd, tik=>tik_insd);

        U2 : entity work.cmpt_log port map(tik=>tik_insd,
                                            reset=>rst_insd,
                                            sec_u=>sec_unit_insd,
                                            sec_d=>sec_dez_insd,
                                            min_u=>min_unit_insd,
                                            min_d=>min_dez_insd,
                                            hour_u=>hour_unit_insd,
                                            hour_d=>hour_dez_insd);
        
        U3 : entity work.disp7seg port map(reset=>rst_insd, number=>sec_unit_insd, segments=>hex0);
        U4 : entity work.disp7seg port map(reset=>rst_insd, number=>sec_dez_insd, segments=>hex1);
        U5 : entity work.disp7seg port map(reset=>rst_insd, number=>min_unit_insd, segments=>hex2);
        U6 : entity work.disp7seg port map(reset=>rst_insd, number=>min_dez_insd, segments=>hex3);
        U7 : entity work.disp7seg port map(reset=>rst_insd, number=>hour_unit_insd, segments=>hex4);
        U8 : entity work.disp7seg port map(reset=>rst_insd, number=>hour_dez_insd, segments=>hex5);
    end bhv;