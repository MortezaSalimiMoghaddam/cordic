library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Cordic is
  Port ( 
    clk          : in std_logic; 
    angle        : in signed(31 downto 0);
    scaledCosine : out signed(31 downto 0);
    scaledSine   : out signed(31 downto 0)
  );
end Cordic;

architecture rtl of Cordic is

  -- Component for shifted calculations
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
  
  -- Component for first calculations
  component PrepareInputs is
    generic(
    arcTan           : unsigned(31 downto 0) := x"20000000"
  );
  Port ( 
    clk              : in std_logic;
    angle            : in signed(31 downto 0);
    angleOut         : out signed(31 downto 0);
    xOut             : out signed(31 downto 0);
    yOut             : out signed(31 downto 0);
    addControllerOut : out std_logic
  );
  end component;
  
  -- Signals
  signal addControllerIn1  : std_logic;
  signal addControllerIn2  : std_logic;
  signal addControllerIn3  : std_logic;
  signal addControllerIn4  : std_logic;
  signal addControllerIn5  : std_logic;
  signal addControllerIn6  : std_logic;
  signal addControllerIn7  : std_logic;
  signal addControllerIn8  : std_logic;
  signal addControllerIn9  : std_logic;
  signal addControllerIn10 : std_logic;
  signal addControllerIn11 : std_logic;
  
  signal yIn1              : signed(31 downto 0);
  signal yIn2              : signed(31 downto 0);
  signal yIn3              : signed(31 downto 0);
  signal yIn4              : signed(31 downto 0);
  signal yIn5              : signed(31 downto 0);
  signal yIn6              : signed(31 downto 0);
  signal yIn7              : signed(31 downto 0);
  signal yIn8              : signed(31 downto 0);
  signal yIn9              : signed(31 downto 0);
  signal yIn10             : signed(31 downto 0);
  signal yIn11             : signed(31 downto 0);
               
  signal xIn1              : signed(31 downto 0);
  signal xIn2              : signed(31 downto 0);
  signal xIn3              : signed(31 downto 0);
  signal xIn4              : signed(31 downto 0);
  signal xIn5              : signed(31 downto 0);
  signal xIn6              : signed(31 downto 0);
  signal xIn7              : signed(31 downto 0);
  signal xIn8              : signed(31 downto 0);
  signal xIn9              : signed(31 downto 0);
  signal xIn10             : signed(31 downto 0);
  signal xIn11             : signed(31 downto 0);
  
  signal angleIn1          : signed(31 downto 0);
  signal angleIn2          : signed(31 downto 0);
  signal angleIn3          : signed(31 downto 0);
  signal angleIn4          : signed(31 downto 0);
  signal angleIn5          : signed(31 downto 0);
  signal angleIn6          : signed(31 downto 0);
  signal angleIn7          : signed(31 downto 0);
  signal angleIn8          : signed(31 downto 0);
  signal angleIn9          : signed(31 downto 0);
  signal angleIn10         : signed(31 downto 0);
  signal angleIn11         : signed(31 downto 0);
  
  signal angleOut          : signed(31 downto 0);
  signal addControllerOut  : std_logic;
  
begin
  PrepareInputs_once: PrepareInputs 
  generic map
  (
    arcTan => x"20000000"
  )
  port map
  (
    clk              => clk,
    angle            => angle,
    angleOut         => angleIn1,
    xOut             => xIn1,
    yOut             => yIn1,
    addControllerOut => addControllerIn1
  );
  
  FirstIteration: Iteration
  generic map(
    count  => x"1",
    arcTan => x"12E4051E"
  )
  port map (
    clk              => clk,
    xIn              => xIn1,
    yIn              => yIn1,
    angleIn          => angleIn1,
    addControllerIn  => addControllerIn1,
    addControllerOut => addControllerIn2,
    xOut             => xIn2,
    yOut             => yIn2,
    angleOut         => angleIn2,
    countOut         => open
  );

  SecondIteration: Iteration
  generic map(
    count  => x"2",
    arcTan => x"09FB385B"
  )
  port map (
    clk              => clk,
    xIn              => xIn2,
    yIn              => yIn2,
    angleIn          => angleIn2,
    addControllerIn  => addControllerIn2,
    addControllerOut => addControllerIn3,
    xOut             => xIn3,
    yOut             => yIn3,
    angleOut         => angleIn3,
    countOut         => open
  );
  ThirdIteration: Iteration
  generic map(
    count  => x"3",
    arcTan => x"051111D4"
  )
  port map (
    clk              => clk,
    xIn              => xIn3,
    yIn              => yIn3,
    angleIn          => angleIn3,
    addControllerIn  => addControllerIn3,
    addControllerOut => addControllerIn4,
    xOut             => xIn4,
    yOut             => yIn4,
    angleOut         => angleIn4,
    countOut         => open
  );
  FourthIteration: Iteration
  generic map(
    count  => x"4",
    arcTan => x"028B0D43"
  )
  port map (
    clk              => clk,
    xIn              => xIn4,
    yIn              => yIn4,
    angleIn          => angleIn4,
    addControllerIn  => addControllerIn4,
    addControllerOut => addControllerIn5,
    xOut             => xIn5,
    yOut             => yIn5,
    angleOut         => angleIn5,
    countOut         => open
  );
  FifthIteration: Iteration
  generic map(
    count  => x"5",
    arcTan => x"0145D7E1"
  )
  port map (
    clk              => clk,
    xIn              => xIn5,
    yIn              => yIn5,
    angleIn          => angleIn5,
    addControllerIn  => addControllerIn5,
    addControllerOut => addControllerIn6,
    xOut             => xIn6,
    yOut             => yIn6,
    angleOut         => angleIn6,
    countOut         => open
  );
  SixthIteration: Iteration
  generic map(
    count  => x"6",
    arcTan => x"00A2F61E"
  )
  port map (
    clk              => clk,
    xIn              => xIn6,
    yIn              => yIn6,
    angleIn          => angleIn6,
    addControllerIn  => addControllerIn6,
    addControllerOut => addControllerIn7,
    xOut             => xIn7,
    yOut             => yIn7,
    angleOut         => angleIn7,
    countOut         => open
  );
  SeventhIteration: Iteration
  generic map(
    count  => x"7",
    arcTan => x"00517C55"
  )
  port map (
    clk              => clk,
    xIn              => xIn7,
    yIn              => yIn7,
    angleIn          => angleIn7,
    addControllerIn  => addControllerIn7,
    addControllerOut => addControllerIn8,
    xOut             => xIn8,
    yOut             => yIn8,
    angleOut         => angleIn8,
    countOut         => open
  );
  EighthIteration: Iteration
  generic map(
    count  => x"8",
    arcTan => x"0028BE53"
  )
  port map (
    clk              => clk,
    xIn              => xIn8,
    yIn              => yIn8,
    angleIn          => angleIn8,
    addControllerIn  => addControllerIn8,
    addControllerOut => addControllerIn9,
    xOut             => xIn9,
    yOut             => yIn9,
    angleOut         => angleIn9,
    countOut         => open
  );
  NinethIteration: Iteration
  generic map(
    count  => x"9",
    arcTan => x"00145F2F"
  )
  port map (
    clk              => clk,
    xIn              => xIn9,
    yIn              => yIn9,
    angleIn          => angleIn9,
    addControllerIn  => addControllerIn9,
    addControllerOut => addControllerIn10,
    xOut             => xIn10,
    yOut             => yIn10,
    angleOut         => angleIn10,
    countOut         => open
  );
  TenthIteration: Iteration
  generic map(
    count  => x"A",
    arcTan => x"000A2F98"
  )
  port map (
    clk              => clk,
    xIn              => xIn10,
    yIn              => yIn10,
    angleIn          => angleIn10,
    addControllerIn  => addControllerIn10,
    addControllerOut => addControllerIn11,
    xOut             => xIn11,
    yOut             => yIn11,
    angleOut         => angleIn11,
    countOut         => open
  );
  EleventhIteration: Iteration
  generic map(
    count  => x"B",
    arcTan => x"000517CC"
  )
  port map (
    clk              => clk,
    xIn              => xIn11,
    yIn              => yIn11,
    angleIn          => angleIn11,
    addControllerIn  => addControllerIn11,
    addControllerOut => addControllerout,
    xOut             => scaledCosine,
    yOut             => scaledSine,
    angleOut         => angleOut,
    countOut         => open
  );  
end rtl;