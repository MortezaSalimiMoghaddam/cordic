library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Iteration is
  generic
  (
    arcTan : unsigned(31 downto 0) := x"12E4051E";
    count  : unsigned(3 downto 0)  := x"1"  
  );
  port
  (
    clk              : in std_logic;
    -- Algorithm related signals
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
end entity;

architecture rtl of Iteration is
  signal xReg       : signed(xIn'high downto 0);
  signal yReg       : signed(yIn'high downto 0);
  signal xReg2      : signed(xIn'high downto 0);
  signal yReg2      : signed(yIn'high downto 0);
  signal xResult    : signed(xIn'high downto 0);
  signal yResult    : signed(yIn'high downto 0);
  signal flag       : std_logic := '0';
  signal countReg   : unsigned(count'high downto 0) := (others => '0');
  signal angleReg   : signed(angleIn'high downto 0);
begin
  process (clk)
  begin
    if rising_edge(clk) then
      if flag /= '1' then 
        xReg <= xIn;
        yReg <= yIn;
      end if;
      if (xReg = xIn and yReg = yIn) or flag = '1' then 
        if countReg < count then
          countReg <= countReg + 1;
          xReg     <= xReg(xIn'high) & xReg(xIn'high downto 1);
          yReg     <= yReg(yIn'high) & yReg(yIn'high downto 1);
          flag     <= '1';
        else
          countOut <= countReg + 1;
          if addControllerIn = '1' then
            xResult  <= xIn - yReg;
            angleReg <= angleIn - signed(arcTan);
            yResult  <= yIn + xReg;
          else
            xResult  <= xIn + yReg;
            angleReg <= angleIn + signed(arcTan);
            yResult  <= yIn - xReg;
          end if;
        end if;
      end if;
    end if;
  end process;
  xOut             <= xResult;
  yOut             <= yResult;
  angleOut         <= angleReg;
  addControllerOut <= '1' when angleReg(angleIn'high) = xResult(xIn'high) else '0';
end architecture;