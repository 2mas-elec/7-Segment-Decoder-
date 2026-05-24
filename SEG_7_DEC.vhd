library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SEG_7_DEC is
    port(
        entry : in std_logic_vector(3 downto 0);
        ext   : out std_logic_vector(6 downto 0)
    );
end SEG_7_DEC;

architecture bhv of SEG_7_DEC is
    begin
        process(entry)
        begin
            case entry is
                when "0000"=> ext <= "0000001";
                when "0001"=> ext <= "1001111";
                when "0010"=> ext <= "0010010";
                when "0011"=> ext <= "0000110";
                when "0100"=> ext <= "1001100";
                when "0101"=> ext <= "0100100";
                when "0110"=> ext <= "0100000";
                when "0111"=> ext <= "0001111";
                when "1000"=> ext <= "0000000";
                when "1001"=> ext <= "0000100";
                when others=> ext <= "1111111";
            end case;
        end process;
    end bhv;