library IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

entity SEG_7_DEC_tb is
end SEG_7_DEC_tb;

architecture bhv of SEG_7_DEC_tb is
    signal ext   :  std_logic_vector(6 downto 0);
    signal entry :  std_logic_vector(3 downto 0);

    component SEG_7_DEC port(
        entry : in   std_logic_vector(3 downto 0);
        ext   : out  std_logic_vector(6 downto 0)
        
    );
    end component;

    begin
        uut: SEG_7_DEC port map(
            entry => entry,ext => ext
        );
        process
        begin
            entry <= "0000";wait for 5ns;
            entry <= "0001";wait for 5ns;
            entry <= "0010";wait for 5ns;
            entry <= "0011";wait for 5ns;
            entry <= "0100";wait for 5ns;
            entry <= "0101";wait for 5ns;
            entry <= "0110";wait for 5ns;
            entry <= "0111";wait for 5ns;
            entry <= "1000";wait for 5ns;
            entry <= "1001";wait;
        end process;
        end bhv;
    