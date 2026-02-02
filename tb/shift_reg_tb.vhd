library ieee;
use ieee.std_logic_1164.all;

entity shift_reg_tb is
end entity;

architecture sim of shift_reg_tb is

    constant CLK_PERIOD : time := 10 ns;
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal Data_In : std_logic := '0';
    signal Parallel_Out : std_logic_vector(3 downto 0) := "0000";

begin

    i_shift_reg : entity work.shift_reg(rtl) port map (
        clk => clk,
        rst => rst,
        Data_in => Data_in,
        Parallel_out => Parallel_out
    );

    clk_process : process is
    begin
        clk <= '0';
        wait for CLK_PERIOD / 2;
        clk <= '1';
        wait for CLK_PERIOD / 2;
    end process;


    process is
    begin
        for i in 1 downto 0 loop
            Data_in <= '1';
            wait for 4 ns;
            Data_in <= '1';
            wait for 10 ns;
            Data_in <= '0';
            wait for 2 ns;
            Data_in <= '0';
            wait for 7 ns;
        end loop;

        rst <= '1';
        wait for 5 ns;
        rst <= '0';
        wait for 5 ns;

    end process;
end architecture;