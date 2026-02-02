-- FD4CE
-- D type Flip Flop - 4 inputs, 4 outputs
-- Asynchronous clear - RST input
-- CLK input
-- sygnał zezwolenia na prace zegara -  CE (Clock Enable)

library ieee;
use ieee.std_logic_1164.all;

entity FD4CE is
    port (
        In4 : in std_logic_vector(3 downto 0);
        Rst : in std_logic;
        Clk : in std_logic;

        Ot4 : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of FD4CE is
begin

    process(Rst, Clk) is
    begin
        if Rst = '0' then
            Ot4 <= (others => '0');
        elsif rising_edge(Clk) then
            Ot4 <= In4;
        end if;

    end process;
end architecture;