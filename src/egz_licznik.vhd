-- 10. Opisz w języku VHDL 8-bitowy licznik binarny z synchronicznym zerowaniem 
-- i synchronicznym wpisem równoległym (zdefiniuj niezbędne sygnały oraz zmienne 
-- i napisz proces, można pominąć definicję entity oraz architecture).
-- Sygnały IN: CLK, syn_rst, D_in(7 downto 0)_numeric, syn_L (Load)
-- Sygnały OUT: D_out(7 downto 0)_numeric

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity egz_licznik is
    port (
        CLK : IN std_logic;
        syn_rst : IN std_logic;
        D_in : IN std_logic_vector(7 downto 0);
        syn_L : IN std_logic;

        D_out : OUT std_logic_vector(7 downto 0)
    );

end entity;

architecture rtf of egz_licznik is

    signal inner_counter : unsigned(7 downto 0) := (others => '0');

begin

    process(CLK) is
    begin
        if rising_edge(CLK) then
            if syn_rst = '1' then
                inner_counter <= (others => '0');
            elsif syn_L = '1' then
                inner_counter <= unsigned(D_in);
            else
                inner_counter <= inner_counter + 1;
            end if;
        end if;

    end process;
    D_out <= std_logic_vector(inner_counter);

end architecture;