--Zadanie: Napisz moduł dff, który ma wejścia clk, rst, D i wyjście Q.
--Jeśli rst = '1', wyjście Q ma być '0' (asynchronicznie, czyli natychmiast).
--Jeśli rst = '0', to na zboczu narastającym zegara przepisz D na Q.

library ieee;
use ieee.std_logic_1164.all;

entity dff is
port(
    clk : in std_logic;
    rst : in std_logic;
    D   : in std_logic;

    Q   : out std_logic);
end entity;

architecture rtl of dff is
begin

    process(clk, rst) is 
    begin

        if rst = '1' then
            Q <= '0';
        elsif rising_edge(clk) then
            Q <= D;
        end if;

    end process;
end architecture;