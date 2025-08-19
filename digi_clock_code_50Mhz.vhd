----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01/19/2023 04:57:46 PM
-- Design Name: 
-- Module Name: digi_clock_code_50Mhz - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity digi_clock_code_50Mhz is
Port ( 
        clk1 : in std_logic;
        clk : out std_logic
);
end digi_clock_code_50Mhz;

architecture Behavioral of digi_clock_code_50Mhz is
signal count : integer :=0;
    signal b : std_logic :='0';
begin
    --clk generation.For 100 MHz clock this generates 1 Hz clock.    
    process(clk1)     
    begin
        if(rising_edge(clk1)) then
            count <=count+1;
            if(count = 249) then --200kHz
                b <= not b;
                count <=0;
            end if;
        end if;
        clk<=b;
    end process;
end Behavioral;