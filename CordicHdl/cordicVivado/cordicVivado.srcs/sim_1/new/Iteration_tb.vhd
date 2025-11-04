library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Iteration_tb is
end;

architecture bench of Iteration_tb is

  -- Component
  component Iteration is 
  generic
  (
    count  : unsigned(3 downto 0)      := x"1";
    arcTan : unsigned(31 downto 0)     := x"12E4051E"
    -- divider : natural := 2048          
  );
  port
  (
    clk              : in std_logic;
    -- reset            : in std_logic;
    xIn              : in signed(31 downto 0);
    yIn              : in signed(31 downto 0);
    angleIn          : in signed(31 downto 0);
    addControllerIn  : in std_logic;
    addControllerOut : out std_logic;
    xOut             : out signed(31 downto 0);
    yOut             : out signed(31 downto 0);
    angleOut         : out signed(31 downto 0);
    countOut         : out unsigned(count'length - 1 downto 0)
  );
  end component;
  
  -- Clock period
  constant clk_period : time := 5 ns;
  
  -- Generics
  constant arcTan : unsigned(31 downto 0) := x"12E4051E";
  constant count  : unsigned(3 downto 0)  := x"1";
  
  -- Ports
  signal clk              : std_logic := '1';
  signal xIn              : signed(31 downto 0);
  signal yIn              : signed(31 downto 0);
  signal angleIn          : signed(31 downto 0);
  signal addControllerIn  : std_logic;
  signal addControllerOut : std_logic;
  signal xOut             : signed(31 downto 0);
  signal yOut             : signed(31 downto 0);
  signal angleOut         : signed(31 downto 0);
  signal countOut         : unsigned(count'length - 1 downto 0);

begin

  Iteration_inst : Iteration generic map 
  (
    count  => count,
    arcTan => arcTan
  )
  port map (
    clk              => clk,
    xIn              => xIn,
    yIn              => yIn,
    angleIn          => angleIn,
    addControllerIn  => addControllerIn,
    addControllerOut => addControllerOut,
    xOut             => xOut,
    yOut             => yOut,
    angleOut         => angleOut,
    countOut         => countOut
  );
  
  process
  begin
    wait for clk_period/2;
    clk <= not clk;
  end process;
  
  process
  begin
    xIn             <= x"40000000";
    yIn             <= x"40000000";
    addControllerIn <= '1';
    angleIn         <= x"11C71C72";
    wait for clk_period*5;
    angleIn         <= x"41C71C72";
    xIn             <= x"C0000000";
    yIn             <= x"40000000";
    addControllerIn <= '0'; 
    wait;  
  end process;

end;
