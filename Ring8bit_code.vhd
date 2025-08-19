----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10.11.2022 16:02:32
-- Design Name: 
-- Module Name: Ring8bit_code - Behavioral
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

entity Ring8bit_code is
Port ( 
      rst,clk: in std_logic ;
      output: out std_logic_vector (7 downto 0)
);
end Ring8bit_code;

architecture Behavioral of Ring8bit_code is
signal q_tmp: std_logic_vector(7 downto 0):= "11011111";
begin
    process(clk,rst)
    begin                                                                                                                                                                                                                                                                                                                                                                               
        if rst = '1' then q_tmp <= "11011111"; -- "11111101"
        elsif rising_edge (clk) then
        q_tmp(4) <= q_tmp(5);
        q_tmp(3) <= q_tmp(4);
        q_tmp(2) <= q_tmp(3);
        q_tmp(1) <= q_tmp(2);
        q_tmp(5) <= q_tmp(1);
        
        
        end if;
    end process;
    output <= q_tmp;
end Behavioral;

