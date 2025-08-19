----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01/19/2023 12:17:26 PM
-- Design Name: 
-- Module Name: mux_decimal_converter - Behavioral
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

entity mux_decimal_converter is
Port ( 
    initial_decimal: in std_logic_vector (3 downto 0);
    final_decimal: out std_logic_vector (3 downto 0)
);
end mux_decimal_converter;

architecture Behavioral of mux_decimal_converter is
    signal temp_decimal_i: std_logic_vector (3 downto 0); 
    signal temp_decimal_f: std_logic_vector (3 downto 0);
    
    
begin
    process(initial_decimal, temp_decimal_f)
    begin
        temp_decimal_i <= initial_decimal;
        case temp_decimal_i is
            when "0000" => temp_decimal_f <= "0000";
            when "0001" => temp_decimal_f <= "0000";
            when "0010" => temp_decimal_f <= "0001";
            when "0011" => temp_decimal_f <= "0001";
            when "0100" => temp_decimal_f <= "0010";
            when "0101" => temp_decimal_f <= "0011";
            when "0110" => temp_decimal_f <= "0011";
            when "0111" => temp_decimal_f <= "0100";
            when "1000" => temp_decimal_f <= "0101";
            when "1001" => temp_decimal_f <= "0101";
            when "1010" => temp_decimal_f <= "0110";
            when "1011" => temp_decimal_f <= "0110";
            when "1100" => temp_decimal_f <= "0111";
            when "1101" => temp_decimal_f <= "1000";
            when "1110" => temp_decimal_f <= "1000";
            when "1111" => temp_decimal_f <= "1001";
        end case;
            
    end process;
    final_decimal <= temp_decimal_f;
end Behavioral;
