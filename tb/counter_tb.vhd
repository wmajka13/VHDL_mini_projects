library ieee;
use ieee.std_logic_1164.all;

entity counter_tb is
end entity;

architecture sim of counter_tb is

    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal Count : std_logic_vector(3 downto 0) := "0000";

begin

    i_counter : entity work.counter(rtl) port map (
            clk => clk,
            rst => rst,
            Count => Count
        );

    process
    begin

        for i in 1 to 30 loop
            
            clk <= '1';
            wait for 2 ns;
            rst <= '0';
            clk <= '0';
            wait for 2 ns;

            if Count = "0111" then
                rst <= '1';
            end if;

        end loop;

    end process;

end architecture; 