library ieee;
use ieee.std_logic_1164.all;

entity mux is
port(
    In1 : in std_logic_vector(3 downto 0);
    Sel : in integer range 0 to 5;

    Output : out std_logic);

end entity;

architecture rtl of mux is
begin

    process (In1, Sel) is
    begin
        case Sel is
            when 0 => Output <= In1(0);
            when 1 => Output <= In1(1);
            when 2 => Output <= In1(2);
            when 3 => Output <= In1(3);
            when others => Output <= 'X';
        end case;
    end process;

end architecture;
