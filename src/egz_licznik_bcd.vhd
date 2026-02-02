-- Opisz w języku VHDL 8-bitowy licznik pracujący w kodzie BCD z asynchronicznym zerowaniem 
-- (zdefiniuj niezbędne sygnały oraz zmienne i napisz proces, można pominąć definicję entity oraz architecture).

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity egz_licznik is
    port (
        CLK : IN std_logic;
        RST : IN std_logic;

        D_out_H : OUT std_logic_vector(7 downto 4);
        D_out_L : OUT std_logic_vector(3 downto 0)
    );

end entity;

architecture rtf of egz_licznik is

    signal inner_counter_H : unsigned(7 downto 4) := (others => '0');
    signal inner_counter_L : unsigned(3 downto 0) := (others => '0');

begin

    process(CLK, RST) is
    begin
        if RST = '1' then
            inner_counter_H <= (others => '0');
            inner_counter_L <= (others => '0');
        elsif rising_edge(CLK) then
            if inner_counter_L < 9 then
                inner_counter_L <= inner_counter_L + 1;
            else
                inner_counter_L <= (others => '0');
                if inner_counter_H < 9 then
                    inner_counter_H <= inner_counter_H + 1;
                else 
                    inner_counter_H <= (others => '0');
                end if;
            end if;
        end if;

    end process;
    D_out_H  <= inner_counter_H;
    D_out_L  <= inner_counter_L;

end architecture;