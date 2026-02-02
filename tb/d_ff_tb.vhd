library ieee;
use ieee.std_logic_1164.all;

entity dff_tb is
end entity;

architecture sim of dff_tb is

    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal D   : std_logic := '0';
    signal Q   : std_logic := '0';

begin
    
    i_dff : entity work.dff(rtl) port map(
        clk => clk,
        rst => rst,
        D => D,
        Q => Q);


    process is
    begin
        
        wait for 1 ns;
        D <= '1';
        clk <= '1';
        wait for 10 ns;
        D <= '0';
        clk <= '0';
        wait for 10 ns;
        D <= '1';
        clk <= '1';
        wait for 10 ns;
        rst <= '1';
        wait for 10 ns;
        wait;

    end process;
end architecture;

