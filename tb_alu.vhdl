library ieee;
use ieee.std_logic_1164.all;

entity tb_alu is

end tb_alu;

architecture rtl of tb_alu is
    component alu is 
    port (
            opcode : in std_logic_vector(3 downto 0);
            operand_1 : in std_logic_vector(7 downto 0);
            operand_2 : in std_logic_vector(7 downto 0);
            result : out std_logic_vector(7 downto 0)

    );
    end component;

    signal tb_opcode : std_logic_vector(3 downto 0);
    signal tb_operand_1 :  std_logic_vector(7 downto 0);
    signal tb_operand_2 :  std_logic_vector(7 downto 0);
    signal tb_result :  std_logic_vector(7 downto 0);


begin

    alu_module : alu port map (tb_opcode, tb_operand_1, tb_operand_2, tb_result);
process

begin
tb_opcode <= "0000";
tb_operand_1 <= "00111010";
tb_operand_2 <= "10111001";

wait for 10 ns;

tb_opcode <= "0001";
tb_operand_1 <= "00111010";
tb_operand_2 <= "10111001";

wait for 10 ns;

tb_opcode <= "0010";
tb_operand_1 <= "00111010";
tb_operand_2 <= "10111001";
wait for 10 ns;

tb_opcode <= "0011";
tb_operand_1 <= "00111010";
tb_operand_2 <= "10111001";
wait for 10 ns;

tb_opcode <= "0100";
tb_operand_1 <= "00111010";
tb_operand_2 <= "10111001";
wait for 10 ns;

tb_opcode <= "0101";
tb_operand_1 <= "00111010";
tb_operand_2 <= "10111001";
wait for 10 ns;

tb_opcode <= "1111";
tb_operand_1 <= "00111010";
tb_operand_2 <= "10111001";
wait for 10 ns;

wait;

end process;

end rtl;