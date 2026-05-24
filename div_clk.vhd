library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity div_clk is
    port(
        clk : in std_logic;
        reset : in std_logic;
        tik : out std_logic :='0'
    );
end div_clk;

architecture bhv of div_clk is
    signal timer : integer range 0 to 49999999 :=0;
    begin
        process(clk)
        begin
            if reset = '1' then
                tik<='0';
            elsif rising_edge(clk) then 
                if timer < 49999999 then
                    timer<=timer+1;
                    tik<='0';
                else 
                    tik<='1';
                    timer<=0;
                end if;
            end if;
        end process;
    end bhv;