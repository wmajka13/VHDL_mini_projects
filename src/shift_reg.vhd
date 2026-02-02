-- Treść: Napisz moduł shift_reg, który:
-- Ma wejście szeregowe Data_In (1 bit).
-- Ma wyjście równoległe Parallel_Out (4 bity).
-- Na każdym zboczu zegara "wsuwa" nowy bit do środka (przesuwa stare w lewo i dodaje nowy na pozycję 0).

library ieee;
use ieee.std_logic_1164.all;

entity shift_reg is
port(
    clk : in std_logic;
    rst : in std_logic;
    Data_in : in std_logic;
    Parallel_out : out std_logic_vector(3 downto 0)
);
end entity;

architecture rtl of shift_reg is

    signal inner_reg : std_logic_vector(3 downto 0) := (others => '0');

begin
    process(clk, rst) is
    begin
        if rst = '1' then
            inner_reg <= (others => '0');
            else if rising_edge(clk) then
                inner_reg <= inner_reg(inner_reg'left-1 downto inner_reg'right) & Data_In;
            end if;
        end if;

    end process;
    Parallel_out <= inner_reg;
end architecture;