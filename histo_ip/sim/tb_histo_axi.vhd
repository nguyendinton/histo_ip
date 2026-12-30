-------------------------------------------------------------------------------
-- tb_histo_axi.vhd : testbench cho wrapper AXI4-Lite (gia lap MicroBlaze)
--   A1: doc ID, NBINS
--   A2: bat EN, ghi 3000 mau ngau nhien lien tiep qua DATA_IN
--       (khong cho READY - kiem tra wrapper tu giu mau), doc 16 BIN + TOTAL
--   A3: 50 mau cung bin, doc BIN ngay sau lenh ghi cuoi (kiem tra cho idle)
--   A4: CLEAR -> moi BIN = 0, TOTAL = 0, STATUS.READY = 1
--   A5: EN = 0 -> mau bi bo qua
-------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_histo_axi is
end entity;

architecture sim of tb_histo_axi is
  constant CLK_T : time := 10 ns;
  signal clk    : std_logic := '0';
  signal resetn : std_logic := '0';

  signal awaddr, araddr : std_logic_vector(6 downto 0) := (others => '0');
  signal awvalid, awready, wvalid, wready, bvalid, bready : std_logic := '0';
  signal arvalid, arready, rvalid, rready : std_logic := '0';
  signal wdata, rdata : std_logic_vector(31 downto 0) := (others => '0');
  signal bresp, rresp : std_logic_vector(1 downto 0);

  constant A_CTRL   : natural := 16#00#;
  constant A_STATUS : natural := 16#04#;
  constant A_DATA   : natural := 16#08#;
  constant A_TOTAL  : natural := 16#0C#;
  constant A_ID     : natural := 16#10#;
  constant A_NBINS  : natural := 16#14#;
  constant A_BIN0   : natural := 16#40#;

  type cnt_arr is array (0 to 15) of natural;
begin
  clk <= not clk after CLK_T/2;

  dut : entity work.histo_axi
    port map (
      s_axi_aclk => clk, s_axi_aresetn => resetn,
      s_axi_awaddr => awaddr, s_axi_awprot => "000",
      s_axi_awvalid => awvalid, s_axi_awready => awready,
      s_axi_wdata => wdata, s_axi_wstrb => "1111",
      s_axi_wvalid => wvalid, s_axi_wready => wready,
      s_axi_bresp => bresp, s_axi_bvalid => bvalid, s_axi_bready => bready,
      s_axi_araddr => araddr, s_axi_arprot => "000",
      s_axi_arvalid => arvalid, s_axi_arready => arready,
      s_axi_rdata => rdata, s_axi_rresp => rresp,
      s_axi_rvalid => rvalid, s_axi_rready => rready);

  stim : process
    variable expect : cnt_arr := (others => 0);
    variable lfsr   : std_logic_vector(15 downto 0) := x"1D2B";
    variable v      : std_logic_vector(31 downto 0);
    variable sum    : natural;
    variable err    : natural := 0;

    -- ghi AXI4-Lite (AW va W dong thoi, nhu MicroBlaze)
    procedure axi_write(a : natural; d : std_logic_vector(31 downto 0)) is
      variable aw_done, w_done, b_done : boolean := false;
    begin
      awaddr  <= std_logic_vector(to_unsigned(a, 7));
      wdata   <= d;
      awvalid <= '1';
      wvalid  <= '1';
      bready  <= '1';
      while not (aw_done and w_done and b_done) loop
        wait until rising_edge(clk);
        if awready = '1' then aw_done := true; awvalid <= '0'; end if;
        if wready  = '1' then w_done  := true; wvalid  <= '0'; end if;
        if bvalid  = '1' then b_done  := true; bready  <= '0'; end if;
      end loop;
    end procedure;

    -- doc AXI4-Lite
    procedure axi_read(a : natural; d : out std_logic_vector(31 downto 0)) is
    begin
      araddr  <= std_logic_vector(to_unsigned(a, 7));
      arvalid <= '1';
      rready  <= '1';
      wait until rising_edge(clk) and arready = '1';
      arvalid <= '0';
      wait until rising_edge(clk) and rvalid = '1';
      d := rdata;
      rready <= '0';
    end procedure;

    procedure push(b : std_logic_vector(7 downto 0); counted : boolean) is
    begin
      axi_write(A_DATA, x"000000" & b);
      if counted then
        expect(to_integer(unsigned(b(7 downto 4)))) :=
          expect(to_integer(unsigned(b(7 downto 4)))) + 1;
      end if;
    end procedure;

    procedure check_bins(tag : string) is
      variable got : natural;
    begin
      sum := 0;
      for i in 0 to 15 loop
        axi_read(A_BIN0 + 4*i, v);
        got := to_integer(unsigned(v));
        sum := sum + got;
        if got /= expect(i) then
          report tag & ": BIN" & integer'image(i) & " = " & integer'image(got) &
                 ", mong doi " & integer'image(expect(i)) severity error;
          err := err + 1;
        end if;
      end loop;
      axi_read(A_TOTAL, v);
      if to_integer(unsigned(v)) /= sum then
        report tag & ": TOTAL = " & integer'image(to_integer(unsigned(v))) &
               ", tong BIN = " & integer'image(sum) severity error;
        err := err + 1;
      end if;
      report tag & ": tong = " & integer'image(sum) &
             ", loi tich luy = " & integer'image(err);
    end procedure;

  begin
    wait for 10*CLK_T;
    resetn <= '1';
    wait for 30*CLK_T;   -- cho loi tu xoa BRAM

    -- A1
    axi_read(A_ID, v);
    if v /= x"48495354" then report "A1: ID sai" severity error; err := err + 1; end if;
    axi_read(A_NBINS, v);
    if to_integer(unsigned(v)) /= 16 then report "A1: NBINS sai" severity error; err := err + 1; end if;
    report "A1: ID = 0x48495354, NBINS = 16";

    -- A2
    axi_write(A_CTRL, x"00000001");
    for n in 1 to 3000 loop
      lfsr := lfsr(14 downto 0) & (lfsr(15) xor lfsr(13) xor lfsr(12) xor lfsr(10));
      push(lfsr(7 downto 0), true);
    end loop;
    check_bins("A2 3000 mau ngau nhien");

    -- A3
    for n in 1 to 50 loop
      push(x"00", true);       -- bin 0 duoc doc dau tien ngay sau lenh ghi cuoi
    end loop;
    check_bins("A3 50 mau cung bin 0");

    -- A4
    axi_write(A_CTRL, x"00000003");   -- EN = 1, CLEAR = 1
    expect := (others => 0);
    check_bins("A4 sau CLEAR");
    axi_read(A_STATUS, v);
    if v(1) /= '1' or v(0) /= '0' then
      report "A4: STATUS sai" severity error; err := err + 1;
    end if;

    -- A5
    axi_write(A_CTRL, x"00000000");
    for n in 1 to 20 loop
      push(x"C3", false);
    end loop;
    check_bins("A5 EN = 0");

    if err = 0 then
      report "===== WRAPPER AXI: TAT CA TEST DEU DAT =====";
    else
      report "===== WRAPPER AXI: CO " & integer'image(err) & " LOI =====" severity failure;
    end if;
    std.env.finish;
  end process;

  -- canh bao neu BRESP/RRESP khac OKAY
  assert not (bvalid = '1' and bresp /= "00") report "BRESP loi" severity error;
  assert not (rvalid = '1' and rresp /= "00") report "RRESP loi" severity error;
end architecture;
