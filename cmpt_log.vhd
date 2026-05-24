library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity cmpt_log is
    port(
        tik    : in  std_logic;
        reset  : in  std_logic;
        sec_u  : out integer range 0 to 9 :=0;
        sec_d  : out integer range 0 to 5 :=0;
        min_u  : out integer range 0 to 9 :=0;
        min_d  : out integer range 0 to 5 :=0;
        hour_u : out integer range 0 to 9 :=0;
        hour_d : out integer range 0 to 2 :=0
    );
end cmpt_log;

architecture bhv of cmpt_log is
    signal  sec_unit,min_unit,hour_unit : integer range 0 to 9 :=0;
    signal  sec_dez,min_dez : integer range 0 to 5 :=0;
    signal  hour_dez : integer range 0 to 2 :=0;
   
    begin
        process(tik,reset)
        begin
            if reset = '1' then
                sec_unit<=0;sec_dez<=0;
                min_unit<=0;min_dez<=0;
                hour_unit<=0;hour_dez<=0;
            elsif rising_edge(tik) then
                if sec_unit = 9 then
                    sec_unit<=0;
                    if sec_dez = 5 then
                        sec_dez<=0;
                        if min_unit = 9 then
                            min_unit<=0;
                            if min_dez = 5 then
                                min_dez<=0;
                                if (hour_dez = 2 and hour_unit = 3) then 
                                    hour_unit<=0;hour_dez<=0; 
                                elsif hour_unit = 9 then
                                    hour_unit<=0;
                                    hour_dez<=hour_dez+1;
                                else
                                    hour_unit<=hour_unit+1;
                                end if;
                            else
                                min_dez<=min_dez+1;
                            end if;
                        else
                            min_unit<=min_unit+1;
                        end if;
                    else
                        sec_dez<=sec_dez+1;
                    end if;
                else
                    sec_unit<=sec_unit+1;
                end if;
            end if;
        end process;
        sec_u <= sec_unit;  sec_d <= sec_dez; 
        min_u <= min_unit;  min_d <= min_dez; 
        hour_u<= hour_unit; hour_d<= hour_dez; 
    end bhv;