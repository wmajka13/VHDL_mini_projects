-- 10. Opisz w języku VHDL 8-bitowy jednokierunkowy rejestr przesuwny z wpisem równoległym 
-- i asynchronicznym zerowaniem (zdefiniuj niezbędne sygnały oraz zmienne i napisz proces, 
-- można pominąć definicję entity oraz architekturę).

-- sygnały
-- IN: CLK, RST, D_in[0;7], L (Load), Bit_IN
-- OUT: D_out[0;7]

library ieee;
use ieee.std_logic_1164.all;

entity egz_rejest is
    port(
        CLK : IN std_logic;
        RST : IN std_logic;
        D_in : IN std_logic_vector(7 downto 0);
        L : IN std_logic;
        Bit_in : IN std_logic;

        D_out : OUT std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of egz_rejest is
    signal D_out_copy: std_logic_vector(7 downto 0) := (others => '0'); 
begin

    process(CLK, RST) is
    begin

        if RST = '0' then
            D_out_copy <= (others => '0');
        elsif rising_edge(CLK) then
            if L = '1' then
            D_out_copy <= D_in;
            else
            D_out_copy <= D_out_copy(6 downto 0) & Bit_IN;
            end if;
        end if;

    end process;
    D_out <= D_out_copy;

end architecture;