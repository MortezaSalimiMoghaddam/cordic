
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Cordic_tb is
end;

architecture bench of Cordic_tb is
  -- Clock period
  constant clk_period : time := 5 ns;
  -- Generics
  -- Ports
  signal clk : std_logic := '1';
  signal angle : signed(31 downto 0);
  signal scaledCosine : signed(31 downto 0);
  signal scaledSine : signed(31 downto 0);
begin

  Cordic_inst : entity work.Cordic
  port map (
    clk => clk,
    angle => angle,
    scaledCosine => scaledCosine,
    scaledSine => scaledSine
  );
  process
  begin
    wait for clk_period/2;
    clk <= not clk;
  end process;
  
  process
  begin
    angle <= x"41C71C72";
    wait for clk_period * 2;
    angle <= x"31C71C72";
    wait for clk_period;
    angle <= x"21C71C72";
    wait;
  end process;
end;