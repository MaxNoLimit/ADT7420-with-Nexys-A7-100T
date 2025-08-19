----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05.11.2022 22:12:48
-- Design Name: 
-- Module Name: Segment7Dec_code - Behavioral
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
use IEEE.std_logic_arith.ALL;
use IEEE.std_logic_unsigned.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Segment7Dec_code is
Port ( 
       Data: in std_logic_vector (3 downto 0);
       Output: out std_logic_vector (7 downto 0)
);
end Segment7Dec_code;

architecture Behavioral of Segment7Dec_code is
signal temp: std_logic_vector (7 downto 0);
begin
 process (data,temp )
 begin 
    case data is              --hgfedcba
        when "0000" => temp <= "11000000";
        when "0001" => temp <= "11111001";
        when "0010" => temp <= "10100100";
        when "0011" => temp <= "10110000";
        when "0100" => temp <= "10011001";
        when "0101" => temp <= "10010010";
        when "0110" => temp <= "10000010";
        when "0111" => temp <= "11111000";
        when "1000" => temp <= "10000000";
        when "1001" => temp <= "10010000";
        --when "1010" => temp <= "10001000";
        --when "1011" => temp <= "10000011";
        --when "1100" => temp <= "10100111";
        when "1101" => temp <= "10011100";--o
        when "1110" => temp <= "11000110";--C
        --when "1111" => temp <= "10001110";
        when others => temp <="11111111";
    end case;
  end process;
  Output <= temp;
end Behavioral;
