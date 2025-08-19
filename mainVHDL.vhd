----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01/18/2023 09:22:44 PM
-- Design Name: 
-- Module Name: mainVHDL - Behavioral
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
use IEEE.STD_LOGIC_UNSIGNED.all;
use IEEE.STD_LOGIC_ARITH.all;



-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity mainVHDL is
    Port (
        rst, clk_all: in std_logic ;
        Segment7Dec: out std_logic_vector (7 downto 0);
        CommonAnode: out std_logic_vector (7 downto 0);
        scl         : INOUT STD_LOGIC;                                 --I2C serial clock
        sda         : INOUT STD_LOGIC;                                 --I2C serial data
        rdy, err : OUT   STD_LOGIC
    );
end mainVHDL;


architecture Behavioral of mainVHDL is
    constant sys_clk_freq : integer := 50_000_000;
    signal i2cout: std_logic_vector (12 downto 0);
    signal segmenttemp: std_logic_vector (7 downto 0);
    signal commontemp: std_logic_vector (7 downto 0);
    signal bcd1, bcd2, bcd3, muxout1, muxout2: std_logic_vector (3 downto 0);
    signal mod5counter: std_logic_vector (2 downto 0);
    signal clk_1khz: std_logic ;
    signal temp_sensor_addr: std_logic_vector (6 downto 0);
    signal clk_50mhz: std_logic ;
    signal clk_fesheng: std_logic ;
    signal derajat: std_logic_vector (3 downto 0):="1101";
    signal celcius: std_logic_vector (3 downto 0):="1110";
    
    component digi_clk_code
        Port ( 
                clk1 : in std_logic;
                clk : out std_logic
        );  
    end component;
    
    component Mod8Count_code
        port(
            rst,clk: in std_logic;
            output: out std_logic_vector (2 downto 0)
        );
    end component;
    
    component Ring8bit_code
        port(
            rst,clk: in std_logic ;
            output: out std_logic_vector (7 downto 0)
        );
    end component;
    
    component Segment7Dec_code
        port(
            Data: in std_logic_vector (3 downto 0);
            Output: out std_logic_vector (7 downto 0)
        );
    end component;

    --component pmod_temp_sensor_adt7420
        --GENERIC(
            --sys_clk_freq     : INTEGER := 50_000_000;                      --input clock speed from user logic in Hz
            --temp_sensor_addr : STD_LOGIC_VECTOR(6 DOWNTO 0) := "1001011"); --I2C address of the temp sensor pmod
        --PORT(
            --clk         : IN    STD_LOGIC;                                 --system clock
            --reset_n     : IN    STD_LOGIC;                                 --asynchronous active-low reset
            --scl         : INOUT STD_LOGIC;                                 --I2C serial clock
            --sda         : INOUT STD_LOGIC;                                 --I2C serial data
            --i2c_ack_err : OUT   STD_LOGIC;                                 --I2C slave acknowledge error flag
            --temperature : OUT   STD_LOGIC_VECTOR(15 DOWNTO 0)
        --);
    --end component;
    
    component bin_to_bcd_new
    port(
        clk, rst: in std_logic ;
        i2cout: in std_logic_vector (12 downto 0);
        bcd_1, bcd_2, decimal: out std_logic_vector (3 downto 0)
    );
    end component;
    
    component mux_decimal_converter
    port(
        initial_decimal: in std_logic_vector (3 downto 0);
        final_decimal: out std_logic_vector (3 downto 0)
    );
    end component;
    
    component mux_selector
    Port ( 
        mod3counter: in std_logic_vector (2 downto 0);
        bcd1, bcd2, bcd3, derajat, celcius: in std_logic_vector (3 downto 0);
        segment_output: out std_logic_vector (3 downto 0)
                
     );
    end component;
    
    component digi_clock_code_50Mhz
        Port ( 
            clk1 : in std_logic;
            clk : out std_logic
        );
    end component;
    
    component TempSensorCtl
        Port (
            TMP_SCL : inout STD_LOGIC;
            TMP_SDA : inout STD_LOGIC;
    --		TMP_INT : in STD_LOGIC; -- Interrupt line from the ADT7420, not used in this project
    --		TMP_CT : in STD_LOGIC;  -- Critical Temperature interrupt line from ADT7420, not used in this project
            
            TEMP_O : out STD_LOGIC_VECTOR(12 downto 0); --12-bit two's complement temperature with sign bit
            RDY_O : out STD_LOGIC;	--'1' when there is a valid temperature reading on TEMP_O
            ERR_O : out STD_LOGIC; --'1' if communication error
            
            CLK_I : in STD_LOGIC;
            SRST_I : in STD_LOGIC
        );
    end component;
    
    component digi_clock_FESHENG
        port(
            clk1 : in std_logic;
            clk : out std_logic
        );
    end component;
begin
    
    comp_slice_n_bin_to_bcd: bin_to_bcd_new port map (clk_50mhz, rst,i2cout, bcd1, bcd2, bcd3);
    comp_clk: digi_clk_code port map(clk_all, clk_1khz);
    comp_mod5: Mod8Count_code port map(rst, clk_1khz, mod5counter);
    comp_ringcounter: Ring8bit_code port map (rst, clk_1khz, commontemp);
    comp_segment7: Segment7Dec_code port map (muxout2, segmenttemp);
    comp_mux_decimal: mux_decimal_converter port map (bcd3, muxout1);
    comp_mux_selector: mux_selector port map(mod5counter, bcd1, bcd2, muxout1,derajat,celcius, muxout2);
    comp_clk_50mhz: digi_clock_code_50mhz port map(clk_all, clk_50mhz);
    comp_i2c: TempsensorCtl port map(scl, sda, i2cout, rdy, err, clk_fesheng, rst);
    comp_clk_fesheng: digi_clock_FESHENG port map(clk_all, clk_fesheng);
    
    CommonAnode <= commontemp;
    Segment7Dec <= segmenttemp;
    
end Behavioral;
