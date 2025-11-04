library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity PrepareInputs_tb is
end;

architecture bench of PrepareInputs_tb is
  -- Clock period
  constant clk_period : time := 5 ns;
  -- Generics
  constant arcTan : unsigned(31 downto 0) := x"20000000";
  -- Ports
  signal clk              : std_logic := '1';
  signal angle            : signed(31 downto 0);
  signal angleOut         : signed(31 downto 0);
  signal xOut             : signed(31 downto 0);
  signal yOut             : signed(31 downto 0);
  signal addControllerOut : std_logic;
begin

  PrepareInputs_inst : entity work.PrepareInputs
  generic map (
    arcTan => arcTan
  )
  port map (
    clk              => clk,
    angle            => angle,
    angleOut         => angleOut,
    xOut             => xOut,
    yOut             => yOut,
    addControllerOut => addControllerOut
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