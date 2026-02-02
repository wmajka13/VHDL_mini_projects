--Zadanie: Napisz licznik counter, który:
--Ma wejście clk, rst.
--Ma wyjście Count (4 bity).
--Liczy w kółko: 0, 1, 2... 15, 0, 1...

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter is
port(

    clk : in std_logic;
    rst : in std_logic;

    Count : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of counter is

    signal inner_counter : unsigned(3 downto 0) := (others => '0');

begin

    process(clk, rst) is
    begin

        if rst = '1' then
            inner_counter <= (others => '0');
        elsif rising_edge(clk) then
            inner_counter <= inner_counter + 1;
        end if;
    end process;

    Count <= std_logic_vector(inner_counter);
end architecture;