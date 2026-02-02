-- 38.	Przerzutnik monostabilny w odpowiedzi na narastające zbocze wejścia T generuje na wyjściu Q impuls o czasie trwania t (rysunek). 
-- Zakładając, iż dostępny jest sygnał zegarowy CLK o częstotliwości 1MHz, opisz w języku VHDL moduł przerzutnika monostabilnego 
-- generującego impulsy o czasie t=100µs (zdefiniuj niezbędne sygnały oraz zmienne i napisz proces, można pominąć definicję entity oraz architekturę).
-- IN: CLK (1MHz), T,
-- OUT: Q
-- Chcemy mieć t = 100mikros, T_clk = 1mikros - trzeba zliczyć licznik sto razy żeby dostać 100mikros


library ieee;
use ieee.std_logic_1164.all;


entity egz_mono is
    port(
        CLK: IN std_logic;
        T : IN std_logic;

        Q : OUT std_logic
    );
end entity;

architecture rtl of egz_mono is

    signal counter : integer range 0 to 127 := 0;
    signal T_prev : std_logic := '0';

begin

    process(CLK)
    begin

        if rising_edge(CLK) then
            
            T_prev <= T; 
            
            if counter > 0 then
                counter <= counter - 1;
                Q <= '1';
            else
                Q <= '0';
                if (T = '1' and T_prev = '0') then
                    counter <= 100; 
                    Q <= '1';
                end if;
            end if;
            
        end if;
    end process;

end architecture;