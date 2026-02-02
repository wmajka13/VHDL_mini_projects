library ieee;
use ieee.std_logic_1164.all;

entity muxTb is
end entity;

architecture sim of muxTb is

    signal In1 : std_logic_vector(3 downto 0) := "0Z10";
    signal Sel : integer range 0 to 4;
    signal Output : std_logic := 'X';

begin

    i_Mux1 : entity work.mux(rtl) port map(
        In1 => In1,
        Sel => Sel,
        Output => Output);

    process is
    begin

        wait for 10 ns;
        Sel <= Sel + 1;

        if Sel >= 4 then
            Sel <= 0;
        end if;

    end process;


end architecture;
