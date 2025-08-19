----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01/24/2023 01:15:01 PM
-- Design Name: 
-- Module Name: digi_clock_FESHENG - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity digi_clock_FESHENG is
Port (
    clk1 : in std_logic;
    clk : out std_logic
 );
end digi_clock_FESHENG;

architecture Behavioral of digi_clock_FESHENG is
signal count : integer :=0;
    signal b : std_logic :='0';

begin
--clk generation.For 100 MHz clock this generates 1 Hz clock.    
    process(clk1)     
    begin
        if(rising_edge(clk1)) then
            count <=count+1;
            if(count = 99) then --500kHz
                b <= not b;
                count <=0;
            end if;
        end if;
        clk<=b;
    end process;

end Behavioral;
