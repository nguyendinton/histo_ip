-------------------------------------------------------------------------------
-- tb_histo_core.vhd : testbench tu kiem tra cho histo_core
--   T1: 2000 mau ngau nhien (LFSR) -> so sanh tung bin voi mo hinh tham chieu
--   T2: 40 mau lien tiep cung mot bin (kiem tra khong mat dem do hazard)
--   T3: en = '0' -> mau bi bo qua
--   T4: CLEAR -> moi bin ve 0, total ve 0
--   T5: ban CNT_W = 4 -> bin bao hoa o 15, co sat = '1'
-------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_histo_core is
end entity;

architecture sim of tb_histo_core is
  constant CLK_T : time := 10 ns;   -- 100 MHz
  constant NBINS : integer := 16;

  signal clk : std_logic := '0';
  signal rst : std_logic := '1';

  -- DUT chinh (CNT_W = 32)
  signal en, clear, busy, s_valid, s_ready, sat : std_logic := '0';
  signal s_data  : std_logic_vector(7 downto 0) := (others => '0');
  signal rd_addr : std_logic_vector(3 downto 0) := (others => '0');
  signal rd_data, total : std_logic_vector(31 downto 0);

  -- DUT phu de thu bao hoa (CNT_W = 4)
  signal s_valid2, s_ready2, sat2, busy2 : std_logic := '0';
  signal rd_addr2 : std_logic_vector(3 downto 0) := (others => '0');
  signal rd_data2, total2 : std_logic_vector(3 downto 0);

  type cnt_arr is array (0 to NBINS-1) of natural;
  signal errors : natural := 0;
begin
  clk <= not clk after CLK_T/2;

  dut : entity work.histo_core
    generic map (DATA_W => 8, BIN_BITS => 4, CNT_W => 32)
    port map (clk, rst, en, clear, busy, s_valid, s_data, s_ready,
              rd_addr, rd_data, total, sat, open);

  dut2 : entity work.histo_core
    generic map (DATA_W => 8, BIN_BITS => 4, CNT_W => 4)
    port map (clk, rst, '1', '0', busy2, s_valid2, s_data, s_ready2,
              rd_addr2, rd_data2, total2, sat2, open);

  stim : process
    variable expect : cnt_arr := (others => 0);
    variable lfsr   : std_logic_vector(15 downto 0) := x"ACE1";
    variable sum    : natural;
    variable err    : natural := 0;

    -- gui 1 mau theo bat tay valid/ready
    procedure push(d : std_logic_vector(7 downto 0); count_it : boolean) is
    begin
      s_data  <= d;
      s_valid <= '1';
      wait until rising_edge(clk) and s_ready = '1';
      s_valid <= '0';
      if count_it then
        expect(to_integer(unsigned(d(7 downto 4)))) :=
          expect(to_integer(unsigned(d(7 downto 4)))) + 1;
      end if;
    end procedure;

    -- doc toan bo bin qua cong B va so sanh
    procedure check_all(tag : string) is
      variable got : natural;
    begin
      -- cho loi ranh han (khong xoa, khong con mau dang doc-cong-ghi)
      wait until rising_edge(clk) and busy = '0' and s_ready = '1';
      sum := 0;
      for i in 0 to NBINS-1 loop
        rd_addr <= std_logic_vector(to_unsigned(i, 4));
        wait until rising_edge(clk);   -- BRAM chot dia chi
        wait until rising_edge(clk);   -- du lieu ra
        got := to_integer(unsigned(rd_data));
        sum := sum + got;
        if got /= expect(i) then
          report tag & ": bin " & integer'image(i) & " = " & integer'image(got) &
                 ", mong doi " & integer'image(expect(i)) severity error;
          err := err + 1;
        end if;
      end loop;
      if to_integer(unsigned(total)) /= sum then
        report tag & ": total sai" severity error;
        err := err + 1;
      end if;
      report tag & ": xong, tong = " & integer'image(sum) &
             ", loi tich luy = " & integer'image(err);
    end procedure;

  begin
    wait for 5*CLK_T;
    rst <= '0';
    en  <= '1';

    -- T1: ngau nhien
    for n in 1 to 2000 loop
      lfsr := lfsr(14 downto 0) & (lfsr(15) xor lfsr(13) xor lfsr(12) xor lfsr(10));
      push(lfsr(7 downto 0), true);
    end loop;
    check_all("T1 ngau nhien");

    -- T2: 40 mau lien tiep cung bin 0xA
    for n in 1 to 40 loop
      push(x"A5", true);
    end loop;
    check_all("T2 cung bin");

    -- T3: en = 0 -> bo qua
    en <= '0';
    for n in 1 to 25 loop
      push(x"3C", false);
    end loop;
    en <= '1';
    check_all("T3 en=0");

    -- T4: CLEAR
    wait until rising_edge(clk);
    clear <= '1';
    wait until rising_edge(clk);
    clear <= '0';
    expect := (others => 0);
    check_all("T4 clear");
    push(x"F0", true);
    push(x"0F", true);
    check_all("T4 sau clear");

    -- T5: bao hoa tren DUT2 (CNT_W = 4, max = 15)
    s_data <= x"77";
    for n in 1 to 20 loop
      s_valid2 <= '1';
      wait until rising_edge(clk) and s_ready2 = '1';
      s_valid2 <= '0';
    end loop;
    wait until rising_edge(clk) and s_ready2 = '1';
    rd_addr2 <= x"7";
    wait until rising_edge(clk);
    wait until rising_edge(clk);
    if to_integer(unsigned(rd_data2)) /= 15 or sat2 /= '1' then
      report "T5 bao hoa: SAI, bin7 = " & integer'image(to_integer(unsigned(rd_data2)))
        severity error;
      err := err + 1;
    else
      report "T5 bao hoa: dung (bin7 = 15, sat = 1)";
    end if;

    if err = 0 then
      report "===== TAT CA TEST DEU DAT =====";
    else
      report "===== CO " & integer'image(err) & " LOI =====" severity failure;
    end if;
    std.env.finish;
  end process;
end architecture;
