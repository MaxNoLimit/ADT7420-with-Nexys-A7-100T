----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01/19/2023 03:14:03 PM
-- Design Name: 
-- Module Name: mux_selector - Behavioral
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

entity mux_selector is
Port ( 
    mod3counter: in std_logic_vector (2 downto 0);
    bcd1, bcd2, bcd3, derajat, celcius: in std_logic_vector (3 downto 0);
    segment_output: out std_logic_vector (3 downto 0)
    
);
end mux_selector;

architecture Behavioral of mux_selector is
    signal segment_temp: std_logic_vector (3 downto 0);
    
begin
    process(mod3counter, bcd1, bcd2, bcd3, segment_temp) 
    begin
        case mod3counter is
            when "000" => segment_temp <= bcd1;
            when "001" => segment_temp <= bcd2;
            when "010" => segment_temp <= bcd3;
            when "011" => segment_temp <= derajat;
            when "100" => segment_temp <= celcius;
            when others => segment_temp <= "0000";
    end case;
    end process;
    
    segment_output <= segment_temp;
end Behavioral;
