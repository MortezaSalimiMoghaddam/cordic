library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity PrepareInputs is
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
end PrepareInputs;

architecture rtl of PrepareInputs is

signal xReg     : signed(31 downto 0);
signal yReg     : signed(31 downto 0);
signal angleReg : signed(31 downto 0);

begin
  process(clk)
  begin
    if rising_edge(clk) then
      if angle(angle'high) = '1' then
        yReg <= x"C0000000";         -- equivalent of -1 for x and y
        if angle > x"C0000000" then  -- equivalent of -0.25 for angle
            xReg     <= x"40000000";
            angleReg <= angle + signed(arcTan); 
        else
            xReg     <= x"C0000000";
            angleReg <= angle - signed(arcTan);
        end if;    
      else
        yReg <= x"40000000";         -- equivalent of 1 for x and y 
        if angle < x"40000000" then  -- equivalent of -0.25 for angle
            xReg     <= x"40000000";
            angleReg <= angle - signed(arcTan); 
        else
            xReg     <= x"C0000000";
            angleReg <= angle + signed(arcTan);
        end if;
      end if;    
    end if;
  end process;
  addControllerOut <= '1' when angleReg(angle'high) = xReg(xReg'high) else '0';
  angleOut         <= angleReg;
  xOut             <= xReg;
  yOut             <= yReg;
end rtl;